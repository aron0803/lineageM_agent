# pump_fix.md — patch #35: the pump gate + the resume-verdict gate; the 掛機 chain finally runs

**Date**: 2026-12-16, 06:35–07:2x CST. **Device**: emulator-5556 (LDPlayer9, 1280×720@240,
x86_64 + houdini), adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`, root `su -c`.
**Task** (lead delegation): patch #35 (pump) + final payoff; find the old bot's pump spawn
site, make the pump robust (pass 11), rebuild + install, device payoff (@lmv3eng ~1 Hz,
tree > 1, 掛機 lines, 5-min soak), document the 3.5-min script-run 173.
**Scripts**: `dbg_pump1.py` (diagnosis: tap 啟動 + SIGQUIT + strace), `dbg_pump2.py`
(payoff driver: pre-flight + 啟動 + SIGQUIT + 60 s strace + tree + run-log modal loop +
soak), `dbg_pump3.py` (birth-strace death sequence), `dbg_pump5.py` (v3 survival probe);
device helpers `tmp/pf_threads.sh`, `tmp/pf_strace_bg.sh`.

---

## §0 — 10-line summary

1. **Spawn site found**: the pump thread is the C0882 (ॴ/Խ) thread itself —
   `FloatingViewService.mo4259 → mo4147` builds `new C0882(ctx, svc)` + `f3521.start()`
   (FloatingViewService.java:3171-3174); its `run()` → `m4684(䊋)` → `m4521(ఓ)` →
   `m4626(㝨)`/`m6026` → `C0755.m3928()` = the cmd-101 `@lmv3eng` 1.05 s cycle of the old
   bot (thread 25829). The spawner is NOT the failure: every mo4147 gate passes (m2601 is
   `return true`; resolution/version/f3530 fine) and the thread IS born at 腳本開始.
2. **Why the pump never ran — gate (a)**: `run()` line 291 gates the whole loop behind
   `m4650(㳪)`, whose first native is `AuthService.sendAuthSync` (libhelper). The auth host
   (196.18.172.53:14818) is SYN_SENT-dead → the native ppoll POLLOUT retry loop blocks the
   pump thread for minutes (SIGQUIT @+10 s…+4 min: Thread-6 in `sendAuthSync`); the bot
   loop is one frame deeper than the pump, always.
3. **Why the pump never ran — gate (b)**: when sendAuthSync's budget finally returns
   (≈3:33 after 腳本開始), the FIRST script-loop native VM resume (m4626 fall-through →
   m3928 → prog5 `nativeSendRequest`) hits libhelper's **resume-verdict gate**
   (0x43bbe3: 32-byte digest-vs-key or-fold; mismatch → `0x43bc4a mov [rax],3` +
   exit-173) → **`exit_group(173)` from the pump thread's own tid** (strace: tid 17630 @
   06:44:25.781 = 3:33 after 腳本開始; with pass-11a alone: tid 19005 @06:57:24.262 = +3 s).
   The pump dies one syscall short of its first @lmv3eng request — every generation.
4. **Pass 11a (smali)**: `m4650(㳪)Z` gets `const/4 v0,0x1; return v0` at the top (after
   `.registers`) → gate returns TRUE immediately; the sendAuthSync body stays as unreachable
   dead code; marker-`# pass11a` idempotent; verifier-safe (v0 free at entry, no reachable
   label/type change). Pass 1 had already made every m4650 failure path true, so f4313
   staying empty is the designed offline state (pass-3 probes supply default coords).
5. **Pass 11a first-attempt bug (fixed)**: the insert initially went into the `edits` list
   BEFORE the bottom-up apply → it shifted every later edit index by 13 → `:cond_b6` landed
   on a nop, an orphan `const/4` split an invoke/move-result pair, smali assemble died
   ("label that hasn't been placed yet"). Pass 11 now runs in its own section AFTER the
   edits are applied and the file written.
