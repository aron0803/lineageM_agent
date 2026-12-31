# hunt_idle.md — the running-idle follow-up: hunt-schedule/point config vs re-anchored name pool

- **Date:** 2026-12-16 13:35→14:10 CST · **Device:** emulator-5556 (LDPlayer9, 1280×720@240,
  shared with serializer-drop per tmp/hi_claim.md) · **Parent:** lead
  (integrate261216df §7 running-idle flag).
- **Task:** (1) dump PREF_SETTING + decode keys → census 掛機排程/掛機點/一般掛機; (2) diff vs
  baseline; (3) UI check of the schedule/normal tabs + configure if empty + restart; (4) name-pool
  check in smali_out_261216 (H2); (5) verdict H1/H2/H3; (6) 10-min run-log modal census.
- **Scripts:** `dbg_hi1.py` (prefs census), `dbg_hi2.py` (name-pool diff), `dbg_hi3.py` (loop-emit
  attribution), `dbg_hi4.py` (key→field→consumer map), `dbg_hi5.py` (device choreography P0–P6),
  `tmp/hi_probe1..3.py` (ball-widget geometry). Outputs `tmp/hi1_out.txt` … `tmp/hi4_out.txt`.
- **Siblings:** serializer-drop (strace/mem instruments; SD probe build installed mid-window).

---

## §0 — 10-line summary

1. **H1 REFUTED at prefs level**: device PREF_SETTING (873 entries = 522 bool / 210 str / 141 int;
   keys are PLAINTEXT Chinese in the XML — the m6528 XOR-base64 scheme lives only in the dex call
   sites) has a **populated 掛機排程**: 1 row, `mapName=乾枯的不毛之地`, `mapType=0`, `enabled=true`,
   `dayOfWeek` all-true, 0:00→0:00 (全日/掛滿), 197 embedded ScheduleSetting keys; 掛機排程原地 =
   empty-current row (mapName null / mapType −1 / resumeSchedule true); 切換角色列表 = `[]`;
   一般掛機 tab: **all 120 layout uniqueKeys present** (0 absent), SELF=true, HP<30 回城 checked;
   the 65 empty strings are list/default keys only — nothing schedule-related is empty.
2. **No workspace baseline dump exists** — the 13:38 pull IS the carried-over config (app data dir
   survived the 12:35 update install); it matches 天堂M助手+1209-報告 §136 (掛機排程 =
   亞丁/乾枯的不毛之地/全日/掛滿/七日全勾 + 原地掛機 + 回城後恢復排程) modulo row count (1 row).
