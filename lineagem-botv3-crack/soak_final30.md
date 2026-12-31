# soak_final30.md — the definitive 30-minute stability soak of the DEPLOYED build

- **Date:** 2026-12-16 16:45→17:34 CST · **Device:** emulator-5556 (LDPlayer9,
  1280×720@240, claimed in tmp/s30_claim.md at 16:45, handed over by modal-live
  with bot 4104 script-running + game 7944/8197) · **Parent:** lead
  (deploy = lineagem_botv3_261216_cracked_sd4.apk md5 D0DB6244AF0410F7E29A3B7A98A2272B
  = sd4 gate-bypass + live-modal pass 16b, installed 16:14 per modal_live.md §2;
  evidence so far: 5-min soaks clean, hunt accumulation = transition-granularity
  event-quiet, 卡死 0, movement ✓).
- **Task:** pre-flight identities → 30-min soak with a 5-min sample battery
  (pids / crash / wire / census / movement / memory) → live-modal + cycle watch
  over the whole window → verdict: deploy-grade? → end-state snapshots.
- **Scripts:** `dbg_s30_1.py` (pre-flight), `dbg_s30_2.py` (30-min soak),
  `dbg_s30_3.py` (end state). Outputs `tmp/s30_pre.txt` / `tmp/s30_soak.txt` /
  `tmp/s30_fin.txt` + run logs `tmp/s30_soak_run.txt` (official window) and
  `tmp/s30_soak_run1.txt` (aborted run-1 window, kept as pre-window evidence).
- **Siblings:** modal-live (its 5-min open-modal soak + cycle watch = the
  pre-window evidence folded in §3), hunt-accumulate (event-quiet semantics),
  hunt-soak-final (star/panel choreography rules).

---

## §0 — 10-line summary

1. **Pre-flight OK**: installed base.apk md5 `d0db6244af0410f7e29a3b7a98a2272b`
   (= the deployed sd4+pass-16b apk, versionName 261216, re-verified at FIN) ✓;
   device `/data/local/tmp/libplugin64.bin` md5 `bc0f1cce69410502598255a916ab0623`
   + `-----i-------` (chattr +i) ✓; star 56-58 px with panel closed at every
   check; in-world; tree COUNT=1 + HEAD/SCNROOT identical at pre/t0/t900/t1800.
2. **30-min window (17:00:14→17:29:35, 7 marks t0..t1800 + FIN)**: bot pid
   **4104 single across all 8 samples** (etime 43:14→01:18:04 monotonic; game
   7944/8197 monotonic; **exit-173 = 0** everywhere) — no process restart; the
   three 腳本結束/腳本開始 cycles inside the logcat window are INTERNAL script
   restarts on the same pid.
3. **Crash axis clean**: crash-buffer FATAL Δ over the window = +9, every one a
   uiautomator-wrapper process (pids 16404…26253 ≠ bot 4104); **SIGSEGV = 0**
   and fatal-signal = 0 in all 8 logcat tallies; **dropbox crash tags Δ = 0**
   (269 constant: 5 app_crash + 131 native_crash + 133 tombstone, all
   pre-window).
4. **Wire populated at every mark**: 30-s strace @lmv3eng pump recv-size
   histogram = 256B-chunk class dominant (5111-10459/30 s) + mixed forms
   (51/7/31/71/135/159/223/243) + big base64 recvs (159/256B chunks);
   **U2rf95 = 0 in all 8 windows** (the constant fail wire stays absent);
   lmv_connects 311-526/30 s (pump alive ~10-17/s); sparse 22-66×95B control
   frames per 30 s = the same shape as serializer-drop's soak_end (≠ fail wire).
5. **Run-log accumulation over the window**: fresh-open census **99 → 259 lines
   (+160), HUNT 2 → 7**, 卡死 0 at every mark — growth lands exactly on the
   schedule/supply transitions (17:03:27 切換掛機點, 17:07:39 傳送回家的卷軸,
   17:08:42 開始補給（切換地圖）+ 切換掛機點, 17:16:49 半自動 使用道具); the
   flat marks (t0-t447 = 99, t1341-t1800 = 259) are ha R5's by-design
   steady-state silence, not a stall.