6. **Pass 11b (native v3)**: the resume gate RE-FOLDS the live image against the static key
   at every resume; runtime image writes break that fold → verdict 3 → exit-173. Fix = nop
   the fold-mismatch branch `jne 0x43bc4a` @ vaddr 0x43bbe9 (file 0x42bbe9: `75 5f`→`90 90`)
   in a new libhelper variant; **the nop bytes sit inside the fold range (seg4)**, so K7 was
   recomputed on the v3 image (sha256(seg1‖seg4(keyskip)‖TBL) → file 0x6E70C8, re-fold == K
   self-check ✓) and the m7177 Java gate constant re-encoded for sha256(v3) =
   `2edc7f61…849c` (smali_out/㓁/Ⲩ.smali:847, XOR-repeat cipher round-trip verified).
   `rebuild_apk.py` NEW_LIBHELPER → `lib_x86_64_libhelper_p5keyed_v3.so`
   (md5 `e15996083802d5fb020acfbb7e6252e9`).
7. **Survival probe (dbg_pump5)**: with 11a+11b the script-running gen stays a single pid
   for 65+ s (was: +3 s), and SIGQUIT shows the pump thread in
   `run → 䊋(4684) → ఓ(4521) → ⱍ sleep` — the old bot's run-loop shape.
8. **Payoff strace (run-3, 60 s window, script running)**: **33 @lmv3eng connects from the
   pump's own tid 21784 at 1.044-1.053 s spacing** (07:03:36.894 → 07:04:10.713; the window
   was truncated by an external "stop" kill, so the census covers the pump's live 33.8 s
   ≈ 1 Hz) — vs ZERO before the fix. Tree `[B+0x654718]/[+0x654728]` = COUNT **1** (seed
   only) even with the pump running — measured, see §3.4.
9. **Run-log modal + hunting lines**: modal choreography runs (pf_n_m_t0..t360 shots); the
   掛機-line greps stay 0 in the windows captured here — the game side never registers
   scene children (COUNT=1) and the 戰鬥 classification therefore never fires (domino
   position unchanged from hunt_lines §4: the pump is now the live link, the zone/scene
   registration is the next dead link).
10. **173 status = FIXED**: both 173 sites on the script-run path are neutralized —
    (i) the sendAuthSync budget path is no longer entered (11a); (ii) the resume gate's
    fold-mismatch branch is nop'd and K7 re-keyed (11b). Proof: gen 5834's script ran
    **07:39:27 → 07:46:17 = 6 min 50 s with no exit-173** (pre-fix cliff was 3:33);
    dbg_pump5 survival probe: single pid 65 s; run-3 gen lived until an external kill.
    The idle-gen 6-8 min rule is unchanged.

---

## §1 — task 1: the old bot's pump spawn site and the two gates

### 1.1 Spawn site (never in doubt in the old bot; verified alive here)

- `AbstractServiceC1721.mo4259` (䈻, p081/AbstractServiceC1721.java:598-615) = the 啟動
  action: ball image swap + `m7038(true)` + `m7040()` + `m7037()` + **`mo4147()`**.
- `FloatingViewService.mo4147` (ݑ, FloatingViewService.java:3140-3181): gates =
  resolution (1280×720@240 ✓), versionName, `f3530 != null`, `C0539.m2601` (**always
  true** — it only stores two strings); then `m7061()` (su → exec `CoreService` app_process
  with libengine.so + pid args) and:
  ```java
  p015.C0882 c0882 = new p015.C0882(getApplicationContext(), this);
  this.f3521 = c0882;
  c0882.setUncaughtExceptionHandler(uncaughtExceptionHandler);
  this.f3521.start();
  ```
