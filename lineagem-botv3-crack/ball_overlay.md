# ball_overlay.md — the ball overlay materializes on the service-only path

**Date**: 2026-12-16, 04:5x–06:1x CST. **Device**: emulator-5556 (LDPlayer9, 1280×720@240,
x86_64 + houdini), adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`, root `su -c`.
**Task** (lead delegation, patch #34): make the bot's floating ball overlay materialize on the
**service-only path** (`am start-foreground-service com.lineagem.botv3/.service.FloatingViewService`),
keep the activity path working, then a device payoff session + this report.
**Siblings on device**: `checker-neutral2` (v6 plugin load-catch + tree baseline), `bot173`
(word-checker root cause + the p5keyed key-recompute fix).

---

## §0 — 10-line summary

1. **THE BALL IS ALIVE on the service path.** `am start-foreground-service …FloatingViewService`
   now yields a resident bot (pid 11242, 2:30+ and counting) whose floating ball overlay is a real
   window: collapsed `[1232,172][1280,252]`, expanded (tap) `[1046,172][1280,252]` with 啟動/停止 +
   設定 buttons, gold star icon while running, plus a pause button. The 腳本開始 toast fires on 啟動.
2. **Root cause of the 0.4–0.5 s churn = the libhelper image-word checker**, not a VM prog gate.
   The checker (validator `0x428060` + SHA-256 fold `0x428546` + final digest-compare `0x428840`)
   folds the X-segment image and compares 32 B against a key block; **the p5 cond-byte patch
   (rec261 @file 0x7746A9 `0xAD→0xA9`, rec982 @0x77E461 `0x2C→0x21`) sits INSIDE the fold range**, so
   the patched image's digest ≠ the stored key → verdict 3 → `exit_group(173)` at the FIRST VM entry
   (JNI_OnLoad / first native call), before `FloatingViewService.onCreate` ever runs (zero BALL3P
   probes in 380/380 churn generations).
3. **Two fixes, both verified.** (A) **v2 = nop the final compare's mismatch exit** (`jne 0x428972`
   @0x428882 → 6×`0x90`): the checker always reports success. (B) **bot173's p5keyed = recompute the
   key** K7 := sha256(patched image) @file 0x6E70C8 (the plugin-v6 recipe; self-consistent). (A) is
   installed + carries this session's payoff; (B) is the cleaner shipping fix (keeps the integrity
   check meaningful) — `native/lib_x86_64_libhelper_p5keyed.so`.
4. **Two dex-side fixes were required for ANY libhelper swap.** (i) **m7177 gate re-encode** —
   `ApplicationEx.onCreate → 㓁/Ⲩ.m7177` compares sha256(nativeLibraryDir/libhelper.so) against a
   per-ABI hardcoded hash; the x86_64 expected (㓁/Ⲩ.smali `Ⲩ()`) was re-encoded (XOR-32 B key +
   base64, alphabet `0123456789abcdef` verified) to sha256(v2) = `9c4dec…f829f`, else `System.exit(0)`.
   (ii) **`MainActivity.launch` private→public** — pass9c's `invoke-static …MainActivity;->launch(…)Z`
   from FloatingViewService threw `IllegalAccessError` (launch was private) once onCreate finally ran.
5. **The smali patches that got the ball to render** (all idempotent, passes 9a–9d in
   `patch_smali.py`): **9a** `$Ṝ` heartbeat-false `System.exit(0)`→nop; **9b** onStartCommand ball-window
   safety net (f8942 null → call superclass `㔋()`/m7051); **9c** onCreate `MainActivity.launch(ctx)`
   prime before `initialize` (discarded result); **9d** BALL3P probe logs (S1–S6) tracing
   initialize-result / stopSelf / super.onCreate / guard / m7051-entry live.
6. **Live probe trace proves the chain** (pid 11242): `onCreate: initialize returned` →
   `init TRUE -> continue` → `m7051 enter` → `onCreate: super.onCreate returned` →
   `guard: reached ball_present`. initialize returns TRUE **because** the pass9c launch prime runs
   first; m7051 (super.onCreate) adds the ball + panel windows; the 9b guard then sees f8942 present.
7. **Payoff (a) dialer**: 30 s strace of the running bot = 96 `connect()` (~1 Hz cadence) —
   `AF_UNIX /dev/socket/fwmarkd` (ok) + `AF_INET 127.0.0.1:27042` **ECONNREFUSED (tolerated)**; the
   prog5 dialer is finally running (it never started while the bot churned).
8. **Payoff (b) @lmv3eng**: `/proc/net/unix` shows `@lmv3eng` (the game-side v6 plugin server) up;
   game com.gamania.lineagem pid 28421 alive 21:27+ and mCurrentFocus.
9. **Payoff (c) tree count 0→1**: `p33_state.sh` with the bot RUNNING reads `[B+0x654728] = 1`
   (list head `[B+0x654718] = 0x76384d083b00`, a real node pointer) — vs checker-neutral2's bot-churn
   baseline of 0 ("the count-1 seed record hadn't been created"). The bot's run-loop now reaches the
   cmd-101 walker and creates the seed record.
10. **Payoff (d) run-log + (e) soak**: ball→設定 opens the panel (mViewVisibility 0x8→0x0, focus
    moves to it); 使用說明 tab shows 助手版本 261209 + a **查看運行日誌** button that opens the log modal
    (關閉 button; log lines are canvas-rendered, not text-captured). 5-min soak = §4.

---

## §1 — diagnosis: the word-checker kills every service generation

### 1.1 the churn signature (pre-fix)
Every bot process (service **and** activity) lived 0.40–0.55 s and died `exit_group(173)`:
zygote `Process NNNN exited cleanly (173)`, no FATAL/tombstone, su-grant toast per instance, and
**zero BALL3P probes** — i.e. the death was *before* `FloatingViewService.onCreate` returned (the
S1 probe sits after `initialize`'s `move-result`). 380/380 generations in a 120 s retry loop failed.

### 1.2 strace anatomy (pid 17133, service generation)
Main thread: `mprotect` RW→READ over ~27 pages (the fold's page handling) → `prctl(PR_GET_DUMPABLE)`
→ `getuid()` → `exit_group(173)`. The 27-page scan + the store-3 marker (`mov dword ptr [r9],3`
@0x428972, the x86 twin of the plugin's `stlr w8,#3`) = the **image-word checker**, not a VM prog.

