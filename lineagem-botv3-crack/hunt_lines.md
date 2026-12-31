# hunt_lines.md — the endgame session: run-log modal, hunting lines, and the silent pump

**Date**: 2026-12-16, 06:02–06:36 CST. **Device**: emulator-5556 (LDPlayer9, 1280×720@240,
x86_64 + houdini), adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`, root `su -c`.
**Task** (lead delegation): pre-flight (bot+ball, game in-world) → tree growth t0/t60/t120
(EXPECT >1) → run-log modal 6-min screenshot loop + hunting-line greps → branch on unfreeze →
5-min soak with modal closed → this report. **Scripts**: `dbg_hl2_tree.py`, `dbg_hl3_modal.py`,
`dbg_hl6_drive.py`, `dbg_hl7_soak.py` (+ device helpers `tmp/hl_census.sh`, `tmp/hl_threads.sh`,
`tmp/hl_cpu.sh`, `tmp/hl_nodedump.sh`).
**Siblings on device**: none this window (device free from ~06:02).

---

## §0 — 10-line summary

1. **Pre-flight**: bot 12266 alive with ball window `[1232,172][1280,252]` + 運行中 notification;
   game 28421 in-world under the 提醒 modal. **New rule discovered**: tapping 確認 on the 提醒
   modal (NETWORK_TIMEOUT) makes the game `killProcess` ~19 s later — both 28421 (06:04:19) and
   its successor 12997 (06:07:38) died exactly that way. **Leave the modal up**: game 14179
   (launched 06:08:5x) then held in-world 22:30+ with the modal present the whole session.
2. **Bot generations (coreservice re-spawn loop)**: 12266 died 06:07:23 `exit_group(173)`;
   13642 腳本開始 06:09:59.855 → died 06:13:32 exit-173 (**3:33 of script**); 15613 腳本開始
   06:19:33.575 → died 06:23:02 exit-173 (**3:29**); 16201 born ~06:23:04, idle through the soak
   (03:35→08:37 single pid), 腳本開始 06:32:11.134 for the final strace. **Script-running
   generations die exit-173 ~3.5 min after 腳本開始**; idle generations live ≥6 min.
3. **Tree growth FAILED the >1 expectation**: window #1 (game 12997) t0/t60 COUNT=1
   (HEAD=0x763863685a00), t120 NOGAME; window #2 (game 14179) t0/t60/t120 **COUNT=1**
   (HEAD=0x76385d2c3f80); soak t0/t150/t300/final COUNT=1. The seed record persists and never
   grows — **no scene children ever join the cmd-101 tree**. Server-struct slot `[+0x654378]`
   = 0x76386ee3dfc0 (non-null, server registered); the HEAD node's 128 B dd-read came back empty.
4. **Run-log modal opens fine** (ball→設定→使用說明→查看運行日誌; 關閉 @1223,42) but the
   **canvas log area stays EMPTY**: clean 6-min loop #2 shots t0/t60/t120/t180 are
   **byte-identical** (sha256 e913df34…); t240/t300/t360 differ only because the modal died with
   the bot at 06:23:02. Loop #1 (script stopped) also empty. **Hunting lines never observed** —
   開始掛機/切換掛機點/記錄掛機中心/超出掛機範圍/使用道具/開始補給/溶解装备 = 0 in logcat in
   every window; 戰鬥/標題 state lines = 0 as well.
5. **The dialer runs but the pump is silent**: every strace window of a script-running generation
   (6/8/12/60 s) shows Timer-2 = 1 Hz `connect(fwmarkd)` + `connect(127.0.0.1:27042)
   ECONNREFUSED` and **0 `connect(@lmv3eng)`** — no 95 B empty-tree exchange, no bigger populated
   one; the request side never issues cmd 101/3/201 at all.
6. **Run-loop heartbeat without a consumer**: Timer-0 (13783/15759-class) = 20 Hz tick
   (`futex WAIT 50 ms → ETIMEDOUT → write(eventfd 24) → FUTEX_WAKE(0x7638927b3b20)`) and the
   **FUTEX_WAKE returns 0 — no waiter**: the queue consumer (the @lmv3eng polling thread that
   existed as bot 25574 thread 25829 @1.05 s in the gate_hunt era) is absent in this generation.
   CoreService (app_process+libengine, pid 14520) = 9-thread husk (0 connects/10 s); Thread-5
   idle in ppoll; 60 s read/write census = dialer-socket reads only + dnsproxyd/13549/7027
   EINPROGRESS (not lmv3eng).
7. **Game side is healthy**: 14179 maps libplugin64 ×7 (BASE=0x0c3b0000), `@lmv3eng` listener
   inode 9435046 in /proc/net/unix at every probe (LMV3ENG=1 at soak t0/t150/t300/final) —
   the plugin VM + server are up; **nobody dials them**.
8. **Which domino fails** (step-5 branch): c0755_feed's first card — **cmd 101 tree content** —
   with a refinement: it is not "95 B empty response" but "**no response at all**", because the
   bot-side request pump is missing. Chain: pump absent → m3928/cmd-101 never issued → game-side
   tree never refreshed past the seed (count 1, no `RootNode>>SceneTypeMain` children) → m6026
   never classifies 戰鬥 → m4667/cmd-201 (zone==1→f7258) never runs → f4266 stuck f7259 → no
   掛機 lines, no walk, no 補給/溶解 events.
9. **Soak (step 6, modal closed)**: 5 min, single pid both sides — bot 16201 03:35→08:37,
   game 14179 17:28→22:30, mCurrentFocus=game AppActivity at t0/t150/t300/final, tree COUNT=1
   stable, @lmv3eng=1 stable, hunting logcat 0. Screenshots hl_kt0/kt150/kt300 = in-world 快捷鍵
   screen under the 提醒 modal + collapsed ball.
10. **Operational rules for the next session**: (i) never tap 確認 on the recurring 提醒 modal
    (killProcess ~19 s); (ii) expect a 腳本開始 generation to exit-173 at ~3.5 min — re-啟動 and
    re-open the modal inside that window or watch a fresh idle gen; (iii) the ball's y varies per
    generation ([172,252] / [208,288] / [172,311]) — **derive ball taps from `mFrame`** (dbg_hl3/6
    parse it); (iv) the hunt-line payoff still waits on the missing @lmv3eng pump thread
    (bot-side), not on transport or on the game-side server.

---

## §1 — pre-flight (step 1)

| time | event | evidence |
|---|---|---|
| 06:02:55 | bot 12266 alive (4 botv3 windows; ball collapsed `[1232,172][1280,252]`; notification 天堂M助手+運行中); game 28421 in-world (快捷鍵 screen + 提醒 modal 1706/100105) | ps/dumpsys; hl_s0.png |
| 06:04:0x | 確認 (640,533) tapped per task rule → modal closes → **game 28421 killProcess 06:04:19** ("call killProcess callstack! pid=28421", SIG 9 self) → launcher | logcat; am_proc_died |
| 06:05:00 | relaunch `com.lineagem/.lineage.AppActivity` → 12997 auto-logs-in in-world; **plugin loaded** (maps ×7, BASE=0x0c3b0000) + @lmv3eng inode 9415522 | maps; /proc/net/unix |
| 06:07:2x | second 確認 tap → **12997 killProcess 06:07:38** (~19 s) — same signature as 28421 | logcat |
| 06:08:5x | relaunch → **14179** — survives with the 提醒 modal LEFT UP for the whole session (22:30+ at soak end) | ps; hl_kt300.png |
| 06:06–06:23 | bot gens: 12266 died 06:07:23 (173); 13642 born, 腳本開始 06:09:59.855, died 06:13:32 (173); 15613 born, 腳本開始 06:19:33.575, died 06:23:02 (173); 16201 born ~06:23:04 | events; logcat strTip |

Ball taps are frame-derived everywhere after 06:06 (collapsed center from `mFrame`; 設定 =
(x1−94, y0+40); 啟動 = (x0+43, y0+40)) — three different ball geometries were seen this
session (`[1232,172][1280,252]`, `[1232,208][1280,288]`, `[1232,172][1280,311]`).

## §2 — tree growth (step 2)

`[B+0x654718]` list head / `[B+0x654728]` u32 count, game 14179 (plugin BASE=0x0c3b0000):

| window | t0 | t60 | t120 |
|---|---|---|---|
| #1 (game 12997, pre-腳本) | COUNT=1 HEAD=0x763863685a00 | COUNT=1 | NOGAME (gen died) |
| #2 (game 14179, script running) | COUNT=1 HEAD=0x76385d2c3f80 | COUNT=1 | COUNT=1 |
| soak (idle bot) | COUNT=1 | COUNT=1 (t150) | COUNT=1 (t300) |

**EXPECT count >1 NOT met** — the seed record persists (same HEAD across 6+ minutes and three
game/bot generations' probes) but no scene child ever joins. Node dump: HEAD node 128 B dd-read
returned empty (address 0x76385d2c3f80); server-struct slot `[+0x654378]=0x76386ee3dfc0` non-null.

## §3 — run-log modal (step 3)

Path ball→設定(panel)→使用說明(tab @57,30)→查看運行日誌(@74,444) works; modal = full-screen dim
overlay + 關閉 @1223,42; log lines canvas-rendered.

- **Loop #1** (06:12–06:18, script stopped on 13642): panel shot hl_m_panel; modal shots empty;
  t60+ shots lost the modal when 13642 died 06:13:32.
- **Loop #2** (06:19:55–06:26, script running on 15613): t0/t60/t120/t180 **byte-identical**
  (sha256 `e913df3474f5…`, 42,133 B) = empty canvas; t240/t300/t360 differ because the modal
  died with the bot (06:23:02) — t360 = game + 提醒 modal + collapsed ball.
- **Greps**: logcat `開始掛機|切換掛機點|記錄掛機中心|超出掛機範圍|使用道具|開始補給|溶解装备`
  = **0** in both loops and at soak end; `戰鬥|標題` state lines = **0**.

## §4/§5 — branch: hunting lines NOT observed → domino diagnosis (step 5)

| probe | result | evidence |
|---|---|---|
| 60 s strace connect/read/write (16201, script running from 06:32:11) | 30,935 lines; **lmv3eng = 0**; reads only on the 27042 dialer fd (73); extra connects = dnsproxyd + 13549/7027 EINPROGRESS | tmp/hl_st7.txt |
| 8/12 s straces (13642/15613, script running) | same: fwmarkd+27042 @1 Hz; 0 lmv3eng | hl_st2/st4/st6 |
| run-loop thread anatomy | Timer-0 = 20 Hz eventfd(24)+futex(50 ms) ticker; **FUTEX_WAKE = 0 waiters**; per-thread CPU delta = only Timer-0 (1 tick) + Timer-2 (dialer) busy | hl_st4; hl_threads.sh; hl_cpu.sh |
| CoreService (libengine) 14520 | 9 threads, 0 connects/10 s = husk | hl_st5 |
| game side | plugin ×7 + @lmv3eng listener up (inode 9435046) at every probe | maps; /proc/net/unix |
| 95 B vs bigger | **neither** — no @lmv3eng exchange exists to size | — |

**Failing domino (single)**: the bot-side **@lmv3eng request pump thread** (m4626/m3928 poller;
= bot 25574 thread 25829 @1.05 s in the gate_hunt era) never starts in this APK generation.
Consequence chain (c0755_feed §5): no cmd-101 → tree stays seed-only (count 1, no
`RootNode>>SceneTypeMain`) → m6026 never 戰鬥 → m4667/cmd-201 (zone==1→f7258) never runs →
f4266 stuck f7259 → zero 掛機/補給/溶解 lines. Transport, server, plugin load, and the walk-gate
constants are all healthy; the missing piece is upstream of the first gate.

## §6 — soak (step 6)

Modal closed (關閉 + BACK); idle bot 16201 + game 14179:

| point | bot | game | @lmv3eng | focus | tree |
|---|---|---|---|---|---|
| t0 (06:26:37) | 16201 @03:35 | 14179 @17:28 | 1 | game AppActivity | COUNT=1 |
| t150 (06:29:07) | 16201 @06:05 | 14179 @19:58 | 1 | game | COUNT=1 |
| t300 (06:31:38) | 16201 @08:36 | 14179 @22:29 | 1 | game | COUNT=1 |
| final | 16201 @08:37 | 14179 @22:30 | 1 | game | COUNT=1 |

Single pid both sides across the whole 5 min; screenshots hl_kt0/kt150/kt300 = in-world 快捷鍵
screen under the 提醒 modal + collapsed ball (no movement/attacks visible — the bot never
entered hunt state; the inventory UI stays open). Hunting logcat = 0 at soak end.

## §7 — verdicts & next steps

1. **Unfreeze NOT confirmed**: hunting lines 0/14 modal shots, 0 logcat; tree count stuck at 1.
2. **Root cause refined from c0755_feed**: not "95 B empty response" but "**no pump**" — the
   bot's run loop ticks (Timer-0 20 Hz) with an empty waiter queue; the @lmv3eng dial thread
   is absent. Next session: find who spawns thread 25829's twin (the m4626 poller) in the OLD
   generation — likely a thread-start that now throws/swallows silently (check Ⲩ.run's
   executor vs the Timer classes), or make m4521 dial inline.
3. **Generation churn bounded**: script-running gens exit-173 at ~3.5 min (two independent
   samples); idle gens ≥6–8 min. Plan modal windows inside a 3-min budget or auto-啟動 a fresh
   gen.
4. **提醒 modal rule**: leave it up (確認 → killProcess ~19 s, ×2 observed).

## §8 — artifacts

| file | role |
|---|---|
| `hunt_lines.md` | this report |
| `dbg_hl2_tree.py` / `dbg_hl3_modal.py` / `dbg_hl6_drive.py` / `dbg_hl7_soak.py` | tree probe / modal loop+greps / drive+啟動 / soak |
| `tmp/hl_census.sh`, `tmp/hl_threads.sh`, `tmp/hl_cpu.sh`, `tmp/hl_nodedump.sh` | strace census / thread states / CPU delta / node dump |
| `tmp/hl_s0..s6.png`, `hl_d0/d1.png`, `hl_m_panel.png`, `hl_m_t0..t360.png`, `hl_kt0/kt150/kt300.png` | session screenshots (preflight, 啟動 gold star, modal loop, soak) |
| `tmp/hl_st1..st7.txt` (device) | strace captures (dialer census, full 12 s, CoreService husk, 60 s script-running) |
| `tmp/hl_win.txt` | raw `dumpsys window windows` (ball frame geometries) |