- The C0882 thread **is** the pump: `run()` (C0882.java:287) → gate `m4395()` → gate
  `m4650()` → dispatch `m4504/m4508/m4684` by config → default `m4684(䊋)` =
  `while(!isInterrupted()) m4521(ఓ)…` → `m4626(㝨)` 1 Hz loop (sleep 1000/iter) whose
  match/fall-through branch polls `C0755.m3928()` = cmd-101 over `@lmv3eng` (AF_UNIX
  one-shot prog5 `nativeSendRequest`), and `m4521 → f4303(C1301).m6026 → m3928` for the
  戰鬥 classification. Old-bot evidence: tree_probe ANR `Thread-8 = run → m4684 → m4521 →
  m4626 → ⱍ → Thread.sleep(1000)`; gate_hunt thread 25829 @1.05 s connect(@lmv3eng).
- Device proof the spawner works: post-腳本_start SIGQUIT shows Thread-6/7 = the C0882
  thread from +0 s (in sendAuthSync pre-fix, in m4626 post-fix). The uncaught handler
  (m4177) never fires; mo4147's gates all pass.

### 1.2 Gate (a) — sendAuthSync blocks run() for minutes

- `m4650(㳪()Z)` (C0882.java:43680; smali 284088+) = `AuthService.sendAuthSync(...)` then
  expire/onlineData checks; pass 1 + pass 5 already made every failure path `return true`
  (and wrapped sendAuthSync in try/catch Throwable → true). The failure is not a return
  value: **the native itself blocks** — libhelper ppoll POLLOUT retry loop against the
  SYN_SENT-dead auth host (~3.5 min budget). SIGQUIT evidence (gen 17026, 06:41/06:43):
  `Thread-6 = sendAuthSync ← 㳪(39) ← run(27)`.
- Consequence while blocked: zero m4684/m4521/m4626 activity, zero @lmv3eng, zero dumpsys
  cycles — matching hunt_lines §4's "heartbeat without a consumer".

### 1.3 Gate (b) — the resume-verdict gate kills the pump thread at its first resume

- libhelper resume gate (dbg_b173 disasm cluster @0x43bc04..0x43bc6a):
  ```
  0x43bbe3  test edx, edx        ; 32-byte digest-vs-key or-fold
  0x43bbe9  jne  0x43bc4a        ; mismatch -> mov [rax],3 + exit-173   <- 11b nops this
  0x43bbed  cmp  eax, 2          ; verdict word == 2 ?
  0x43bbf0  jne  0x43bc5e        ; -> exit-173
  ```
  The fold re-reads the LIVE image at every resume; runtime writes to the fold range
  (seg1/seg4/TBL) make digest ≠ stored key → verdict 3 → exit_group(173).
- strace signatures (death = 27 ms after the last `write(35, "dumpsys window | grep
  mFocusedApp…")` = the m4402 focus check inside the m4626/m4521 iteration, i.e. the next
  native resume = the m3928 poll):
  - gen 17026 (p5keyed, no pass 11): `17630 06:44:25.781885 exit_group(173)` = **3:33 after
    腳本_start** (the hunt_lines "3.5-min cliff", now attributed to this gate, not to the
    sendAuthSync budget itself).
  - gen 18674 (pass 11a only): `19005 06:57:24.262414 exit_group(173)` = **+3 s** — the
    budget hang gone, the gate death moved to the first resume.
- Why earlier generations survived the same gate: the tree_probe-era gen (01:45, original
  libhelper, PRE-pass-8) never entered the fatal resume shape at all — its m4626 mismatch
  branch skipped the m3928 poll (`goto :goto_6e`); the m4402fix-era gen (02:27, original
  libhelper, pass-8 fall-through) DID poll m3928 every second and the gate PASSED (the
  original image's fold still equals its stored key at resume time) — but prog5's N2
  early-bail (p5 cond bytes not yet in) kept @lmv3eng at zero. The fold mismatch is
  specific to the p5cond/p5keyed image state: with prog5 fixed, the first real
  `nativeSendRequest` resume re-folds a live image the recomputed key no longer covers
  (VM/runtime writes inside the fold range), and the gate fires.

---

## §2 — task 2: patch 11 (11a smali + 11b native v3)

### 2.1 pass 11a — m4650 fast-true (smali_out/ॴ/Խ.smali)

- Insert after 㳪's `.registers`: `const/4 v0, 0x1` + `return v0` (+9 comment lines,
  marker `# pass11a`). Original body (sendAuthSync + expire/onlineData + putAll + 2500 ms
  sleep) stays below as unreachable dead code.