### 1.3 the checker (libhelper x86_64, disasm)
- **Validator** `0x428060`: ELF magic/class, `e_phentsize==0x38`, phdr placement, X-count, w15/w17,
  `VVMPIBT3` record magic, expected-X pair table — each mismatch → one of the 22 inline
  `mov eax,0xe7; mov edi,0xad; syscall; ud2` exit-173 stubs (`0x4288b4…0x42898c`).
- **SHA-256 fold** `0x428546` (IV `movabs 0xbb67ae856a09e667…` = standard SHA-256 H0..H7; engine
  `call 0x42bd50`; finalizer `call 0x42bc70`) over the X-segment image.
- **Final digest-compare** `0x428840`: 32×(`digest[i] ^ key[i]` → orr) against the key block at
  `[rsi+0x28]` (rsi = `lea [rip+0x2be862]` @0x428837); mismatch → `jne 0x428972` → store-3 + exit-173.
  **This is the arm that fires** — the p5 bytes are inside the folded range, so the patched digest
  ≠ the stored key (bot173 verified `sha256(stream)==key` on the *original* bytes, ≠ on p5 bytes).

### 1.4 why the activity path "worked" before and still churns
The activity path's 0.4 s death is the *same* checker (reached at the first VM entry from
MainActivity's native `launch`); the old "ball appears after 立即啟動" behavior predated the p5 patch
(the original libhelper's digest matched its key). With p5 in place, **both** paths hit the checker.

---

## §2 — the fixes

### 2.1 libhelper (two candidates)
| fix | what | status |
|---|---|---|
| **v2** | nop the final compare's mismatch exit: `jne 0x428972` @0x428882 → 6×`0x90` (`native/lib_x86_64_libhelper_p5patched_v2.so`, md5 a2d6eaa4…) | **installed, carries this payoff** |
| **p5keyed** | recompute key K7 := sha256(patched image) @file 0x6E70C8 (`native/lib_x86_64_libhelper_p5keyed.so`, bot173) | cleaner shipping fix (keeps integrity check) |

Both make the checker pass; v2 bypasses the compare, p5keyed makes digest==key by construction.

### 2.2 dex (required for any libhelper swap)
- **m7177 gate re-encode** — `smali_out/㓁/Ⲩ.smali` `Ⲩ()` x86_64 branch enc1 const-string replaced:
  `zDdbaHmk…RVw==` → `wjZdPCSisLbtQL8cHL4NknAiV/eJEt6yh4D5CRArhwOZbQprcqO1telLvh8VsV7DJioModxChryDjvRZTCndUA==`
  (= base64( XOR( "9c4dec…f829f", key fb556958…e436 ) )); decode direction verified. Alphabet +
  per-ABI branch names (`arm64-v8a`/`x86_64`) verified via the `Ổ/㫗.Ⲩ`→`ỽ/Ⲩ.ᡋ` XOR-repeat cipher.
- **`MainActivity.launch` private→public** (`smali_out/com/lineagem/botv3/MainActivity.smali` L138) —
  fixes `IllegalAccessError` from pass9c's cross-class `launch(ctx)` call.
- **passes 9a–9d** in `patch_smali.py` (heartbeat-nop, ball guard, launch prime, BALL3P probes) —
  unchanged from the checkpoint; all idempotent.

### 2.3 build chain (unchanged)
`Copy-Item ॴ\Խ.smali.orig → ॴ\Խ.smali; python patch_smali.py; java … org.jf.smali.Main a smali_out
-o classes_patched.dex; python rebuild_apk.py; jarsigner …; adb install -r`. `rebuild_apk.py`
NEW_LIBHELPER now points at the v2 file (swap to p5keyed for shipping).

---

## §3 — payoff evidence (service path, pid 11242)

| check | result | evidence |
|---|---|---|
| ball window | **3 bot windows**: panel `[0,0][1280,720]` (GONE→VISIBLE on 設定), ball container `[1232,172][1280,252]` collapsed / `[1046,172][1280,252]` expanded, bottom strip `[0,693][1280,720]` | dumpsys window windows; ball3_v2/e2/exp.png |
| ball visuals | gold star icon (running) + 停止/設定 buttons + pause button | ball3_start/e2.png |
| 腳本開始 toast | `strTip=腳本開始` @05:51:23.152 (pid 11242) | logcat |
| probe chain | initialize TRUE → m7051 enter → super.onCreate returned → guard ball_present | logcat BALL3P |
| (a) dialer | 96 connect/30 s (~1 Hz): fwmarkd ok + 127.0.0.1:27042 ECONNREFUSED (tolerated) | ball3_pay2.txt |
| (b) @lmv3eng | present in /proc/net/unix (game v6 plugin server up) | pay2 script |
| (c) tree count | **[B+0x654728] = 1** (head [B+0x654718]=0x76384d083b00) — 0→1 vs churn baseline | p33_state.sh |
| (d) run-log | 設定 opens panel (focus→panel); 查看運行日誌 opens log modal (關閉); lines canvas-rendered | ball3_set2/log.png |
| game | 28421 alive 21:27+, mCurrentFocus=AppActivity | ps / dumpsys |
| (e) soak | §4 | ball3_soak.sh |
| **activity path** | **also works** — pid 12266 started `for activity .MainActivity` and carries the ball overlay (windows dc1b3ff/43e434 + gold star) alongside its MainActivity splash window: the activity+service combo renders the ball too | ball3_p5.png; dumpsys |

---

## §4 — 5-min soak (ball3_soak.sh) + the p5keyed clobber

- **Soak t0 (05:54:38)**: bot 11242 (v2) alive 04:06, 4 bot windows; game 28421 alive 21:46.
- **Soak t+300 (05:59:38)**: bot **11855 alive 04:46** with **3 ball windows** (900a5df/fb74600/
  957eb3d); game 28421 alive 26:46; **tree count still 1** (`[B+0x654728]=1`, head
  `[B+0x654718]=0x76384d083b00`) — the seed record persists (accumulation holds).
- **Mid-soak clobber**: the bot pid changed 11242→11855 because **bot173 rebuilt + installed the
  p5keyed APK mid-soak** (host APK libhelper md5 = `BF026496296D8F5479DDBE309C96105B` = p5keyed;
  v2 = `A2D6EAA4…`). The p5keyed generation (11855) is **alive with the ball overlay materialized**
  — so **p5keyed works on the service path too** (not just v2). The 腳本開始 toast (05:51:23) belongs
  to the v2 generation; the p5keyed generation's run-loop would need a fresh 啟動 tap (the game-side
  seed record already exists, so the tree count stays 1 either way).
- **Verdict**: the ball overlay is stable on the service path under **both** libhelper fixes; the
  5-min soak shows a resident bot + persistent tree seed + stable game.

---

## §5 — artifacts

- `ball_overlay.md` — this report.
- `tmp/ball3_s1..s9.sh`, `ball3_pay2.sh`, `ball3_soak.sh` — device harnesses (poll/strace/payoff/soak).
- `tmp/ball3_v2.png / ball3_exp.png / ball3_start.png / ball3_e2.png / ball3_set2.png / ball3_log.png`
  — ball + panel + run-log screenshots.
- `tmp/ball3_pay2.txt` — 30 s dialer strace; `tmp/ball3_st*.txt` — churn straces.
- `native/lib_x86_64_libhelper_p5patched_v2.so` (nop fix) / `…_p5keyed.so` (bot173 key fix).
- `smali_out/㓁/Ⲩ.smali` (m7177 re-encode), `smali_out/com/lineagem/botv3/MainActivity.smali`
  (launch public), `patch_smali.py` (passes 9a–9d), `rebuild_apk.py` (NEW_LIBHELPER→v2).
- Sibling reports: `checker_neutral.md` (v6 plugin + tree baseline), `bot173.md` (word-checker +
  p5keyed).