6. **Live-modal pass-16b over 30 min**: the 60-s no-reopen trend shows GROWTH
   on the OPEN modal inside the window — 447 s:129 → 508 s:151 → 570 s:159 →
   600 s:180 (+51 lines while open, zero taps) = the supply burst refreshing
   live; flat segments track the silent model; **fresh-open == canvas at every
   census** (xf: last-live 259 == t1800-census 259); the open modal was DROPPED
   4× by the bot's own cycle/supply UI rebuilds (t+121/270/784/870 s; shots
   s30_m_drop*) — 2 reopens succeeded (129/242 lines), 2 choreography misses
   recovered by the next mark's census; drop+reopen = the known view-lifecycle
   residual, not a hook failure.
7. **Cycle watch**: 3 腳本結束→腳本開始 pairs in the logcat window (16:35:35/48,
   16:43:10/11 pre-window; **17:03:17/18 in-window**) — bot pid 4104 unchanged
   across all of them; the 17:03 cycle's 切換掛機點 崩塌的雪壁 line (+30 lines,
   LOOP 11→14, OTHER 36→62) is exactly what the t300 census caught.
8. **Movement**: pixel diff pre(16:45)-vs-fin(17:33) = **593769/921600 changed
   px (64%)**; HUD/loot drift: coords 32378,32956 說話之島村莊 @16:47 → town
   scene @17:33, character **level 22→26**, gold 10,011,090→7,504,780 + loot
   (food ×24, 獎勵 dialog); the modal's own 尋路/補給/切換掛機點 lines = physical
   map moves; 掛機時長 tick not legible in this session's shots (established in
   hsf/ha; semi-auto + AUTO toasts present throughout).
9. **Memory/leak watch**: MemAvailable 2.07→2.00→2.02 GB — dip at t300/t900
   (transition load) then RECOVERY; no monotonic decline over 33 min; bot thread
   count 28-31 flat (±3, no trend).
10. **Verdict: DEPLOY-GRADE** — 30-min stability holds on all six axes (pids /
    crash / wire / accumulation-at-transitions / movement / memory) + the
    live-modal hook behaves (grow-on-append, fresh==canvas); residuals = the
    documented view-lifecycle family (cycle/supply rebuilds + panel-close drop
    the open modal; star swallowed while modal open) + steady-state silence by
    design — none is a new failure of the deployed build. End state released
    clean (modal closed, panel closed, star bright, bot running, game in-world).

## §1 — Pre-flight (dbg_s30_1.py @16:45:46)

| check | expect | observed | ok |
|---|---|---|---|
| installed base.apk md5 (pm path md5sum) | D0DB6244AF0410F7E29A3B7A98A2272B | `d0db6244af0410f7e29a3b7a98a2272b`, versionName=261216 (re-verified at FIN 17:31) | ✓ |
| device libplugin64.bin md5 + chattr | bc0f1cce… + `-----i-------` | `bc0f1cce69410502598255a916ab0623`, `-----i-------` (untouched all session) | ✓ |
| bot pid / etime | single pid, monotonic | 4104 @31:20 (pre) → 43:14 (t0) → 01:18:04 (fin), monotonic | ✓ |
| game pids | stable | 7944/8197 etimes monotonic (24:04/23:53 → 01:10:48/01:10:37) | ✓ |
| star (panel closed) | running | 56 px @16:45; 57 px @17:00; 56-58 px at every mark + fin | ✓ |
| world | in-world | tl_red 289 @16:45; in-world HUD probe @16:47 (coords 32378,32956 說話之島村莊/安全區域) | ✓ |
| tree probe | COUNT=1 | GAME=7944 BASE=0x0c22c000 HEAD=0000763862d65200 COUNT=1 SCNROOT=000076388bd7bb80 @pre/t0/t900/t1800 — identical | ✓ |
| logcat baseline | ? | sig11=0 fatalSig=0 exit173=0; crashbuf FATAL=27 (uiautomator wrappers, pre-window) | — |
| dropbox baseline | ? | crash tags = 269 (data_app_crash 5 + native_crash 131 + tombstone 133) | — |
| MemAvail / bot threads | ? | 2,115,372 kB / 30 | — |

**Run-1 abort + choreography fix**: the first soak launch (16:46) left the
settings panel open after each reopen (open_modal_robust's end state), and the
panel overlay DIMs the ball star → run-1's t300 star poll read 24× dark (the
family-kit false-negative). Run-1 was killed at t+~10 min; `fresh_census`
patched to close the panel FIRST (保存設定 — drops the open modal, which the
reopen re-snapshots). Run-1's log (tmp/s30_soak_run1.txt) survives as
pre-window evidence: its t0 census = 99 lines HUNT=2 (the 16:36:20 + 16:43:20
切換掛機點 lines), its own live drop at t+121 s with a successful reopen at the
same line count (99 == 99), and its t0 wire histogram (256:7586, U2rf95=0).
Also noted: `s30_w_t0.png` / `s30_fin_world.png` classify world=False because
each was captured WITH an overlay open (panel residue / modal+panel) — the
classify_world heuristic reads the top-left portrait crop, which a full-screen
overlay darkens; the clean in-world references are tmp/s30_probe.png (16:47)
and tmp/s30_fin_star.png (17:33).

