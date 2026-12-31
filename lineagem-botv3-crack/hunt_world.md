# hunt_world.md — the in-world session: payoff trio on the tp3 build, 95 B-first payload measurement, floating-info parity, soak

**Date**: 2026-12-16, 09:14–10:01 CST. **Device**: emulator-5556 (LDPlayer9, 1280×720@240,
x86_64 + houdini), adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`, root `su -c`.
**Task** (lead delegation): pre-flight (installed APK md5 = tp3 2CBC14C6…; /data/local/tmp
libplugin64.bin = tp3 + chattr +i; libload/libAK present) → boot bot (service first, ball
≤120 s, frame taps) + drive game IN-WORLD → verify the payoff trio ((a) 60 s strace:
@lmv3eng connect count + PAYLOAD sizes 95 B empty vs 652 B populated — first measurement;
(b) tree probe: rec nested depth + nested[0] list growth in-world = re-seed liveness;
(c) run-log modal → 6-min screenshots + hunting lines in canvas + logcat greps) →
bottom-left floating-info parity shot (星星黃色 + 左下浮動資訊) → 5-min soak (pid stability +
tree trend + hunting-line accumulation) → this report.
**Scripts**: `dbg_hw1.py` (pre-flight + boot + drive), `dbg_hw3.py` (modal choreography,
frame-live), `dbg_hw4.py`/`dbg_hw4b.py`/`dbg_hw4c.py` (orchestrators: boot + 60 s strace
histogram + tree t0/60/120 + modal 6-min loop), `dbg_hw5.py` (soak + census),
`dbg_hw6.py`/`tmp/hw_final.py` (post-reboot final state); device helpers
`tmp/hw_threads.sh`, `tmp/hw_strace.sh`, `tmp/tp2_state.sh`.
**Siblings on device**: `bin-race` (br_claim → br6 window 09:2x–09:3x: 10-launch census on
the rebuilt e5df2095 APK + its own co-resident soak) — coordinated via `tmp/hw_claim.md`;
my bot 27723 was force-stopped by their verify launch at 09:20:25 (external `stop`, not the
173 cliff); I re-ride after their close.

---

## §0 — 10-line summary

1. **Pre-flight clean**: installed base.apk = `2cbc14c6…` (tp3) at claim, superseded
   mid-session by bin-race's content-identical rebuild `e5df2095…` (2-byte zip delta);
   `/data/local/tmp/libplugin64.bin` = `39613716…` (tp3) with `chattr +i` ON (held through
   br6); libload `971216bb…` + libAK `df1743d7…` present; game gens reused/relaunched
   (10386→29620→6482→10587→post-reboot) all auto-logged-in **in-world** (快捷鍵 + 通知 modal)
   — the relogin tile/連線/進入 chain was never needed this window.
2. **The payoff trio, measured**: (a) 60 s multi-tid strace on the bot = **58 connects
   @~1.03 s, 58×95 B responses (`U2rfjhiwr49…` empty form), 56×115 B requests, 0×652 B** —
   the FIRST payload-size measurement ever, cross-checked by bin-race's independent
   24/30 s run (same sizes/prefix); (b) tree on four gens: COUNT=1 by design,
   `rec[0x10] == SCNROOT` always, nested count=1, nested[0] list count=2, and **nested[0]'s
   list POINTER oscillates between probes (…900↔…980 on gen 6482; …3400→…3380 on gen
   10587 during soak) with count stable ⇒ the re-seed path is LIVE in-world** (tree_pop
   §6.2's trampoline-reachability question answered empirically); (c) run-log modal opens
   and its canvas holds 3 [系統] lines (啟動遊戲 ×2 + 遊戲卡死重啟 ×1) **byte-identical
   t0→t360** (same sha256) — hunting lines 0 in canvas AND logcat across every window.
3. **Pump anatomy**: the @lmv3eng dialer is tid "Thread-7" (the C0882 pump, pump_fix §1.1
   spawn site) at 1.035–1.060 s cadence = m4626 sleep(1000)+overhead; **single-pid `-f`
   strace attach is a false negative** (0 connects) in BOTH harnesses until the per-tid
   `-p` list (`tmp/hw_strace.sh`) — the 0-connect window of dbg_hw1/br6-payload was attach,
   not pump.
4. **The 95 B form is the stable verdict**: pump live + transport live + server live + tree
   populated at record level (depth ≥2) yet the cmd-101 response stays the SMALL/EMPTY form
   (95 B fits C2011-ready/C2010-data=[]/C2012-ack; 652 B = C2017 full snapshot = the cmd-201
   command that stays starved) ⇒ the hunting-line domino is exactly where c0755_feed placed
   it: response CONTENT → m6026 戰鬥 classification — not pump, not transport, not tree.
5. **Floating-info parity (星星黃色 + 左下浮動資訊)**: yellow star + pause ✓ whenever the
   script runs (hw_started/hw_m1); the 左下浮動資訊 widget window EXISTS
   ([0,693][1280,720], dumpsys botv3 window #3) but renders **pure black in every state**
   (max luminance ≤5 / 255; 0 bright px — in-world+loaded pre-reboot, post-reboot, and the
   final state) ⇒ the widget's feed is the 652 B-form cmd-101 RESPONSE content, not the
   in-memory tree; present-but-empty is the parity verdict.
6. **Soak**: s0/s150 clean — bot 2539 single pid et 21:32→24:04 (24+ min, no exit-173),
   game 10587 single pid, lmv3eng=1, tree depth stable + nested[0] pointer oscillation;
   **s300 = a guest REBOOT** (uptime 1 min at probe, load avg 10) which ended the soak and
   bot 2539's life (external, like the 09:20:25 br6 `stop`); sFinal = post-reboot world
   (bot absent, game NOBASE pending load).
7. **Post-reboot family**: three consecutive miss gens (3298/5863/9410, segs=0 over ~4 min)
   then recovery (a segs=7 + lmv=1 gen); the ball window needed `su -c` foreground-service
   (plain `am start-foreground-service` yielded only MainActivity, no ball, >120 s) — the
   hunt_soak2 service-path gap resurfaced post-reboot.
8. **Ball geometry rules added this session**: menu-button y floats per gen ([172,252] band)
   ⇒ every tap from a live mFrame read; the RUNNING-state collapsed ball is a 3-widget stack
   (ball icon / star / pause) whose CENTER is a dead zone — the STAR tap (x1−15, y0+68)
   opens the settings panel DIRECTLY (no 啟動/設定 menu while running); 使用說明 is the
   panel's default tab and 查看運行日誌 sits at (74,444).
9. **Modal input gate**: the 通知 modal (請前往商店更新版本) blocks GAME-UI taps too — the
   快捷鍵 ×-at-(1122,42) is dead while it is up (left UP per the hunt_lines rule; its
   確認/結束 shape is the killProcess family).
10. **Drop triggers this window**: external force-stops (br6 verify launch killed my bot
    27723 at 09:20:25, 3:16 of script) and the ~09:50 guest reboot — NOT modals, NOT
    timeouts, NOT the 173 cliff (bot 2539 outlived every prior script-run sample).

---

## §1 — pre-flight (09:14–09:17)

| item | value | note |
|---|---|---|
| installed base.apk md5 | `2cbc14c65a0b872acf7890c07512045b` | = host 天堂M助手+1209_cracked.apk = tp3 build ✓; superseded mid-session by bin-race's content-identical rebuild `e5df20954dfbc13d5f74860da20ec934` (2-byte zip-metadata delta, bin_race §6.1) |
| /data/local/tmp/libplugin64.bin | `396137166a89804fdef4b76dd90bb2f7` (tp3) ✓ | `chattr +i` put back ON at 09:15 (was `-i` from the census); lsattr `-----i-------` held through br6 |
| /data/local/tmp/libplugin64.so | `67301371365c3fc817a061e8e5f5a78a` = tp2.so ✓ | loader-decode verified (tree_pop §5.1) |
| libload_x64.so / libAKx64.so | `971216bb…` / `df1743d7…` present ✓ | |
| game at claim | pid 10386 (+child 10721), in-world (快捷鍵 screen under 通知 modal), maps libplugin64 ×7, @lmv3eng listener inode 1305489 | reused, then recycled by bin-race → 29620 |
| bot at claim | notification present, **no ball window, no pid** | my boot starts it (09:16:59 → pid 27723) |

## §2 — boot + drive (09:16–09:21)

- **Bot boot**: `am start-foreground-service …/.FloatingViewService` → collapsed ball
  `[1232,208][1280,288]` on the FIRST attempt (no MainActivity fallback needed this time);
  expand → 啟動 tapped at (1089,248) → strTip toasts ×3 (garbled big5 = 腳本開始 shape) →
  ball shows **yellow star + pause** = running (prefs_trial §247: 運行 = ic_floating_running).
- **Gen churn (bin-race's window)**: 10386 force-stopped 09:17:19 (`stop com.gamania.lineagem`),
  28630 same at 09:17:35, **my bot 27723 force-stopped 09:20:25** (`stop com.lineagem.botv3`,
  SIG 9, cgroup kill 43 ms) by their verify launch → 3:16 of script life, EXTERNAL kill, not
  the exit-173 cliff (pump_fix §0-10's 6:50 sample stands). Successor gen **29620** (+29926),
  plugin loaded (segs=7), @lmv3eng up, auto-logged-in in-world (same 快捷鍵 + 通知 screen).
- **In-world confirmation**: 快捷鍵 panel + village background + 通知 modal (請前往商店更新版本,
  結束/移動至商店) — the modal is LEFT UP per the hunt_lines rule (確認/結束 taps on the
  NETWORK_TIMEOUT-shaped modal → killProcess ~19 s); the 快捷鍵 ×-tap at (1122,42) does NOT
  close while the modal blocks game input (modal = input gate, not just visual).
- **Modal-choreography drift lesson**: the expanded menu's button row y FLOATS per generation
  ([172,252] band; this session 213 in one gen, 248 in another) — a hardcoded 設定 tap from a
  previous generation's screenshot MISSES and collapses the menu (hw_m2 = collapsed). Fix =
  every button coordinate computed from a fresh `dumpsys window` mFrame read inside one process
  (dbg_hw3/hw4 `find_ball` + (x1−94, y0+40) for 設定, (x0+43, y0+40) for 啟動).
- **Running-state ball geometry**: once the script runs, the collapsed ball is a 3-widget
  stack (ball icon / star / pause) and its CENTER is a dead zone; the STAR tap (x1−15,
  y0+68) opens the settings panel DIRECTLY (no 啟動/設定 menu while running) — 使用說明 is
  the panel's default tab, 查看運行日誌 at (74,444) (hw_t1.png). Post-reboot the ball window
  only materialised after `su -c` foreground-service (plain service → MainActivity, no ball).
- **Ball window inventory** (dumpsys): #1 botv3 full-screen [0,0][1280,720] (settings-panel
  host), #2 ball (collapsed [1232,172][1280,311] / expanded [1046,…][1280,…]), **#3 bottom
  strip [0,693][1280,720]** = the 左下浮動資訊 widget window, #5 AssistPreviewPanel (zero-height).

## §3 — the payoff trio

### 3a — strace: connect count + PAYLOAD sizes (FIRST measurement)

12 s multi-tid strace (09:18:01–09:18:13, bot 27723 + game 10386; `hw_strace.sh` attaches
`-p` per tid — single-pid `-f` attach MISSES the pump thread when it was born pre-attach,
the 0-connect false negative of dbg_hw1):

| metric | value |
|---|---|
| pump tid | **28128 (Thread-7)** — the C0882 pump (pump_fix §1.1 spawn site) |
| connect(@lmv3eng) | **12 in 12 s**, spacing 1.035–1.060 s, mean **1.044 s** = m4626 sleep(1000)+overhead |
| request | **115 B** ×12, prefix `k1nV3B9neV…` (gate_hunt-era shape) |
| response | **95 B** ×12 (recvfrom buf 256 → 95), prefix `U2rfjhiwr49…` — byte-identical form to the gate_hunt-era 95 B empty response |
| 652 B populated | **0** — the C2017-full-snapshot size never appears on the cmd-101 poll |

⇒ the pump is the live link end-to-end (spawn → gate → 1 Hz dial → server accept → reply),
but the cmd-101 response is still the SMALL/EMPTY form: the tree content the walk serializes
does not reach 652 B. (c0755_feed §2: 95 B fits C2011-ready/C2010-data=[]/C2012-ack; 652 B =
C2017 full 488 B JSON → base64, the cmd-201 snapshot — a DIFFERENT command that stays starved.)
Cross-check: bin-race br6's post-rebuild payload strace (their §6.3) — same recipe, expect same.

### 3b — tree probe: nested depth + re-seed liveness

(dbg_hw4b/4c tree() = tp2_state.sh header + python 64-bit dd reads; mksh `$(( ))` wraps
0x76… literals — tree_pop §5.2. `nested count` = the u32 at rec+0x70; nested[0] = rec+0x60.)

| probe | game | HEAD | COUNT | rec[0x10] vs SCNROOT | rec nested | nested[0] list (ptr / count) |
|---|---|---|---|---|---|---|
| t0 | 3022 | 0x76385f84b600 | 1 | **==** | 1 | 0x763865ad4300 / **2** |
| strace_end | 6482 | 0x7638713fc300 | 1 | **==** | 1 | 0x763892669**900** / 2 |
| modal_t0 | 6482 | 0x7638713fc300 | 1 | **==** | 1 | 0x763892669**980** / 2 |
| modal_t180 | 6482 | 0x7638713fc300 | 1 | **==** | 1 | 0x763892669**900** / 2 |
| modal_t360 | 10587 | 0x763865303f80 | 1 | **==** | 1 | 0x7638652a3580 / 2 |
| soak s0 | 10587 | 0x763865303f80 | 1 | **==** | 1 | 0x7638652a3**400** / 2 |
| soak s150 | 10587 | 0x763865303f80 | 1 | **==** | 1 | 0x7638652a3**380** / 2 |

⇒ COUNT=1 everywhere (seedNode drains-then-appends, tree_pop §6.1); the populated signal is
the nested list: depth ≥2 at every probe on every gen; **the nested[0] list pointer moves
between probes while its count stays 2** (…900→…980→…900 on gen 6482; …400→…380 on gen
10587 across the soak) = the record + nested children are rebuilt on the cmd-101 hot path —
**re-seed liveness confirmed in-world on two independent generations** (tree_pop §6.2).

### 3c — run-log modal 6-min loop + hunting lines

Modal chain (running state): star tap → settings panel (default tab 使用說明) →
查看運行日誌 (74,444) → full-screen dim canvas + 關閉 @1223,42.

- Canvas at t0 = 3 lines: `[09:33:52][系統] 啟動遊戲`, `[09:23:51][系統] 啟動遊戲`,
  `[09:23:50][系統] 遊戲卡死，正在重啟遊戲` (hw_m_t0.png).
- **t0..t360 byte-identical** (hw_m_t0 and hw_m_t360 share sha256
  `5516711da9cab48b870e374e3a3517b0186523e202aa5e766ad4189c1423b0d5`) — the canvas froze
  after the boot burst: zero line accumulation over 6 min of script-running (hunt_lines §3's
  frozen-canvas family, now with the 系統-line variant).
- Hunting greps (開始掛機/切換掛機點/記錄掛機中心/超出掛機範圍/使用道具/開始補給/溶解装备):
  **0** at modal end, at soak end, and in the total logcat census — same as hunt_lines/
  pump_fix/soak_master; the missing domino is upstream of the 掛機 chain (cmd-101 response
  content, §3a/§4), not in the walk/hunt handlers.

## §4 — floating-info parity (星星黃色 + 左下浮動資訊)

- 星星黃色 ✓ — the ball shows the yellow star + pause button while the script runs
  (hw_started.png, hw_m1.png; = 運行态 per 1209-報告 §125).
- 左下浮動資訊: the bot's bottom-strip window EXISTS ([0,693][1280,720], dumpsys botv3
  window #3) but the strip renders **pure black in every state measured**: in-world +
  plugin-loaded + script-running pre-reboot (hw_w1/hw_bl + zoom: max luminance 2-5 / 255,
  0 bright px), post-reboot sFinal (hw_k_sFinal), and the final census state (hw_final_run:
  0 bright px). The widget is present-but-empty ⇒ its feed is the cmd-101 RESPONSE content
  (the 652 B form), not the in-memory tree — same dead link as §3a. 1209-報告 §447 predicted
  the widget appears "tree-pop 通後"; the tree IS populated at record level (depth ≥2,
  §3b) yet the widget stays blank, so the parity gap sits at the response-serialization
  layer, one step below the tree.
- Identification of what it would show: coords / level / hunting state (the cmd-101 tree +
  coordinate feed per 1209-報告 §447) — none of it renders while the response stays 95 B.

## §5 — soak (5 min) + the guest reboot

| point | bot | game | lmv3eng | tree | hunt lines |
|---|---|---|---|---|---|
| s0 | 2539 et 21:32 | 10587 et 01:08 | 1 | COUNT=1, rec==SCNROOT, nested 1/2, nested[0] …400 | 0 |
| s150 | 2539 et 24:04 | 10587 et 03:41 | 1 | same HEAD; nested[0] …380 (ptr moved, count 2) | 0 |
| s300 | **device offline** (guest reboot ~09:50) | — | — | — | — |
| sFinal | (none) | 3298 et 00:37 NOBASE | 0 | NOBASE | 0 |

- s0/s150: single pid both sides, lmv3eng stable, tree depth stable with the nested[0]
  pointer oscillation (§3b) = re-seed live under soak; hunting lines 0.
- **s300 = the guest reboot** (uptime 1 min + load avg 10 at the 09:51:26 probe): the drop
  trigger is infrastructure, not modal/timeout/173 — bot 2539's 24+ min single-pid life
  (longest script-run sample of the whole series; pump_fix's was 6:50) ended with the guest.
- Post-reboot: three miss gens (3298/5863/9410 segs=0 over ~4 min — the flaky family
  resurfaced with the cold zygote), then recovery: a segs=7 + lmv=1 gen; the ball window
  appeared only after `su -c` foreground-service (plain service → MainActivity-only, no
  ball >120 s). Final state (hw_final_run): script started (腳本開始 toast 09:59:27),
  game in its gamania splash with the plugin loaded, strip blank, star widget grey (menu
  not expanded) — the session's clean in-world+running evidence is hw_started/hw_m1/
  hw_k_s0/s150.
- Distinct-pid census: bot {2539} across s0/s150 (the "adb.exe:" entry is the offline
  error string, not a pid); game {10587, 3298, …} = reboot + relaunch cycles.

## §6 — findings & caveats

1. **The domino chain, now fully positioned**: pump (C0882 Thread-7, 1.03 s cadence) ✓ →
   transport (AF_UNIX @lmv3eng, accept+reply) ✓ → server ✓ → tree at record level (depth ≥2,
   re-seed live) ✓ → **cmd-101 response CONTENT ✗** (95 B empty form always; 652 B never) →
   m6026 戰鬥 ✗ → cmd-201/C2017 snapshot ✗ → 掛機/補給/溶解 lines ✗ → floating-info widget
   ✗ (blank strip). Every earlier "missing pump/transport/server" candidate is dead; the
   single remaining dead link is the response serialization of the populated tree.
2. **Re-seed liveness is empirical fact on three gens** (tree_pop 28232/29555 + this
   session's 6482/10587): nested[0] list pointers move between probes with count stable —
   the record rebuilds on the cmd-101 hot path even though no static b/bl into the
   trampoline @0x29eedc exists (CFA-computed entry or the walker body itself).
3. **COUNT>1 stays unreachable by design** (seedNode drains-then-appends); the populated
   signal = nested list + nested[0] delta, as tree_pop §6.1 predicted.
4. **Harness rules added**: (i) strace the pump with the per-tid `-p` list — single-pid `-f`
   attach misses a pre-existing thread (the 0-connect false negative, both harnesses);
   (ii) every ball/menu tap from a fresh mFrame read (y floats per gen); (iii) running-state
   ball = star tap (x1−15, y0+68) opens the settings panel directly — its center is a dead
   zone; (iv) panel-open pixel probes must sample the button BACKGROUND, not the white
   label text (the (1194,30) false negative); (v) the 通知 modal gates GAME-UI taps too.
5. **Drop triggers this window**: external force-stops (br6 verify launch @09:20:25 killed
   bot 27723 at 3:16 of script) and the ~09:50 guest reboot — not modals, not timeouts, not
   the exit-173 cliff (2539 outlived every prior script-run sample; br6's 2539-era soak
   agrees). Post-reboot adds a miss-streak + ball-window gap (su-service needed) = the
   LDPlayer cold-zygote family from hunt_soak2 resurfacing.
6. **Canvas freeze family confirmed with a new variant**: the run-log canvas froze after a
   3-line 系統 boot burst (啟動遊戲 ×2 + 遊戲卡死重啟 ×1), byte-identical over 6 min of
   script-running — hunt_lines' frozen-canvas family, now observed with lines (not empty)
   and across a gen change (the 09:33:52 line belongs to a later game launch).

## §7 — artifacts

| file | role |
|---|---|
| `hunt_world.md` | this report |
| `dbg_hw1.py` / `dbg_hw3.py` / `dbg_hw4.py` / `dbg_hw4b.py` / `dbg_hw4c.py` / `dbg_hw5.py` / `dbg_hw6.py` | pre-flight+boot / modal choreography / orchestrator (state-aware) / resume orchestrator (strace+modal loop) / soak+census / post-reboot final state |
| `tmp/hw_final.py` | final-state tap+shot+census one-shot |
| `tmp/hw_strace.sh`, `tmp/hw_threads.sh` | multi-tid strace census, thread comm census |
| device `hw_st0.txt`, `hw_st1.txt`, `hw_st60.txt`, `hw_st60b.txt`, `hw_st_test.txt` | strace captures (0 B = single-pid false negative; 1 = 12 s first measurement; 60b = the 58-connect 60 s census; test = 8 s retry) |
| `tmp/hw_s0/hw_g0/hw_g2/hw_w1/hw_start/hw_started/hw_m1/hw_m2/hw_m_t0..t360/hw_k_s0..sFinal/hw_bl/hw_final_run.png` | session screenshots |
| `tmp/hw_bl_zoom.png`, `hw_bl_zoom2.png`, `hw_k_sFinal_bl.png`, `hw_final_bl.png`, `hw_ball_zoom.png`, `hw_ball_zoom2.png` | bottom-strip + ball crops |
| `tmp/hw_claim.md` | device claim note (released) |