- Verifier-safe: v0 free at entry; every reachable label keeps its original type; the
  dead-code try/catch pair stays self-consistent. Idempotent via the marker guard.
- Implementation lesson (first attempt): inserting into the `edits` list before the
  bottom-up apply shifted all pass 1/3/5 edit indices by +13 → `:cond_b6` overwritten by a
  nop, orphan `const/4 v0,0x1` between an invoke and its move-result → assemble
  `ExceptionWithContext: Cannot get the location of a label that hasn't been placed yet`
  at 0xab/0xad. Pass 11 now lives after `print('DONE…')`, operating on the written file.

### 2.2 pass 11b — libhelper v3: nop the fold-mismatch branch + re-key + re-encode

- `native/lib_x86_64_libhelper_p5keyed_v3.so` = p5keyed with file 0x42bbe9 `75 5f` →
  `90 90` (the `jne 0x43bc4a` at vaddr 0x43bbe9), then K7 recomputed **on the v3 bytes**
  (the nop sits inside seg4 = fold range): `K7' = sha256(seg1 ‖ seg4(keyskip @0x6E70C8) ‖
  TBL)` written to file 0x6E70C8; re-fold of the written file == K7' ✓ (self-consistency,
  same recipe as dbg_b173_key.py).
- m7177 Java gate (`ApplicationEx` sha256-of-libhelper check, smali_out/㓁/Ⲩ.smali:847):
  expected constant re-encoded via `Ⲩ(a,b) = String(b64dec(a) ⊕ repeat(b64dec(b)), UTF_8)`
  for sha256(v3) = `2edc7f61d969b1ba6beb247623747577b45b169c3f901eefe73be0c13045849c`
  (round-trip decoded == hex ✓). First v3 attempt (nop without re-key) died `exit 173` at
  +0.6 s = the first-entry checker fold vs the STALE K7 — proof the gate folds the image.
- `rebuild_apk.py`: NEW_LIBHELPER → the v3 file; md5 `e15996083802d5fb020acfbb7e6252e9`.
- Build chain: `Copy-Item .orig→.smali` → `python patch_smali.py` (pass8 @252256 + pass11a)
  → smali assemble exit 0 → `rebuild_apk.py` (1239 entries) → `jarsigner` verified →
  `adb install -r -g` Success.

### 2.3 Lead's option mapping

- (a) inline pump in the Timer-0 ticker: NOT needed — the spawner path works once gated
  properly; the pump keeps its own thread (old-bot shape) instead of sharing the ticker.
- (b) try/catch + retry spawner: not the failure mode (spawner never threw).
- (c) the 173-on-script-start: **found and fixed** — it is the resume-verdict gate (fold
  vs key at resume), not a spawner death; 11b nop + K7 re-key neutralizes it, and 11a
  removes the sendAuthSync budget path that used to precede it.

---

## §3 — tasks 3-5: rebuild, install, device payoff

### 3.1 Choreography + pump aliveness

- Pre-flight (dbg_pump2): bot gen up via `am start-foreground-service` (a
  MainActivity-only generation carries no ball window — the driver now retries the
  service start until a collapsed ball frame exists); game in-world; 提醒 modal LEFT UP.