## §2 — The 30-min sample battery (marks t0..t1800 + FIN)

Window = 17:00:14→17:29:35 (t0 battery → t1800 battery); FIN @17:31:59-17:33:41.

| mark | clock | (a) bot pid / etime | (a) game pids / etimes | (b) crashbuf FATAL | (b) sig11 / fatalSig / exit173 | (b) dropbox | (f) MemAvail kB / bot threads | star (panel closed) |
|---|---|---|---|---|---|---|---|---|
| t0 | 17:00 | 4104 / 43:14 | 7944,8197 / 35:58,35:47 | 28 | 0 / 0 / 0 | 269 (base) | 2,069,400 / 29 | 57 px |
| t300 | 17:03:36 | 4104 / 49:11 | 41:55,41:44 | 30 | 0 / 0 / 0 | 269 | 2,000,120 / 29 | 58 px |
| t600 | 17:08:15 | 4104 / 53:50 | 46:34,46:23 | 32 | 0 / 0 / 0 | 269 | 2,010,460 / 30 | 56 px |
| t900 | 17:14:05 | 4104 / 59:39 | 52:23,52:12 | 36 | 0 / 0 / 0 | 269 | 1,999,932 / 28 | 57 px |
| t1200 | 17:18:16 | 4104 / 01:03:51 | 56:35,56:24 | 36 | 0 / 0 / 0 | 269 | 2,009,124 / 31 | 56 px |
| t1500 | 17:23:16 | 4104 / 01:08:51 | 01:01:35,01:01:24 | 36 | 0 / 0 / 0 | 269 | 2,015,332 / 28 | 56 px |
| t1800 | 17:28:16 | 4104 / 01:13:51 | 01:06:35,01:06:24 | 36 | 0 / 0 / 0 | 269 | 2,018,580 / 28 | 56 px |
| fin | 17:33 | 4104 / 01:18:04 | 01:10:48,01:10:37 | 36 | 0 / 0 / 0 | 269 | 2,021,960 / 29 | 56 px |

- **(a) single-pid proof**: bot 4104 at all 8 samples with monotonic etime;
  the three 腳本結束→腳本開始 cycles (16:35/16:43/17:03) never changed the pid
  = internal script restarts; exit-173 = 0 in every tally.
- **(b) crash axis**: crash-buffer FATAL 27 (pre) → 28 → 30 → 32 → 36 → 36 →
  36 → 36 → 36 (fin): the +9 in-window are all uiautomator-wrapper processes
  (`FATAL EXCEPTION: main`, pids 16404/22161/22331/23521/23698/24945/25128/
  25303/26253 ≠ 4104 — the "UiAutomationService already registered" family
  each ui_dump session spawns); dropbox crash tags constant 269 (Δ0);
  sig11/fatalSig 0 everywhere = **no game SIGSEGV in 33 min**.
- **(f) leak watch**: MemAvailable dips to ~2.00 GB at t300/t900 (the
  17:03-17:12 transition burst loads the guest) then recovers to 2.02 GB —
  dip-recover, not a monotonic leak; bot threads 28-31 (±3 jitter, no trend).
- **(d) census per mark** (fresh-open, H/S/I/L/O = HUNT/SYS/INIT/LOOP/OTHER):

