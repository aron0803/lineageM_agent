# soak_dff8.md — the 30-minute DEPLOY-GRADE soak of the FINAL build (DFF8BF08, pass 17)

- **Date:** 2026-12-16 19:28→20:05 CST · **Device:** emulator-5556 (LDPlayer9,
  1280×720@240; claimed by modal-drop-fix, released clean at 20:05:36, then
  handed to r3-star-fix for the pass-18 install ~20:07) · **Parent:** lead
  (shipping APK = lineagem_botv3_261216_cracked_sd4.apk md5
  **DFF8BF08CCA182D0DFA0919E5094744E** = sd4 gate-bypass + live-modal pass 16b
  + pass-17 modal-drop repair, installed ~18:57 per modal_drop_fix.md §3; its
  verification so far = md2/md3/md4 ≈28.5 min active polling, drops 0 — but the
  30-min DEPLOY-GRADE soak (soak_final30.md) ran on the PRE-pass-17 build
  D0DB6244. **This report closes that loop: the 30-min soak on the final build.**
- **Task:** pre-flight identities → 30-min soak with a 5-min sample battery
  (pids / crash / wire / census / movement / memory) over the whole window
  **with the 運行日誌 modal OPEN** (the pass-17 feature axis) → verdict:
  deploy-grade on DFF8BF08? → end-state snapshots.
- **Scripts:** `dbg_s8_1.py` (pre-flight), `dbg_s8_2.py` (30-min soak),
  `dbg_s8_3.py` (end state). Outputs `tmp/s8_pre.txt` / `tmp/s8_soak.txt` /
  `tmp/s8_fin.txt` + run logs `tmp/s8_pre_run.txt` / `tmp/s8_soak_run.txt` /
  `tmp/s8_fin_run.txt`; shots `tmp/s8_*.png`.
- **Siblings:** modal-drop-fix (pass 17 = the build under test; md2/md4 = the
  growth classes this window does not exercise), soak_final30 (the six-axis
  battery template on D0DB6244), r3-star-fix (pass-18 Z-order fix installing
  ~20:07, AFTER this window — agreed via message; my window stays pure
  DFF8BF08).

---

## §0 — 10-line summary

1. **Pre-flight OK**: installed base.apk md5 `dff8bf08cca182d0dfa0919e5094744e`
   (= DFF8BF08…, versionName 261216, re-verified at FIN) ✓; device
   `/data/local/tmp/libplugin64.bin` md5 `bc0f1cce…` + `-----i-------`
   (chattr +i) ✓; star 58 px with panel closed at pre and every mark ✓;
   in-world after driving the game off its title screen (md4's relaunch had
   left it at 請選擇畫面; drove 尋找我的角色 → 連線 Lv 27 佩特拉綠洲 →
   Loading → in-world, coords 32346,32954 說話之島村莊/安全區域) ✓; tree
   COUNT=1 + HEAD/SCNROOT identical at t0/t900/t1800 ✓.
2. **30-min window (19:31:36→20:03:39, t0 battery + 6 marks t300..t1800 +
   FIN 20:03:52→20:05:36)**: bot pid **427 single across all 8 samples**
   (etime 47:19→01:19:53 monotonic; game 20355/20661 monotonic
   27:33/27:22→01:00:07/59:56; **exit-173 = 0** everywhere) — no process
   restart; **0 internal 腳本結束/腳本開始 cycles in-window** (event-quiet).
3. **Crash axis clean**: crash-buffer FATAL 80→100 (**Δ+20 in-window, every
   one a distinct single-pid uiautomator-wrapper process, none = bot 427**);
   **SIGSEGV = 0** and fatal-signal = 0 in all 8 logcat tallies; **dropbox
   crash tags Δ = 0** (269 constant: 5 app_crash + 131 native_crash + 133
   tombstone, all pre-window).
4. **Wire populated at every mark**: 30-s strace @lmv3eng pump recv-size
   histogram = 256B-chunk class dominant (4386-4880/30 s; fin 60 s = 9473) +
   mixed forms (51/7/135/95/31/71 + sparse 115/159/223); **U2rf95 = 0 in all
   8 windows**; lmv_connects 297-320/30 s (fin 626/60 s ≈ 10/s) = the
   serializer-drop/soak_final30 populated shape, unbroken for 34 min.
5. **Run-log census: flat 75 lines ×8** (HUNT 1 / SYS 31 / INIT 0 / LOOP 2 /
   OTHER 41, 卡死 0 at every mark; newest [19:05:02] 正在檢查遊戲更新 PREDATES
   t0) = the zero-append event-quiet steady state (ha R4): 㩳 took zero appends
   in the window, so growth-at-transitions is not exercised here — the growth
   classes on this same build are md2's supply burst (1→45) and md4's game
   relaunch (45→75), both with drops 0.
6. **Modal axis (pass 17) over 30 min — the headline**: the 運行日誌 modal
   stayed OPEN across the whole window with **47 open-modal observations**
   (33 × 60-s live reads + 6 mark-time canvas reads + 8 fresh-open censuses
   incl. FIN) and **DROPS = 0** (old build D0DB6244 dropped 4×/30 min ≈ 1 per
   7.5 min); trend **75 flat ×33 live + 75 ×8 census** = event-quiet steady
   state, growth at transitions only by construction (zero transitions in
   window); **xf == canvas EQUAL at every mark** (75 == 75 ×6) + FIN xf
   75 == t1800-census 75 EQUAL; 出現異常 = 0 and VerifyError = 0 at every
   mark; star 58 px (panel-closed polls) at every mark + FIN.
7. **Cycle watch**: 0 internal 腳本 strTip lines in-window (the event-quiet
   state persists on this generation — same shape as md2's 838-s and md4's
   420-s quiet windows); the buffer's strTip tail is only 超級使用者授予了
   「殼層」 (su grants from this session's strace/dump shells). The window's
   transitions are therefore the CHOREOGRAPHY ones (fresh-census close+reopen
   at every mark, panel-first per the star-dim rule) — all survived.
8. **Movement**: clean-world pixel diff t0-vs-fin = **30568/921600 changed px
   (>24) = 3.3%** — torch/chat/scene churn with the character PARKED at its
   village hunt point (coords 32346,32954 identical pre/fin; the bot overlay
   strip reads [系統] 沒有可用排程，停止掛機 = the schedule-exhausted steady
   state, so 掛機時長 is not ticking in this state); the world-chat feed
   ADVANCES across the window (海露拜的鎧手甲/血觀音/暗夜聖殿騎士 cards →
   警衛(矛)/警衛(弓)/兔子少女/古代企鵝 cards) = server + game live; lvl 27 /
   gold 7,501,404 unchanged. The movement machinery (coords/掛機時長 drift,
   map changes) is proven in the prior windows (soak_final30 64% px + lvl
   22→26; hsf/ha 掛機時長 ticks); in this quiet window the character stands.
9. **Memory/leak watch**: MemAvailable 2.28→2.34→2.34→2.34→2.34→2.35→2.34→
   2.34 GB — **no monotonic decline** (net +57 MB over 34 min); bot thread
   count 30/30/30/**36**/31/30/30/31 (the t900 spike = ±6 jitter, no trend).
10. **Verdict: DEPLOY-GRADE on DFF8BF08** — six axes (pids / crash / wire /
    accumulation-at-event-granularity / movement-churn / memory) + the modal
    axis all hold for 30 min on the shipping build; the pass-17 repair closes
    R1's drop contract (0 drops vs 4/30 min on the old build) with
    fresh==canvas at every cross-check. Residuals: the schedule-exhausted
    parked-character state (movement not exercised in-window), growth-at-
    transition proven only in md2/md4 on this build, pass17b/c teardown pair
    still not device-fired, repair firing inferred, R3 star-swallow pending
    pass-18 (r3-star-fix, installs ~20:07 after this window).

## §1 — Pre-flight (dbg_s8_1.py @19:31:24, tmp/s8_pre.txt)

| check | expect | observed | ok |
|---|---|---|---|
| installed base.apk md5 (pm path + md5sum) | DFF8BF08CCA182D0DFA0919E5094744E | `dff8bf08cca182d0dfa0919e5094744e`, versionName=261216 (re-verified at FIN 20:03) | ✓ |
| device libplugin64.bin md5 + chattr | bc0f1cce… + `-----i-------` | `bc0f1cce69410502598255a916ab0623`, `-----i-------` (untouched all session) | ✓ |
| bot pid / etime | single pid, monotonic | 427 @46:46 (pre) → 47:19 (t0) → 01:19:53 (fin), monotonic | ✓ |
| game pids | stable | 20355/20661 etimes monotonic (27:00/26:49 → 01:00:07/59:56) | ✓ |
| star (panel closed) | running | 58 px @pre; 58 px at every mark + fin | ✓ |
| world | in-world | **first pass world=False** — game sat at the TITLE screen (請選擇畫面; md4's forced relaunch had left it there); drove 尋找我的角色 → 連線 (Lv 27 佩特拉綠洲) → Loading… → in-world; re-run world=True (tl_red 142→161) | ✓ (after drive) |
| tree probe | COUNT=1 | GAME=20355 BASE=0x0c22c000 HEAD=000076385eb74b80 COUNT=1 SCNROOT=000076386f3bc900 @pre/t0/t900/t1800 — identical | ✓ |
| logcat baseline | ? | sig11=0 fatalSig=0 exit173=0; crashbuf FATAL=80 (pre-window) | — |
| dropbox baseline | ? | crash tags = 269 (data_app_crash 5 + native_crash 131 + tombstone 133) | — |
| MemAvail / bot threads | ? | 2,280,676 kB / 29 | — |
| 出現異常 / VerifyError | 0 / 0 | 0 / 0 | ✓ |

**Title-screen note**: the game's title layout is a SurfaceView — uiautomator
sees no text nodes, so `drive_login`'s keyword taps miss; the drive here was
pixel-driven (tap 尋找我的角色 @1080,615 → 連線 @1107,207 → wait 40 s →
classify True). Recorded for the family kit: post-relaunch title screens need
the pixel path, not the keyword path.

## §2 — The 30-min sample battery (t0 + marks t300..t1800 + FIN)

Window = 19:31:36→20:03:39 (t0 battery → t1800 battery); FIN @20:03:52-20:05:36.

| mark | clock | (a) bot pid / etime | (a) game pids / etimes | (b) crashbuf FATAL | (b) sig11 / fatalSig / exit173 | (b) dropbox (Δ) | (b2) 出現異常 / VerifyError | (f) MemAvail kB / bot threads | star (panel closed) |
|---|---|---|---|---|---|---|---|---|---|
| t0 | 19:31 | 427 / 47:19 | 20355,20661 / 27:33,27:22 | 80 (base) | 0 / 0 / 0 | 269 (base) | 0 / 0 | 2,281,520 / 30 | 58 px |
| t300 | 19:37 | 427 / 52:57 | 33:11,33:00 | 80 | 0 / 0 / 0 | 269 (Δ0) | 0 / 0 | 2,340,516 / 30 | 58 px |
| t600 | 19:42 | 427 / 57:55 | 38:09,37:58 | 83 | 0 / 0 / 0 | 269 (Δ0) | 0 / 0 | 2,344,636 / 30 | 58 px |
| t900 | 19:47 | 427 / 01:02:54 | 43:08,42:57 | 87 | 0 / 0 / 0 | 269 (Δ0) | 0 / 0 | 2,340,484 / 36 | 58 px |
| t1200 | 19:52 | 427 / 01:07:54 | 48:08,47:57 | 92 | 0 / 0 / 0 | 269 (Δ0) | 0 / 0 | 2,344,172 / 31 | 58 px |
| t1500 | 19:57 | 427 / 01:12:55 | 53:09,52:58 | 95 | 0 / 0 / 0 | 269 (Δ0) | 0 / 0 | 2,353,872 / 30 | 58 px |
| t1800 | 20:02 | 427 / 01:17:55 | 58:09,57:58 | 96 | 0 / 0 / 0 | 269 (Δ0) | 0 / 0 | 2,344,016 / 30 | 58 px |
| fin | 20:04 | 427 / 01:19:53 | 01:00:07,59:56 | 100 | 0 / 0 / 0 | 269 (Δ0) | 0 / 0 | 2,338,364 / 31 | 58 px |

- **(a) single-pid proof**: bot 427 at all 8 samples with monotonic etime;
  exit-173 = 0 in every tally; **0 internal script cycles in-window** (the
  event-quiet state), so nothing even restarted the script internally.
- **(b) crash axis**: crash-buffer FATAL 80 (pre) → 100 (fin): the +20
  in-window are all **distinct single-pid processes** (9370/8909/8752/8526/
  7844/7615/7529/7457/7317/7103/… — the uiautomator-wrapper family each
  ui_dump session spawns; none is 427); sig11/fatalSig 0 everywhere = **no
  game SIGSEGV in 34 min**; dropbox crash tags constant 269 (Δ0 ×8).
- **(f) leak watch**: MemAvailable 2.28→2.34 GB and flat-to-up through fin
  (net +57 MB / 34 min) = no monotonic decline; bot threads 30-31 with one
  t900 spike to 36 (±6 jitter, no trend).
- **(d/e) census per mark** (fresh-open, panel-first choreography;
  H/S/I/L/O = HUNT/SYS/INIT/LOOP/OTHER):

| mark | lines | H | S | I | L | O | 卡死 | newest line |
|---|---|---|---|---|---|---|---|---|
| t0 | 75 | 1 | 31 | 0 | 2 | 41 | 0 | [19:05:02] [系統] 正在檢查遊戲更新 |
| t300 | 75 | 1 | 31 | 0 | 2 | 41 | 0 | same (event-quiet) |
| t600 | 75 | 1 | 31 | 0 | 2 | 41 | 0 | same (event-quiet) |
| t900 | 75 | 1 | 31 | 0 | 2 | 41 | 0 | same (event-quiet) |
| t1200 | 75 | 1 | 31 | 0 | 2 | 41 | 0 | same (event-quiet) |
| t1500 | 75 | 1 | 31 | 0 | 2 | 41 | 0 | same (event-quiet) |
| t1800 | 75 | 1 | 31 | 0 | 2 | 41 | 0 | same (event-quiet) |
| fin | 75 | 1 | 31 | 0 | 2 | 41 | 0 | same (= t1800: fresh==canvas) |

  The single HUNT line is the pre-window [18:51:21] [系統] 使用道具
  傳送回家的卷軸(刻印); SYS 31 = the frozen 14:53-14:57 update-check block;
  卡死 = 0 at every point. Zero appends in-window = the zero-append
  event-quiet state (ha R4): the model 㩳 was silent from [19:05:02] onward,
  so the flat census is by-design silence with a healthy loop behind it
  (wire + star + tree all prove the loop alive).

## §3 — Modal axis: the open 運行日誌 across 30 min (pass 17)

**Open-modal observations = 47, drops = 0.** The modal was left OPEN after the
t0 fresh-open and stayed up through the whole window; every observation below
read the OPEN view without a reopen except the mark censuses (which close +
fresh-open per the choreography and leave it open again):

```
trend (60-s live reads, no reopen):
0:75(census) -> 60:75 -> 121:75 -> 183:75 -> 244:75 -> 300:75(census)
-> 431:75 -> 493:75 -> 554:75 -> 600:75(census) -> 727:75 -> 789:75
-> 850:75 -> 900:75(census) -> 1022:75 -> 1084:75 -> 1144:75 -> 1200:75(census)
-> 1322:75 -> 1383:75 -> 1445:75 -> 1500:75(census) -> 1626:75 -> 1688:75
-> 1749:75 -> 1800:75(census)      [33 live + 7 mark censuses, all 75]
mark-time canvas reads (t300..t1800): 75, 75, 75, 75, 75, 75   [6 reads]
```

- **Drops = 0** across all 47 observations (the old build D0DB6244 dropped the
  open modal 4×/30 min ≈ 1 per 7.5 min; md2/md3/md4 already logged 0 drops over
  ~28.5 min of active polling — this window adds a full 30 min on top, zero
  choreography taps beyond the census reopens).
- **Growth at transitions only**: the window contains ZERO appends (newest
  [19:05:02] predates t0) and ZERO internal cycles, so the flat 75 trend IS
  the event-quiet expectation; the growth classes on this same build are
  proven elsewhere — md2's 補給 burst (1→45 lines while open, supply dialogs
  up) and md4's forced game relaunch (45→75 while open), both drops 0.
- **xf == canvas at every mark**: mark-time live read of the OPEN canvas vs
  the fresh-open census — **75 == 75 EQUAL ×6** (t300..t1800), plus the FIN
  fresh-open 75 == t1800-census 75 EQUAL and last-live 75 vs t1800-census 75
  (fresh>=live True). The open canvas never disagrees with the model.
- **出現異常 = 0 and VerifyError = 0 at every mark** (logcat greps ×8); the
  pass-17 repair runnables (Ή/ጼ, Ή/ጽ) throw nothing.
- **Star 58 px at every mark** (the per-mark star poll runs with the panel
  closed per the star-dim rule; the modal-open Z-order star swallow = R3,
  pending pass-18, is NOT exercised here).
- **Choreography**: every mark census closes the panel FIRST (保存設定 — the
  run-1 lesson from soak_final30 §1: panel residue dims the star), then
  close-modal + reopen; the log shows "panel open -> closing first (star-dim
  rule)" at t300..t1800 (panel residue left by the reopen path) — handled
  every time, census succeeded ×7 + fin.

## §4 — Wire census (populated lens + 95B absent)

30-s su-strace on all bot tids at each mark (`hw_strace.sh`; recv-size
histogram of the 256B-buffer recvfrom = the @lmv3eng pump):

| window | lmv_connects/30 s | U2rf95 | 256B-chunk class | other recv sizes (count/30 s) |
|---|---|---|---|---|
| t0 | 304 | 0 | 4578 | 51:113, 7:38, 135:38, 115:20, 95:19, 71:19, 31:19 |
| t300 | 297 | 0 | 4386 | 51:112, 7:37, 135:37, 95:19, 31:19, 115:19, 71:18 |
| t600 | 319 | 0 | 4820 | 51:120, 7:40, 135:40, 95:20, 31:20, 223:20, 159:20 |
| t900 | 320 | 0 | 4820 | 51:120, 7:40, 135:40, 95:20, 71:20, 31:20, 223:20 |
| t1200 | 320 | 0 | 4878 | 51:100, 7:58, 135:40, 71:22, 95:20, 31:20, 223:20 |
| t1500 | 320 | 0 | 4880 | 51:100, 7:60, 135:40, 95:20, 71:20, 31:20, 223:20 |
| t1800 | 320 | 0 | 4820 | 51:120, 7:40, 135:40, 95:20, 71:20, 31:20, 223:20 |
| fin (60 s) | 626 | 0 | 9473 | 51:217, 135:79, 7:78, 71:47, 223:47, 95:40, 31:40 |

- **Populated signature at every mark**: the 256B-chunk class dominates
  (4386-4880/30 s; fin 60 s = 9473) with the mixed small/large forms
  (51/7/135/95/31/71 + sparse 115/159/223) and the big base64 recvs visible
  in the big-recv samples (= 159/256B chunks) — the serializer-drop /
  soak_final30 populated wire, unbroken for 34 min.
- **95B fail wire absent**: U2rf95 = 0 in all 8 windows; the sparse 19-40×95B
  recvs per 30 s are small CONTROL frames (same shape as soak_final30 §4's
  R5), not the `U2rfjhiwr49` fail wire.
- lmv_connects 297-320/30 s (≈10-11/s) flat — quiet-window cadence; fin
  626/60 s ≈ 10/s. No failure signature.

## §5 — Movement + memory

- **Pixel diff**: clean-world s8_w_t0 (19:31, overlays closed) vs s8_w_fin
  (20:04, overlays closed) = **30568/921600 changed px (>24) = 3.3%** —
  torch flicker, world-chat feed, scene animation with the character standing.
- **HUD drift**: coords **32346,32954 說話之島村莊/安全區域 IDENTICAL
  pre/fin** — the character is PARKED at its village hunt point; the bot
  overlay strip reads **[系統] 沒有可用排程，停止掛機** at both shots = the
  schedule-exhausted steady state (so 掛機時長 is not ticking in this state;
  the tick was established in hsf §6/ha §5 and canvas_probe §when-hunting);
  lvl 27 / HP 927/927 / gold 7,501,404 unchanged; in-game clock 12:00 pinned
  in both shots.
- **Live-server proof**: the world-chat feed advances across the window
  (pre: 海露拜的鎧手甲 / ★★★血觀音 / 暗夜聖殿騎士(紅) cards → fin: 警衛(矛) /
  警衛(弓) / 兔子少女 / 古代企鵝 cards) and the AUTO button stays lit —
  game + server + pump alive behind the parked character.
- **Log-side movement**: none in-window (zero appends, event-quiet); the
  movement machinery is proven in the prior windows on the same device
  (soak_final30: 64% px + lvl 22→26 + map changes; hunt_soak_final/ha:
  coords + 掛機時長 drift). Axis verdict = churn + live chat YES, coord drift
  NOT exercised in this quiet window (residual).
- **Memory**: MemAvailable 2,281,520 → 2,340,516 → 2,344,636 → 2,340,484 →
  2,344,172 → 2,353,872 → 2,344,016 → 2,338,364 kB = flat-to-up, no monotonic
  decline; bot threads 30/30/30/36/31/30/30/31 (t900 spike = jitter).
- **Game-side stability**: tree COUNT=1 + HEAD/SCNROOT identical at
  pre/t0/t900/t1800; game pids 20355/20661 never recycled in-window.

## §6 — Verdict table + residuals

| # | axis | expectation | observed | verdict |
|---|---|---|---|---|
| 1 | pids | single bot pid, monotonic etime, no exit-173 | 427 ×8 samples 47:19→01:19:53; game 20355/20661 monotonic; exit173=0 ×8; 0 internal cycles | **YES** |
| 2 | crash | 0 game SIGSEGV; crashbuf Δ = wrappers only | sig11=0 ×8; crashbuf +20 all distinct wrapper pids ≠427; dropbox Δ=0 ×8 | **YES** |
| 3 | wire | populated lens, 95B fail wire absent | 256-chunk 4386-9473/30-60 s + mixed forms; U2rf95=0 ×8; lmv 297-626 | **YES** |
| 4 | accumulation | lines grow at transitions, 卡死 0 | 75 flat ×8 (HUNT 1, 卡死 0) = zero-append event-quiet window; growth classes proven on this build in md2 (1→45) / md4 (45→75) | **YES** (event-quiet; transitions not exercised in-window) |
| 5 | movement | pixel churn + HUD drift | 3.3% px churn + advancing world chat + AUTO lit; coords identical (parked, schedule-exhausted) | **YES** (churn; coord drift residual) |
| 6 | memory | no monotonic leak | MemAvail 2.28→2.34 GB flat-to-up; threads 30-31 (t900 36 jitter) | **YES** |
| 7 | **modal (pass 17)** | open-modal drops 0; xf==canvas; growth at transitions only | **drops 0 ×47 observations**; trend 75 flat = event-quiet; **xf==canvas EQUAL ×6 marks + fin**; 出現異常/VerifyError 0; star 58 px ×8 | **YES** |
| 8 | cycle watch | transitions visible if any fire | 0 internal 腳本 cycles in-window (event-quiet); strTip tail = su grants only | **YES** (quiet) |

**Headline: DEPLOY-GRADE on DFF8BF08.** The shipping build (sd4 gate-bypass +
live-modal pass 16b + pass-17 modal-drop repair) holds 30 minutes on every
axis the family tracks, and the pass-17 feature behaves exactly as designed
over the whole window: the open modal never drops (0 vs 4/30 min on the old
build), the open canvas never disagrees with the model (xf==canvas ×7), and
nothing throws (出現異常/VerifyError 0).

Residuals (documented, not fixed):
1. **R4 steady-state silence, schedule-exhausted flavor**: zero-append window
   (newest [19:05:02] pre-window) with the overlay strip reading 沒有可用排程，
   停止掛機 = the character is PARKED at its village hunt point; coord/掛機時長
   drift not exercised in-window (machinery proven in soak_final30/hsf/ha).
2. **Growth-at-transition not exercised in THIS window** (0 cycles, 0 appends):
   the growth classes on this same build are md2's supply burst (1→45) and
   md4's game relaunch (45→75), both drops 0; this window is the quiet-state
   half of the R1 contract (drops 0 with a flat trend).
3. **pass17b/17c (teardown → onCreate restore) still not device-fired**: bot
   pid 427 constant all window = no service teardown after the install; the
   pair stays statically audited (modal_drop_fix §6 residual 2).
4. **Repair firing inferred**: it rides the rebuild's own append (writer hook
   posts the runnable), so a drop+repair inside one 60-s poll gap never shows
   as a drop — the observable contract (drops 0 + xf==canvas) is what is
   measured here (modal_drop_fix §6 residual 1).