3. **Mid-session flip observed**: `半自動模式` true→false at **13:45** (single-key diff between my
   13:38 pull and the post-window pull; census UI 13:15 = checked=true; my first tap 13:45:31 →
   by elimination serializer-drop's instrument pass touched the settings UI). 暫停半自動 stays true.
4. **H4 (new, real but secondary)**: run() branches `f5459 製作秘笈→m4504 / f5860 半自動→m4508(false)
   / else→m4684`; the hunt lines + waypoints + schedule selection all live in **m4684**. With
   半自動模式=TRUE (state at bot start 12:39 and at census 13:15) the resident bot ran **m4508**
   (半自動 combat loop: no m4521, no pathfinding, no schedule) → hunt lines 0 **by construction**;
   its entry line `[半自動] 開始` is absent from the frozen canvas, consistent.
5. **H2 REFUTED (name pool)**: the m6528-equivalent decoder has **5708 call sites in BOTH trees**
   (1209 `LỔ/㫗;->Ⲩ`, 261216 `Lᆎ/ᙝ;->ᝠ`); decoded uniques **3271 = 3271**; set-diff = **5 strings
   each, all version stamps** (261209/261216, splash stamp, 助手版本：N, 2 SHA digests). Every
   anchor present in both: 掛機排程/原地/驗證碼/掛機排程模式/切換角色列表/**乾枯的不毛之地**/
   **佩特拉綠洲**/記錄掛機中心/SELF/啟動遊戲/地圖. Map-table file: 1209 `ᱽ\Ṝ.smali` (337 sites) ↔
   261216 `ᔁ\ᵋ.smali` (337 sites) — both produce the schedule map names; main class ॴ\ (2246) ↔
  䉗\ढ (2246); reader ᙬ\ⰼ (907) ↔ 㹻\ (907). Re-anchoring hit synthetic names only.
6. **UI choreography (reusable rules)**: running-state ball stack [1232,172][1280,311] — star widget
   at **(x1−15, y0+33)** (y0+68 = dead zone), menu auto-collapses ~4 s; 停止/啟動 = (x0+43, y0+40),
   設定 = (x1−94, y0+40) of the expanded frame; the settings panel is a BACK-proof overlay →
   **保存設定 is the close button**; uiautomator dump = null-root while the game animates → menu
   taps must be frame-derived.
7. **Config change + restart**: checkbox already OFF at P3 (13:45 flip) → 保存設定 persisted it;
   停止→啟動 = 腳本結束 13:52:06 → 腳本開始 13:52:13 → fresh C1244 load → **m4684 branch active**.
8. **10-min modal census (t01..t07, 1/min): 21 lines FROZEN — HUNT 0 / SYS 18 / INIT 2 / LOOP 0.**
   Log tail = `[13:52:24][系統] 遊戲卡死，正在重啟遊戲` + `[13:52:25][系統] 啟動遊戲`; nothing new
   while the script reads running. Game ended the window parked at the login tile under the
   遊戲-side 重新登入 modal (長時間未輸入,已重新登入). **So schedule-populated + 半自動 OFF still
   yields 0 hunt lines in-window → the config layer is not sufficient.**
9. **Verdict**: H1 refuted, H2 refuted, H4 = real branch fact pre-13:45 but NOT sufficient (OFF +
   restart → still idle); **H3 holds as primary root cause** — cmd-101 wire stays 95B-empty
   (serializer-drop cross-check: gen 17517 pre-SD 57×95B; SD probe build installed, payoff after my
   window) and cmd-3 (C2011 isReady, m3932) rides the same serializer/send buffer (lead add-on:
   freeze detector @C0882:3441/6272 gated by it → stale timers → 卡死 spam → hunt branch never
   entered) → **running-idle is EXPECTED while the feed is starved**.
10. **End state**: 半自動模式=false persisted; bot 20094 script-running on m4684; games 9234/9545
    (SD probe takes effect on their next restart); device window released to serializer-drop.

---

## §1 — PREF_SETTING dump + census (step 1)

Pull: `su -c cat /data/data/com.lineagem.botv3/shared_prefs/PREF_SETTING.xml` (70,103 B @13:38;
mtime 12:50) → `tmp/hi_prefs_261216.xml`; census = `dbg_hi1.py` → `tmp/hi1_out.txt`.

- **Storage format**: the XML stores keys as plaintext Chinese (`<boolean name="通知服務人物死亡"
  value="true"/>`); string values are element TEXT (not `value=` attrs — first parse bug). The
  m6528 XOR-base64 pair scheme is the dex-side encoding of the same keys (dbg_pref_common.m6528).
- **Census**: 873 entries (bool 522 / string 210 / int 141) — schema-complete (864 uniqueKeys +
  derived 掛機排程原地 + extras).
- **掛機排程 (list key, C0728[] JSON)**: 1 row — `mapName=乾枯的不毛之地`, `mapType=0`, `forceMap=false`,
  `enabled=true`, `finished=false`, `dayOfWeek=[T×7]`, `start/finish 0:00` (全日), `entryCount=0`,
  `resumeSchedule=false`, 197 `settings` keys at defaults (禮貌模式開關=true, 組隊模式開關=true,
  釣竿高級開關=true, 主動怪物優先攻擊開關=true; 定點/路徑掛機開關=false; 鎖定掛機範圍開關=false,
  距離=30). **Populated, enabled, all-week.**
- **掛機排程原地 (current C0728)**: `mapName` absent / `mapType=-1` / `resumeSchedule=true` — the
  saved "in-place" row is an empty-map placeholder (m4684's `f5562.m3631()` = false → selection
  falls through to 切換角色列表 (`[]`) then to the f5547 list = the 乾枯的不毛之地 row).
- **Mode/branch keys (device @13:38)**: SELF=true · 製作秘笈=false · **半自動模式=TRUE** ·
  暫停半自動=true · 掛機排程模式=1 (= `按順序掛機`; spinner `schedule_mode_list` =
  [限時地監優先, 按順序掛機], default index 0) · 啟動操作=1 · 跳過每日操作=false ·
  掛機範圍檢測頻率=true/30s · 通知服務開始掛機=true.
- **一般掛機 tab**: 120/120 layout uniqueKeys present; SELF checked; HP< 回城 checked; the rest at
  defaults. **Empty-string census**: 65 strings empty/`[]` — all list/default keys (驗證碼="" =
  trial mode, BUFF lists, 黑名單s…); none schedule-critical.

## §2 — Baseline diff + the 13:45 flip (step 2)

- **No prior device prefs dump exists in the workspace** (grep over tmp/*.xml/md: only UI dumps).
  The 13:38 pull is therefore the baseline candidate: carried-over 1209-era config (update install
  preserved /data/data) and consistent with 報告 §136's documented schedule state.
- **Diff vs census-era UI (tmp/cc_set.xml, 13:15)**: identical except nothing — census saw
  啟用半自動模式 checked=true, matching the 13:38 prefs `true`.
- **The flip**: post-window pull (`tmp/hi_prefs_now.xml`) differs by **exactly one key**:
  `半自動模式 true→false` (file +1 B, mtime 13:45). Timeline: 13:15 UI checked=true → 13:38 prefs
  true → **13:45 write false** → 13:48 UI unchecked. My first tap = 13:45:31 (P0 has no taps);
  serializer-drop's instrument pass (tmp/sd0* 13:39→13:46) is the only other actor in the minute
  → attributed to their pass by elimination (question sent; answer pending). Writer class = UI path
  (CheckBoxEx autosave / 保存設定 dispatch on the 半自動 tab).

## §3 — UI evidence + choreography (step 3)

- Panel open path (dbg_hi5.open_panel): star tap (x1−15, y0+33) → expanded menu (frame widens to
  [1046,172][1280,311], auto-collapse ~4 s) → 設定 (x1−94, y0+40) → tabs panel (10 tabs confirmed:
  使用說明/全局設定/防衛系統/掛機排程/回城補給/一般掛機/半自動/組隊系統/切換角色/其他設定).
- **掛機排程 tab** (`tmp/hi_tab_sched.png`, `hi_ui_tab_sched.xml`): the schedule list shows the
  **乾枯的不毛之地** row (node bounds [191,290][460,315]) + the map dropdown open listing
  `01. 乾枯的不毛之地 … 09. 佩特拉綠洲` (schedule_aden_list). **Not empty → no 佩特拉綠洲 add
  needed**; the existing row is the 1209 known-good point.
- **一般掛機 tab** (`hi_tab_normal.png`): SELF ✓, HP< 30 回城 ✓, rest defaults — matches prefs.
- **半自動 tab** (`hi_tab_assist.png`, `hi_ui_tab_assist.xml`): 啟用半自動模式 **unchecked** (post-
  flip; census 13:15 = checked), 暫停時執行半自動模式 checked, 套用組隊系統 checked.
- **Configure**: P3 found the checkbox already OFF (13:45 flip) → no toggle; 保存設定 tapped →
  prefs verified `半自動模式=false`. (P3's toggle branch exists for the checked case.)
- **Restart**: 停止 → 啟動 via frame-derived menu coords → toasts 腳本結束 13:52:06 / 腳本開始
  13:52:13 (bot pid 20094 unchanged — the script thread is recreated in-process; C1244 reloads).

## §4 — Name-pool audit (step 4, H2)

Method (dbg_hi2.py): per tree, find the (String,String)→String invoke-static whose two operands are
const-string literals = the m6528 decoder; extract every pair; decode with dbg_pref_common.m6528;
diff the decoded multisets; attribute producers by file.

| metric | 1209 (smali_out) | 261216 (smali_out_261216) |
|---|---|---|
| decoder | `LỔ/㫗;->Ⲩ` | `Lᆎ/ᙝ;->ᝠ` |
| decoder call sites | **5708** | **5708** |
| unique decoded strings | **3271** | **3271** |
| set-diff | 5 (261209, 20261209210513, 助手版本：261209, 2×SHA) | 5 (261216, 20261216093302, 助手版本：261216, 2×SHA) |
| main class | `ॴ\Խ.smali` (2246 sites) | `䉗\ढ.smali` (2246) |
| prefs reader | `ᙬ\ⰼ.smali` (907) | `㹻\ⵢ.smali` (907) |
| map table | `ᱽ\Ṝ.smali` (337) | `ᔁ\ᵋ.smali` (337) |

- Anchors identical in both: 掛機排程 / 原地 / 驗證碼 / 掛機排程模式 / 切換角色列表 /
  **乾枯的不毛之地** / **佩特拉綠洲** / 記錄掛機中心 / SELF / 啟動遊戲 / 地圖 (the map table file
  produces both schedule map names in both trees; 開始掛機/切換掛機點/超出掛機範圍/一般掛機 are
  NOT m6528 literals in either tree — they are R.string resources, e.g. msg_start_auto).
- **H2 verdict: REFUTED.** The re-anchoring (reapply261216 §1) renamed synthetic package/class/
  method names only; the decoded string pool — including every waypoint/map-name key the schedule
  rows match against — is byte-identical apart from the five version stamps.

## §5 — Branch/loop attribution (new H4)

- run() (C0882:303-307): `if (f4316.f5459 製作秘笈) m4504(); else if (f4316.f5860 半自動) m4508(false);
  else m4684();` — key→field map via C1244 m6528 reads: 半自動模式→f5860 (C1244:3009), 製作秘笈→
  f5459 (:2718), 掛機排程模式→f5328 (:2453; consumed only inside m4684 @47098/47099/47245/47262/
  47272), 暫停半自動→f5625 (consumed once @30138 = m4521's paused-delegate `m4508(true)`).
- **m4508 = 半自動 combat loop**: no m4521 call, no pathfinding, no schedule selection; entry logs
  `[半自動] 開始` (m4534 tag=半自動 + msg_start); else-branch → m4626 (啟動遊戲 loop).
  **m4684 = the hunt loop**: state machine m4521 → state==戰鬥 → schedule pick (f5562 原地 / f5767
  切換角色 / f5547 list → m4512 → m4501 log 切換掛機點) → map dispatch → walk blocks; hunt lines
  (開始掛機（%s）/記錄掛機中心/超出掛機範圍/使用道具/開始補給/溶解装备) all live here.
- With 半自動模式=TRUE at bot start (12:39) and at census 13:15, the resident bot ran **m4508** →
  hunt lines 0 by construction; the frozen canvas (only 系統/初始化 lines, no `[半自動] 開始`) is
  consistent with the m4626 restart-loop fingerprint (啟動遊戲 every ~3–10 min + 卡死 lines).

## §6 — Config change + restart + 10-min window (step 6)

- 保存設定 (persists 半自動模式=false) → 停止/啟動 → 腳本結束 13:52:06 / 腳本開始 13:52:13.
- Run-log modal (ball star → 設定 → 使用說明 → 查看運行日誌), census every 60 s from the
  `edt_log_history` node text (dbg_hi5.P5):

| t | lines | HUNT | SYS | INIT | LOOP | OTHER |
|---|---|---|---|---|---|---|
| t01–t07 | 21 (frozen, byte-identical census) | **0** | 18 | 2 | 0 | 1 |
| t08–t10 | modal gone (edt_log_history absent) | — | — | — | — | — |

- Log content (newest first): `[13:52:25][系統] 啟動遊戲` / `[13:52:24][系統] 遊戲卡死，正在重啟遊戲`
  / `[13:52:06][系統] ` (stop line) / then the pre-restart 啟動遊戲 series (13:47:07, 13:37:05,
  13:27:03, 13:17:02, 13:07:00, …) / `[12:36:00] 遊戲卡死` / `[12:35:51][初始化] 完成` /
  `[12:35:49][初始化] 正在加載遊戲數據`. **No hunt line, no `[系統] 開始`, no new line at all
  after 13:52:25.**
- t10 screen: game parked at the login tile under the 遊戲-side modal `長時間未輸入,已重新登入.` +
  重新登入 button (the bot's m4521 標題/選擇角色 cases would drive it — starved feed, §7).
- **Read**: schedule populated + 半自動 OFF + fresh C1244 load → still 0 hunt lines in 10 min →
  the config layer (H1/H4) is not the sufficient cause; the feed starvation is.

## §7 — Verdict (step 5)

| hypothesis | verdict | evidence |
|---|---|---|
| H1 empty 掛機排程/掛機點 config | **REFUTED** | 1 enabled all-week row 乾枯的不毛之地 + 120/120 一般掛機 keys + SELF/HP<30 回城 on (§1) |
| H2 re-anchored name pool breaks key matching | **REFUTED** | 5708 sites / 3271 uniques both trees; diff = 5 version stamps; map table + all map anchors identical (§4) |
| H3 tree/response starved (serializer-drop scope) | **HOLDS (primary)** | wire 95B-empty persists (serializer-drop: gen 17517 pre-SD 57×95B; SD probe installed); cmd-3 C2011 isReady shares the serializer → freeze detector (C0882:3441/6272) stale → 卡死 spam + hunt branch never entered (lead add-on); 0 hunt lines with config fixed (§6) |
| H4 半自動模式 branch routes around m4684 | **REAL pre-13:45, NOT sufficient** | run() branch + m4508 anatomy + census UI checked=true (§5); OFF + restart → still idle in-window (§6) → secondary layer |

**Co-hold statement**: H3 primary (+ H4 as the pre-13:45 branch fact). If serializer-drop's SD
populated response flips hunt lines on this same install, H3-standing is confirmed from both sides;
if populated appears and hunt lines stay 0, H4/H3-refuted evidence lands on my side.

## §8 — Artifacts

| file | role |
|---|---|
| `hunt_idle.md` | this report |
| `dbg_hi1.py` / `tmp/hi1_out.txt` | prefs census (keys, schedule rows, empty-string census) |
| `dbg_hi2.py` / `tmp/hi2_out.txt` | name-pool diff across the two smali trees |
| `dbg_hi3.py` / `tmp/hi3_out.txt` | loop-emit attribution ( producers + callers) |
| `dbg_hi4.py` / `tmp/hi4_out.txt` | pref key→C1244 field→C0882 consumer map + device values |
| `dbg_hi5.py` (P0–P6) | device choreography: panel/tabs/toggle/save/restart/modal census |
| `tmp/hi_probe1..3.py` | ball-widget geometry probes (star y0+33, menu ~4 s, dead zone) |
| `tmp/hi_prefs_261216.xml` / `tmp/hi_prefs_now.xml` | 13:38 pull vs post-flip pull (single-key diff) |
| `tmp/hi_tab_sched.png` / `hi_tab_normal.png` / `hi_tab_assist.png` | the three tab screenshots |
| `tmp/hi_ui_tab_*.xml` / `hi_ui_log_t*.xml` | uiautomator dumps (checkbox states, log text) |
| `tmp/hi_log_t00..t10.png` / `hi_final.png` | 10-min modal window + end state |
| `tmp/hi_claim.md` | device claim (released to serializer-drop) |

## §9 — Repro

```
python dbg_hi1.py            # prefs census            -> tmp/hi1_out.txt
python dbg_hi2.py            # name-pool diff          -> tmp/hi2_out.txt
python dbg_hi3.py            # loop-emit attribution   -> tmp/hi3_out.txt
python dbg_hi4.py            # key->field->consumer    -> tmp/hi4_out.txt
python dbg_hi5.py P0         # state probe             (then P1..P6 in order)
```