| mark | lines | H | S | I | L | O | 卡死 | newest line |
|---|---|---|---|---|---|---|---|---|
| t0 | 99 | 2 | 46 | 4 | 11 | 36 | 0 | [16:45:17] [半自動] 開始 |
| t300 | 129 | 3 | 46 | 4 | 14 | 62 | 0 | [17:03:27] 切換掛機點 崩塌的雪壁 |
| t600 | 206 | 6 | 46 | 4 | 17 | 133 | 0 | [17:09:15] [補給] 切換至 領取道具 |
| t900 | 258 | 6 | 46 | 4 | 18 | 184 | 0 | [17:12:53] [半自動] 開始 |
| t1200 | 259 | 7 | 46 | 4 | 18 | 184 | 0 | [17:16:49] 半自動 使用道具 傳送回家的卷軸(刻印) |
| t1500 | 259 | 7 | 46 | 4 | 18 | 184 | 0 | same (event-quiet) |
| t1800 | 259 | 7 | 46 | 4 | 18 | 184 | 0 | same (event-quiet) |
| fin | 259 | 7 | 46 | 4 | 18 | 184 | 0 | same (= t1800: fresh==canvas) |

  HUNT-line deltas: +1 @t300 ([17:03:27] 切換掛機點), +3 @t600 ([17:07:39]
  使用道具 傳送回家的卷軸(刻印), [17:08:42] 切換掛機點, [17:08:42] 開始補給
  （切換地圖）), +1 @t1200 ([17:16:49] 半自動 使用道具 傳送回家的卷軸) = the
  transition bursts; SYS stays 46 (the frozen 14:53-14:57 update-check block)
  and 卡死 = 0 at every point.

## §3 — Live-modal trend + cycle watch (pass-16b over 30 min)

**Open-modal trend (60-s no-reopen dumps; `live` = read of the OPEN view,
`census` = fresh-open mark census, `reopen` = post-drop reopen)**:

```
0:99(census) -> 60:99(live) -> 270:129(reopen) -> 300:129(census) -> 447:129(live)
-> 508:151(live) -> 570:159(live) -> 600:180(live) -> 600:206(census)
-> 724:206(live) -> 784:242(reopen) -> 900:258(census) -> 1095:258(live)
-> 1157:259(live) -> 1200:259(live+census) -> 1341:259 -> 1404:259
-> 1466:259 -> 1500:259(live+census) -> 1639:259 -> 1702:259 -> 1765:259
-> 1800:259(live+census)
```

- **Live growth on the OPEN modal (the pass-16b payoff, in-window)**:
  447 s:129 → 508 s:151 (+22) → 570 s:159 (+8) → 600 s:180 (+21) = **+51 lines
  with zero taps and no reopen** during the 17:07-17:09 supply burst — the open
  canvas refreshed itself on every append (ml4 §3's 29→50 proof, now inside a
  30-min window). The 600 s live read (180) trails the 600 s census (206) by
  the lines appended between the live dump and the close+reopen — expected.
- **Flat segments**: 0-447 s at 99 and 1341-1800 s at 259 = event-quiet
  steady state (ha R5): nothing to refresh while the model is silent.
- **Drops (4)** at t+121/270/784/870 s (shots `s30_m_drop121/270/784/870`):
  the bot's own cycle/supply UI rebuilds drop the open modal (the known
  view-lifecycle residual — modal_live §5). Reopen outcomes: 270 s → 129 lines
  ✓ (caught the 17:03 cycle), 784 s → 242 lines ✓; 121 s and 870 s reopens
  missed the choreography (button-not-found / panel-vanished during the
  17:02-04 cycle churn) and the modal stayed closed until the next mark's
  fresh census (300 → 129, 900 → 258) re-opened it. Run-1 saw the same drop
  signature at its t+121 s with a successful reopen (99 == 99).
- **fresh == canvas**: xf check last-live 259 == t1800-census 259; fin census
  259 == t1800 259 — the open canvas never disagrees with the model.
- **Cycle watch**: 3 腳本結束→腳本開始 pairs collected (16:35:35.297→16:35:48.108,
  16:43:10.647→16:43:11.327, **17:03:17.481→17:03:18.017 in-window**), all on
  pid 4104 = internal script restarts; the in-window cycle's transition lines
  ([17:03:27] 切換掛機點 崩塌的雪壁 + 補給/尋路/半自動 burst = +30 lines,
  LOOP 11→14, OTHER 36→62) are exactly the t300 census delta. The 切換掛機點
  崩塌的雪壁 lines at 16:36:20/16:43:20/17:03:27/17:08:42 = the schedule's
  multi-map cycle re-picks — accumulation at transition granularity, live.

## §4 — Wire census (populated lens + 95B absent)

30-s su-strace on all bot tids at each mark (`hw_strace.sh`; recv-size histogram
of the 256B-buffer recvfrom = the @lmv3eng pump):