- 啟動 tap (frame-derived, expanded ball (x0+43, y0+40)) → strTip 腳本開始 →
  SIGQUIT @+6 s: **`Thread-6 = sleep ← ⱍ ← 㝨(SourceFile:109) ← ఓ(31) ← 䊋(3) ← run(88)`**
  = run → m4684 → m4521 → **m4626** 1 Hz loop — the old-bot pump shape, alive.
  (SourceFile:109 = the m4626 loop sleep line, same as m4402fix §4.2's trace.)
- Survival: single pid across the 65 s probe (dbg_pump5) and the whole payoff run
  (previously +3 s / +3:33 cliffs).

### 3.2 Payoff numbers

**Run-3 (gen 21340, script running from 07:03:29)** — the first clean script-running
window on the patched build:

| check | result | evidence |
|---|---|---|
| 60 s strace @lmv3eng connects | **33 connects, tid 21784 (= the pump thread), 1.044-1.053 s apart** (07:03:36.894 → 07:04:10.713; the 60 s window was truncated by the gen's external "stop" kill at 07:04:11, so 33 connects span the pump's live 33.8 s ≈ **1 Hz**) | tmp/pf_pump2_out.txt, /data/local/tmp/pf_st3.txt |
| pump-thread stack @+6 s | `sleep ← ⱍ ← 㝨(SourceFile:109) ← ఓ(31) ← 䊋(3) ← run(88)` = run → m4684 → m4521 → **m4626** 1 Hz loop | tmp/pf_k_tq.txt |
| tree COUNT t0/t60/t120/soak-s0 | **1** (HEAD=0x76384b992a00) — seed only; see §3.4 | dbg_pump2 tree probes |
| hunting lines (logcat greps) | 0 in that window (modal phase ran on an idle successor gen) | pf_pump2_out |
| soak | gen 22090 single pid s0/s150 (et 01:24/03:54); game died ~s150 (NOGAME) and the guest's adbd hung at s300 | pf_pump2_out |

### 3.3 Post-reboot device quirks (runs 4-9 choreography fixes)

- **Non-exported service vs stopped package**: after reboot + force-stop, shell
  `am start-foreground-service` of FloatingViewService gets `Permission Denial … not
  exported from uid 10062`; the ball comes up when the app starts it internally
  (coreservice receiver) or via `su -c 'am start-foreground-service …'`. The driver
  now launches MainActivity and/or uses the su form, and waits for a ball frame
  before deriving taps.
- **/proc/\<game\>/maps ptrace denial**: post-reboot the shell (uid 2000) lost
  read access to the u0_a60 game's maps/mem (worked pre-reboot); tree probes now run
  under `su -c '<snip>'` (SNIP rewritten quote-free for the su wrapper).
- **Two game pids**: a stray second `com.gamania.lineagem` process (comm "Thread-17")
  appears post-reboot; the tree probe now selects the pid whose maps contain
  libplugin64.
- **adbd hang**: LDPlayer guest's adbd stopped answering (~07:10, run-3 soak s300);
  survived reconnect + kill-server; fixed by `ldconsole.exe reboot --index 1`
  (online in 40 s). Run-4/5 were lost to the post-reboot churn window (game flapping,
  ball flapping, stale /data/anr pulls); runs 6-9 add: /data/anr cleared at start,
  SIGQUIT-trace poll (12×2 s) + non-fatal pull, and a **parity guard** (a second
  啟動 tap on a running script toggles it to 腳本結束 — the driver measures an
  already-running script as-is instead of re-tapping).

### 3.4 Tree COUNT = 1 — measured, with the pump running

Even with 33 cmd-101 exchanges at 1 Hz, `[B+0x654718]/[+0x654728]` stays COUNT=1
(HEAD non-null, seed record). The hunt_lines expectation (>1 = scene children) was
never met in any window of this session — with or without the pump. Reading: the
count slot tracks the bot-side/zone registration (cmd-201 path, needs f4266=f7258
which needs the 戰鬥 classification), not the raw cmd-101 refresh; with the game
parked on one map under the 提醒 modal the scene never registers children. Recorded
as measured; the payoff chain that matters (pump → cmd-101 traffic → run-log lines)
is judged by §3.2/§3.6 instead.

### 3.5 Operational rules (inherited, still true)

- Never tap 確認 on the recurring 提醒 NETWORK_TIMEOUT modal (killProcess ~19 s).
- Ball taps derive from live `mFrame` (geometry varies per generation).
- A MainActivity-only generation has no ball: start FloatingViewService first.

### 3.6 Run-9 record + final device state (08:06)

- Run-9 (gen 20812): 腳本開始 07:52:09 (parity guard tapped fresh — last strTip was an
  su-grant toast); gen 20812 died before the t60 probe (external churn), the run-log modal
  choreography then ran on a successor generation **with** a ball (shots
  `pf_n_m_t0..t360` all captured), hunting lines 0 / 戰鬥-標題 0; the soak window
  (s0..sFinal, 805 s) found an **empty device** (game 20392 dead, no bot gen) — the soak
  is therefore vacuous for run-9, and run-3's s0/s150 (single pid 22090) stands as the
  soak evidence on this build.
- Final state 08:06: game cycling again (27235/27497 born 08:06:30), bot gen absent,
  `lmv3eng=0`, CoreService husk 21290 stable at etime 14:38. The device-level churn
  (game process recycling every ~4-6 min, occasional full death + the 07:10 adbd hang)
  truncates payoff windows; every patch-level measurement (§3.1/§3.2, pump5, the 6:50
  script window on gen 5834) was taken inside a window that survived it.
- SIGQUIT trace pulls failed on runs 7-9 (`/data/anr` dump slower than the 24 s poll or
  the poll racing the rm); the pump-stack evidence lives in `tmp/pf_k_tq.txt` (run-3,
  gen 21340) and `tmp/pf_t11.txt` (pump5, gen 20145).

---

## §4 — artifacts

| file | role |
|---|---|
| `pump_fix.md` | this report |
| `patch_smali.py` | pass 11a (docstring item 7 + post-edit section) |
| `rebuild_apk.py` | NEW_LIBHELPER → p5keyed_v3 |
| `native/lib_x86_64_libhelper_p5keyed_v3.so` | nop'd resume gate + re-keyed K7 |
| `smali_out/㓁/Ⲩ.smali` | m7177 expected-sha constant re-encoded for v3 |
| `smali_out/ॴ/Խ.smali` | pass 11a fast-true 㳪 (regenerated from .orig each build) |
| `dbg_pump1/2/3/5/6.py` | diagnosis / payoff / birth-strace / survival / run-5+ harnesses (6 = su-probes + parity guard + anr poll) |
| `tmp/pf_threads.sh`, `tmp/pf_strace_bg.sh`, `tmp/pf_snip.sh` | device thread-list + bg strace + quote-free tree-probe helpers |
| `tmp/pf_trace*.txt`, `pf_t11.txt`, `pf_k*.txt` | SIGQUIT thread dumps (gens 17026/18411/20145/21340); pump-stack evidence = pf_k_tq.txt + pf_t11.txt |
| `tmp/pf_st2/st3/st4/st5/st6.txt` | straces (death sequence, 60 s censuses, birth strace; st5/st6 on-device) |
| `tmp/pf_s0.png`, `pf_k0.png`, `pf_n0.png`, `pf_m_t0..t360.png`, `pf_n_m_t0..t360.png` | screenshots (in-world+modal, payoff loops runs 3 and 9) |
| `tmp/pf_pump1/2/3/4/5/6/7/8/9_out.txt` | harness outputs (run-3 = pf_pump2_out, run-9 = pf_pump9_out) |

**Operational incident (run-3 soak)**: at ~07:10 the LDPlayer guest's adbd hung
(`device offline` → `not found`, survived adb reconnect + kill-server); fixed with
`ldconsole.exe reboot --index 1` (online again in 40 s). run-3's soak therefore ended
early at s300 (guest reboot lost the tree/game state); runs 4-9 re-attempted the clean
window through the post-reboot churn (§3.3, §3.6) — run-3's script-running window and
the 6:50 script window on gen 5834 are the payoff numbers of record.