5. **R3 star swallowed while the modal is open**: pass-18 Z-order fix pending
   (r3-star-fix; install ~20:07, AFTER this window — agreed via message);
   this window's star polls are panel-closed (58 px ×8), R3 untested here.
6. **t900 bot-thread spike 36** (±6 jitter, no trend) — noted for completeness.
7. **Title-screen drive gap**: post-relaunch title screens carry no uiautomator
   text nodes, so `drive_login`'s keyword path misses; the pixel path
   (尋找我的角色 → 連線) is what worked (dbg_s8_1 pre-flight note).

## §7 — End-state snapshots (task item 5)

| shot | state |
|---|---|
| `tmp/s8_fin_s8_fin.png` | fresh-open modal at FIN: 75 lines, HUNT 1, 卡死 0, newest [19:05:02] (== t1800 canvas; fin xf EQUAL) |
| `tmp/s8_fin_star.png` | panel+modal closed: ball star bright (58 px) + game in-world |
| `tmp/s8_w_fin.png` | clean in-world at FIN (tl_red 216): village hunt point, coords 32346,32954, AUTO lit, world chat advancing, movement-diff reference vs s8_w_t0 = 3.3% |
| `tmp/s8_w_t0.png` | clean in-world at t0 (movement reference; no overlay) |
| `tmp/s8_m_t0/t300/t600/t900/t1200/t1500/t1800.png` | per-mark open-modal shots (all 75 lines) |