| window | lmv_connects/30 s | U2rf95 | 256B-chunk class | other recv sizes (count/30 s) |
|---|---|---|---|---|
| t0 | 526 | 0 | 8940 | 51:162, 243:70, 95:66, 31:66, 71:65, 159:33, 115:33 |
| t300 | 311 | 0 | 5524 | 51:96, 7:63, 31:47, 71:41, 159:31, 95:22, 223:3 |
| t600 | 335 | 0 | 5111 | 51:129, 95:62, 7:42, 223:22, 31:21, 159:21, 71:20 |
| t900 | 393 | 0 | 9935 | 51:127, 95:57, 135:47, 159:35, 71:29, 31:28, 7:26 |
| t1200 | 367 | 0 | 10459 | 51:118, 7:69, 243:37, 95:23, 31:23, 223:23, 159:23 |
| t1500 | 361 | 0 | 10410 | 51:115, 7:67, 243:41, 95:23, 31:23, 135:23, 71:22 |
| t1800 | 365 | 0 | 10451 | 51:116, 7:69, 243:37, 95:23, 71:23, 31:23, 135:23 |
| fin (60 s) | 732 | 0 | 20495 | 51:250, 7:137, 135:54, 223:51, 95:50, 159:47, 71:46 |

- **Populated signature at every mark**: the 256B-chunk class dominates
  (5111-10459/30 s; fin 60 s = 20495) with the mixed small/large forms
  (51/7/31/71/135/159/223/243) and the big base64 recvs visible in the
  big-recv samples (= 159/256B chunks of the 14621-class+ responses) — the
  serializer-drop/hsf populated wire, unbroken for 33 min.
- **95B fail wire absent**: U2rf95 = 0 in all 8 windows (the
  `U2rfjhiwr49` constant-fail payload never returns). The sparse 22-66×95B
  recvfrom per 30 s are small CONTROL frames, the same shape as
  serializer-drop's soak_end `{…, 95:81, …}` with U2rf95=0 — not the fail wire.
- lmv_connects varies 311-526/30 s (≈10-17/s) with load (transition bursts vs
  quiet hunt) — pump cadence variance, no failure signature (fin 732/60 s ≈
  12/s).

## §5 — Movement + memory

- **Pixel diffs**: soak t0-vs-fin (both overlay shots) = 56498/921600 (6.1%);
  clean pre(16:45)-vs-fin_star(17:33) = **593769/921600 changed px (>24) =
  64%** — walk/attack/scene churn in the hsf/ha range (37-81%).
- **HUD / loot / level drift**: coords 32378,32956 說話之島村莊/安全區域 @16:47
  (tmp/s30_probe.png) → town scene @17:33 (tmp/s30_fin_star.png); character
  **level 22 → 26** (combat XP in-window); gold 10,011,090 → 7,504,780 with
  loot in inventory (food ×24, scrolls, 獎勵 reward dialog); 掛機時長 tick not
  legible in this session's shots (the widget sits behind overlays here; the
  tick was established in hsf §6/ha §5 and the 自動戰鬥 + [半自動] toasts are
  present in every world shot).
- **Log-side movement**: the census's own transition lines prove physical
  moves — [17:07:39] 使用道具 傳送回家的卷軸(刻印), [17:08:42] 開始補給
  （切換地圖）+ 切換掛機點 崩塌的雪壁, [17:16:49] 半自動 使用道具 (map/supply
  chain), on top of the 16:36→17:08 切換掛機點 sequence.
- **Memory**: MemAvailable 2,115,372 (pre) → 2,069,400 (t0) → 2,000,120 (t300)
  → 2,010,460 → 1,999,932 (t900) → 2,009,124 → 2,015,332 → 2,018,580 →
  2,021,960 (fin) = dip at the transition bursts then recovery; net −93 MB
  over 48 min with no monotonic decline; bot threads 29→29→30→28→31→28→28→29
  (±3 jitter). No leak signature.
- **Game-side stability**: tree COUNT=1 + HEAD/SCNROOT identical at
  pre/t0/t900/t1800; game pids 7944/8197 never recycled in-window.

## §6 — Verdict table + residuals

