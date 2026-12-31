# reapply261216.md — full 1209 crack re-applied onto the 261216 APK

- **Date:** 2026-12-16 · **Device:** emulator-5556 (1280×720, shared with drain-fix sibling)
- **Source APK:** `downloads\lineagem_botv3_261216.apk` (19,113,148 B; versionName **261216**;
  splash stamp **20261216093302**; game title shows **1.8.69**)
- **Output:** `lineagem_botv3_261216_cracked.apk` — 19,417,891 B, **1239 entries**,
  jarsigner `crack.keystore/lineagemcrack` → **jar verified**; `adb install -r -g` **Success**.
- **Chain:** `patch_smali_261216.py` → `smali a smali_out_261216 -o classes_261216_patched.dex`
  (exit 0, 5,813,840 B) → `rebuild_apk_261216.py` → jarsigner → install.

## 1. Why a port was needed: the name pool re-randomized

The 261216 dex (3,342,272 B; baksmali → `smali_out_261216/`, 2969 files; main class
377,362 L) re-obfuscated **every** synthetic name. Real names survive
(`com.lineagem.botv3.*`, androidx). Signature-multiset matching fails (type names inside
signatures), so every patch site was re-anchored by **shape**:

| role | 1209 | 261216 | verification |
|---|---|---|---|
| main class | ॴ/Խ | **䉗/ढ** | walk/auth-gate/m4626 anchors |
| auth gate m4650 | 㳪()Z | **ᤑ()Z** [132570..133111] | sendAuthSync @132650, `.registers 9`, `:goto_bf` @132958 |
| walk m4640 | 㪕(String,IZ)Z | **㨲(String,IZ)Z** @301496 | 20 call sites |
| waypoint map field | 䅗:Lᮋ/Խ; | **ᢟ:Lধ/ढ;** | GETM = `Lধ/ढ;->get(Object)Object` |
| trial dialog | ڙ/ᡋ;->ܓ(String)V | **㘋/ܟ;->㰚(String)V** | 5 calls in ᤑ (old 4 — all nop'd) |
| dialog focus fn | ڙ/ᡋ;.䅮()String | 㘋/ܟ;.ⵁ()String @1985 | dumpsys-focus method |
| m4626 | 㝨()V | **㔇()V** [215549..216014] | `goto :goto_6e` @215726, `:cond_58` @215729 |
| waypoint key method | ᱽ/わ$Ⲩ;->䅮()String | **per-site** (ⵁ/ᙝ/㣕/ढ/ڃ) | pass-12 re-derives per site |
| FVS superclass | Ⲵ/Խ | **ⶮ/ढ** | onCreate/ᱞ anchors |
| ball field / method | ⰼ:ViewGroup / 㔋()V | **ⵢ:Landroid/view/ViewGroup;** / **ᱞ()V** | S5a/S6 probes |
| heartbeat inner | FloatingViewService$Ṝ | **FloatingViewService$ᵋ** | run() @77, exit @108 |
| m7177 word-checker | 㓁/Ⲩ | **䄨/ᝠ** | gate ᝠ()String; x86_64 branch @452/456 |
| MainActivity.launch | private→public | **still private** @138 | pass 15 re-publicizes |

Helper name ㊕ free in the new tree; no pre-existing patch markers; `.orig` snapshots
created by the patcher itself (main class + `$ᵋ`) and restored on every run → idempotent.

## 2. Smali port — `patch_smali_261216.py` (36 edits, same count as 1209)

All 1209 logic carried verbatim; only anchors/names changed:

1. **pass 1/1b/2/3** — goto_bf const flip, 2 isAuth sites (@2743 v4, @309831 v5),
   5 trial-dialog nops, 14 waypoint probes (same 14-gate write-first audit).
   **The hardcoded skip `(254298, 257964)` became shape detection**: a paired site whose
   gate vkey is written by a *primitive* `move-result` (Boolean/int feature gate) is
   skipped → pass 12. Found **3** Boolean sites (old: 2).
2. **pass 5** — sendAuthSync try/catch wrap @132650 (same).
3. **pass 7 (variant B)** — 1 site (call @157209, 㖖-analog). `VTMP` no longer hand-picked:
   dynamic dead-register search (zero `\bvN\b` in [label..end] + dead p-alias) — **landed on
   v19, the same register the old tree hand-verified**.
4. **pass 8** — m4626 mismatch-branch `goto :goto_6e` @215726 deleted (fall-through into
   `:cond_58`); sanity `move-result-wide v1` above ✓ (identical shape).
5. **pass 11a** — ᤑ fast-true insert after `.registers` @132594 (pump-fix).
6. **pass 12** — per-site key invoke recovered from the walk block's own
   `move-result-object keyreg` ← key invoke. Both 㠇-analog gates (@193838, @239035) use
   `invoke-virtual/range {p1 .. p1}, Lᔁ/㳰$ᝠ;->ⵁ()String` with keyreg v6 — dirty-state
   keyreg audit reproduces the old v6-scratch audit. **Third Boolean pairing (@366563)
   soft-skipped**: key receiver v4 rewritten between gate and key invoke (loose pairing,
   ኂ-gate not a feature gate) — probe would use a stale receiver.
7. **pass 4/6/9a** — `$ᵋ` restore-from-.orig, heartbeat try/catch wrap, exit(0)→nop @111.
8. **pass 9b/9c/9d** — ball-window safety net (`Lⶮ/ढ;->ⵢ` iget + `ᱞ()` guard), launch-prime
   before initialize @23737, BALL3P probes S1–S6 (S6 = superclass ᱞ entry @2168).
9. **pass 13** — **guarded no-op**: the 261216 FVS pair (`"gRXwisyY\n"` ⊕ repeat
   `"sDvIpPqh…g="`) already decodes to **"1.8.69"** (verified); re-derivation branch kept
   for a future version bump.
10. **pass 14 (new)** — m7177 x86_64-branch enc constant re-encoded to
    sha256(patched libhelper) = `77361974…` @line 453 (cipher
    `b64(sha-hex ⊕ repeat(b64dec(key)))`, round-trip verified). arm64 branch **verified
    consistent untouched** (decodes to sha256 of the new arm64 libhelper =
    `c79c9021…`); mid branch decodes to `"x86_64"` (ABI string) — untouched, as in 1209.
11. **pass 15 (new)** — `MainActivity.launch` private→public @138 (pass 9c needs it).

## 3. Native libhelper — `dbg_r26_helper*.py` → `native\lib_x86_64_libhelper_261216_v3.so`

Whole region shifted −0x60 vs old; pool fingerprint scan relocated everything:

- TBL @0x8a8000 → checker table → key block **KEYF=0x6e7068**; prog5 pool @**0x770d30**
  (K1=0xcd, K2=0x7d, nrec=3235; rec indices identical to old).
- **rec261** @0x774649: 0x06→0x02; **rec982** @0x77e401: 0xd7→0xda (cond bytes).
- **resume gate**: `jne` @0x42bb89 → `90 90` (32-iter or-fold loop @0x43bb50.. intact).
- **K7' re-fold** @0x6e7068 = `5f1dbacb4cd62bd01c16cacbb2d89eef46c8486cd006b13ddad1242e978a9206`
  (self-consistent ✓; 35 diff bytes).
- md5 `82ecba267a6fc804289a20e0d7151714`, sha256 `77361974a0966d890e1bc29f26723d4b1f2110ab55e54603142ed8e7e1a27602`
  → fed to pass 14. arm64 libhelper untouched (m7177 arm64 branch matches it as shipped).

## 4. Native plugin — `dbg_r26_plugin*.py` → `decrypted\libplugin64_261216_tp3.{so,bin}`

New image = **same phdr layout, L9 filesz 0xbd970→0xbdb50 (+0x1e0)**; code fully recompiled
(978,894 diff B vs v6.so) → every #33/#tp2 site re-derived by shape:

| site | old (v6/tp2) | new 261216 | how found |
|---|---|---|---|
| trampoline (overwritten `adrp x0,0x654000`) | 0x29eedc | **0x29eefc** (cont 0x29ef00 `add x0,x0,#0x148`) | tree-lock adrp+add scan |
| cave (16-instr tp2 form) | 0x47babc | **0x47babc** — the *only* ≥0x44 zero-run in L2, same vaddr | zero-run scan |
| seedNode | 0x2c77b8 | **0x2c77b0** (stp x29,x30,[sp,#-0x40]! prologue; lock/count inside) | lock-site chain |
| scene-root slot | [B+0xaa0] write-once | [B+0xaa0] write-once @0x2970dc/0x2970f8 | write-once shape + rootUpdateScene matcher |
| count slot | [B+0x728] | [B+0x728] (seedNode reads @0x2c78f8) | immediate histogram |
| stage-2 key | file 0x6ebe50 | **file 0x6ec010** = `a87a3910…a2c14` | fold self-consistency scan (new L9 end 0x709b50) |

- Cave disasm round-trip: `stp/stp/adrp/ldr/cmp/b.gt/ldr/cbz/bl/nop×3/ldp/ldp/adrp/b` ✓
  (bl → 0x2c77b0, b → 0x29ef00, re-exec `adrp x0,0x654000`).
- Diff vs decoded-orig: 92 B in 9 groups (trampoline 4 B + cave 0x40 B + key 32 B) ✓.
- Re-wrap: `bin = so ⊕ loader-ks` (ks from the v6 bin/so pair; **libload_x64.bin is
  byte-identical between the two APKs** → keystream valid); involution ✓.
- so md5 `248d8c5f886b6679a86d9e3d55b05803`; bin md5 `f9ce0d4a995ea7fec83ee22f3cc5c34d`;
  both 7,472,064 B.

## 5. Device verification (emulator-5556)

| check | result | evidence |
|---|---|---|
| install | `install -r -g` Success (same pkg+sig as old cracked) | adb out |
| splash | 手遊助手 / 不封號才好玩 / 立即啟動; stamp **20261216093302** | `tmp\r26_s1_splash.png` |
| 立即啟動 → service | **BALL3P chain ×2 gens**: initialize returned → init TRUE → m7051 enter → super.onCreate returned → guard: reached ball_present | logcat |
| ball overlay | 3 botv3 windows; star ball right edge; menu 啟動/設定 | `tmp\r26_s2_ball.png`, `r26_s8_menu2.png` |
| 啟動 / pump | menu collapses; **su-strace 30 s: fwmarkd ok + 27042 ECONNREFUSED @1 Hz (90 connects)**; @lmv3eng 0 in window = bot173 precedent (game-side handshake gate) | `r26_str5.txt` |
| game | title 1.8.69 → 登錄中 → 選擇角色 (古一 Lv90) → **in-world 風木村莊** with SELF/AUTO markers — no NETWORK_TIMEOUT stall (further than bot173) | `r26_s5..s11.png` |
| run-log modal | ball→設定: [系統] 啟動遊戲 / [初始化] 完成 lines + **助手版本：261216** behind modal | `r26_s12_settings.png` |
| plugin-mapped state | **0/10+ game generations fired the sharedcpp trigger** (24-iter/8-min poll + 5 manual gens + sibling's same on gen 30816); `logcat -c` capture of a fresh gen: bridge loads ncgm/ncplatformsdk/nccr but **no sharedcpp/loadLibraryExt line**; `.so` removed-after-dlopen is the normal pattern; old immutable bin (chattr +i) blocked bot re-extract → **manual tp3-bin push per drain_fix flow** | `r26_poll.sh` out, logcat |
| tree probe | pending a fired generation (cave statically verified: disasm round-trip + key self-consistency + slot offsets identical to old) | — |
| ptrace note | shell-uid ptrace **EPERM** on app pids this generation; `su 0 strace` works (old gens traced from shell) | r26_str3.err |
| 5-min soak | bot 30159 resident; game gens churn via manage loop (6444-down restart, expected) | §6 |

## 6. Soak

t0 10:57 → **11:06 (t+9 min)**: bot **30159 alive 33:52** (same pid since 10:32 — resident
through the whole window, no churn), **5 bot windows**, `exit_group(173)` count **0**,
crash dialog **0**. Game generations churn every ~2-3 min via the manage-loop restart
(the 6444-down path — expected while the plugin trigger is un-fired); each new generation
re-rolls the trigger dice. BALL3P/ball/panel state stable throughout.

## 7. Carry-over vs re-derivation

**Carried verbatim (logic unchanged):** goto_bf flip, isAuth×2, dialog nops, 14 waypoint
probes + write-first audit, variant-B save/restore, m4626 fall-through, sendAuthSync wrap,
pump-fix fast-true, heartbeat revert+wrap+nop, ball guard, launch-prime, BALL3P probes,
libhelper rec/jne/K7 recipe, plugin cave+trampoline recipe, m7177 cipher recipe,
launch-publicize.

**Needed re-derivation (names/sites/keys only):** every obfuscated anchor (§1 table);
per-site pass-12 key invokes; Boolean-merge skip set (shape detection, 3 sites, 1 soft-skip);
variant-B vTMP (dynamic — landed v19); plugin trampoline/cave/seedNode/slot vaddrs;
stage-2 key file offset; libhelper segment/pool/key offsets; m7177 enc constant; version
pair (already 1.8.69 → guarded no-op).

**Environment discoveries:** chattr +i on the device bin blocks bot re-extract (manual push
needed, drain_fix flow); shell-uid ptrace denied (su-strace); game generations churn every
~2-3 min while 6444 is down (manage-loop restarts = trigger dice rolls).

## 8. Closing summary (10 lines)

1. Ported the full 1209 crack onto 261216: re-anchored every name (main 䉗/ढ, walk 㨲,
   gate ᤑ, m4626 㔇, map ᢟ:Lধ/ढ, dialog 㘋/ܟ;->㰚, superclass ⶮ/ढ, ball ⵢ/ᱞ,
   heartbeat $ᵋ, m7177 䄨/ᝠ) — **36 smali edits, same count as 1209**.
2. Hardcoded skip (254298,257964) → shape detection (primitive `move-result` vkey);
   pass-12 key invoke re-derived per site (`p1.ⵁ()` at both 㠇-analog gates); third
   Boolean pairing soft-skipped (loose); variant-B vTMP dynamic (landed v19 = old's pick).
3. libhelper v3: rec261/rec982 cond bytes + resume-gate jne→nop + K7' re-fold @0x6e7068
   (md5 82ecba26…, sha256 77361974…).
4. Plugin tp3: all sites re-derived in the recompiled image (trampoline 0x29eefc, cave
   0x47babc — same zero-run vaddr, seedNode 0x2c77b0, scene-root [B+0xaa0]); stage-2 key
   moved to 0x6ec010 (new L9 end 0x709b50); re-wrap with the unchanged loader keystream.
5. m7177 x86_64 branch re-encoded to the patched libhelper sha (pass 14); arm64 branch
   verified consistent untouched; pass 13 = guarded no-op (261216 ships 1.8.69); pass 15
   launch private→public.
6. Build: assemble exit 0 (5,813,840 B dex) → rebuild 1239 entries → jarsigner **jar
   verified** → `install -r -g` Success on emulator-5556.
7. Device: splash (20261216093302) → 立即啟動 → BALL3P chain → 3 bot windows → 啟動 →
   game **in-world** (風木村莊, v1.8.69) — further than bot173 (no NETWORK_TIMEOUT stall).
8. Pump verified: su-strace 30 s = fwmarkd ok + 27042 ECONNREFUSED @1 Hz (90 connects);
   @lmv3eng 0 in window = bot173 precedent; run-log modal shows 助手版本 261216.
9. Plugin-mapped state 0/10+ generations this session (sharedcpp trigger un-fired; sibling
   saw the same); immutable old bin blocked re-extract → manual tp3 push per drain_fix
   flow; tree probe pending a fired generation (cave statically verified).
10. Soak t+9 min: bot pid resident 33:52, 5 bot windows, 0 exit-173, 0 crash; every 1209
    fix carried — only names/sites/keys re-derived, zero logic changes.