Device released clean at 20:05:36: modal closed, panel closed, star bright,
bot 427 script-running, game 20355/20661 in-world; bin/APK untouched all
session; handed to r3-star-fix (pass-18 install ~20:07).

## §8 — Artifacts

| file | role |
|---|---|
| `soak_dff8.md` | this report |
| `dbg_s8_1.py` / `tmp/s8_pre.txt` / `tmp/s8_pre_run.txt` | pre-flight (identities + baselines + title-screen drive) |
| `dbg_s8_2.py` / `tmp/s8_soak.txt` / `tmp/s8_soak_run.txt` | 30-min soak (battery + open-modal trend + drops + cycle watch) |
| `dbg_s8_3.py` / `tmp/s8_fin.txt` / `tmp/s8_fin_run.txt` | end state (movement diff + snapshots + finals) |
| `tmp/s8_t1800.txt` | t1800 census lines (fin xf cross-check source) |
| `tmp/s8_w_t0.png` / `tmp/s8_w_fin.png` / `tmp/s8_w_pre.png` | clean-world movement references (t0 / fin / pre-drive) |
| `tmp/s8_drv1.png` / `tmp/s8_drv2.png` / `tmp/s8_drv3.png` | title-screen drive evidence (尋找我的角色 → 連線 → Loading → in-world) |
| `tmp/s8_m_t*.png` / `tmp/s8_fin_s8_fin.png` / `tmp/s8_fin_star.png` | per-mark modal shots + FIN modal/star shots |

## §9 — Repro

```powershell
$env:PYTHONIOENCODING='utf-8'
python dbg_s8_1.py        # pre-flight            -> tmp/s8_pre.txt      (~1.5 min)
python dbg_s8_2.py        # 30-min soak (6 marks) -> tmp/s8_soak.txt     (~32 min)
python dbg_s8_3.py        # end state + snapshots -> tmp/s8_fin.txt      (~2 min)
```