| # | axis | expectation | observed | verdict |
|---|---|---|---|---|
| 1 | pids | single bot pid, monotonic etime, no exit-173 | 4104 ×8 samples 43:14→01:18:04; game 7944/8197 monotonic; exit173=0 ×9; cycles = internal restarts | **YES** |
| 2 | crash | 0 game SIGSEGV; crashbuf Δ = wrappers only | sig11=0 ×8; crashbuf +9 all pids≠bot; dropbox Δ=0 | **YES** |
| 3 | wire | populated lens, 95B fail wire absent | 256-chunk 5111-20495/30-60 s + mixed forms; U2rf95=0 ×8; lmv 311-732 | **YES** |
| 4 | accumulation | lines grow at transitions, 卡死 0 | 99→259 (+160), HUNT 2→7 at 4 transition bursts; 卡死 0 ×9; flat = event-quiet | **YES** (transition granularity) |
| 5 | movement | pixel + HUD/loot drift | 64% px diff; lvl 22→26; coords/zone/loot drift; 尋路/補給 lines | **YES** |
| 6 | memory | no monotonic leak | MemAvail dip-recover 2.00-2.07 GB; threads 28-31 flat | **YES** |
| 7 | live modal (16b) | grow-on-append while open; fresh==canvas | +51 lines open-window (447→600 s); fresh==canvas ×9 (259==259); 4 drops = view-lifecycle, 2 reopens ✓ | **YES** (with residuals) |
| 8 | cycle watch | transitions visible in log + strTip | 3 腳本結束/開始 pairs (pid stable); 切換掛機點 bursts at 16:36/16:43/17:03/17:08 | **YES** |

**Headline: DEPLOY-GRADE.** The deployed build (D0DB6244 = sd4 gate-bypass +
live-modal pass 16b) holds 30 minutes on every axis the family tracks, and the
live-modal hook behaves exactly as designed inside the window (grow-on-append,
snapshot-equal-on-reopen).

Residuals (documented, not fixed — all pre-existing view-lifecycle or by-design):
- **R1 open-modal drops**: 4×/30 min when the bot's cycle/supply UI rebuilds
  fire (t+121/270/784/870 s); 2 reopens succeeded, 2 choreography misses
  recovered by the next mark's census. modal_live §5's documented residual.
- **R2 panel-close drops the open modal** (保存設定 re-apply) — known.
- **R3 star swallowed while the modal is open** — known view lifecycle.
- **R4 steady-state silence by design** (ha R5): flat census segments with a
  healthy loop behind them.
- **R5 sparse 95B control frames** (22-66/30 s) alongside U2rf95=0 — noted for
  completeness; not the fail wire.
- **R6 lmv_connects cadence variance** (311-526/30 s) with load — no failure
  signature.

## §7 — End-state snapshots

| shot | state |
|---|---|
| `tmp/s30_fin_modal.png` | fresh-open modal at FIN: 259 lines, HUNT 7, 卡死 0, newest [17:16:49] (== t1800 canvas) |
| `tmp/s30_fin_star.png` | panel+modal closed: ball star bright (56 px) + game in-world town scene (lvl 26, loot/獎勵 dialog, su-grant toast, [半自動] toast) |
| `tmp/s30_fin_world.png` | captured WITH modal+panel residue (world=False artifact, §1 note) — the clean in-world reference is s30_fin_star.png |
| `tmp/s30_probe.png` | 16:47 in-world HUD reference (coords 32378,32956 說話之島村莊/安全區域) behind the open panel |

Device released clean: modal closed, panel closed, star bright, bot 4104
script-running, game 7944/8197 in-world; bin/APK untouched all session.

## §8 — Artifacts

| file | role |
|---|---|
| `soak_final30.md` | this report |
| `dbg_s30_1.py` / `tmp/s30_pre.txt` | pre-flight (identities + baselines) |
| `dbg_s30_2.py` / `tmp/s30_soak.txt` / `tmp/s30_soak_run.txt` | 30-min soak (battery + trend + cycle watch) |
| `tmp/s30_soak_run1.txt` | aborted run-1 window (pre-window evidence: t+121 drop + reopen, t0 census/wire) |
| `dbg_s30_3.py` / `tmp/s30_fin.txt` / `tmp/s30_fin_run.txt` | end state (movement diff + snapshots + finals) |
| `tmp/s30_m_t0/t300/t600/t900/t1200/t1500/t1800.png` + `tmp/s30_m_drop*.png` | per-mark modal shots + drop shots |
| `tmp/s30_fin_modal/star/world.png`, `tmp/s30_probe.png`, `tmp/s30_w_pre.png` | end-state + movement references |
| `tmp/hi_ui_s30_lv*.xml` | the 60-s live-dump uiautomator dumps (open-modal trend source) |
| `tmp/s30_claim.md` | device claim (released clean) |

## §9 — Repro

```powershell
$env:PYTHONIOENCODING='utf-8'
python dbg_s30_1.py        # pre-flight            -> tmp/s30_pre.txt      (~1 min)
python dbg_s30_2.py        # 30-min soak (7 marks) -> tmp/s30_soak.txt     (~33 min)
python dbg_s30_3.py        # end state + snapshots -> tmp/s30_fin.txt      (~2 min)
```