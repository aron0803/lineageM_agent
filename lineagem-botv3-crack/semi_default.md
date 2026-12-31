# semi_default.md — 半自動模式 (f5860) default origin: code default vs saved pref; patch-vs-document

**Agent**: semi-default (lead delegation, 2026-12-16 ~14:07→14:2x CST)
**Question** (from hunt_idle.md H4 + 天堂M助手+1209-報告.md §"H4 real-pre-13:45-but-insufficient"):
run() = 製作秘笈→m4504 / **半自動(f5860)→m4508(false)** / else→m4684 (hunt path). f5860 was TRUE at
bot start (census cc_set.xml 13:15 checked=true) → resident bot ran m4508 = hunt lines 0 *by
construction* before the 13:45 flip. **Is f5860 default-ON a CODE default (prefs key absent) or a
saved pref?** If code default = true → every fresh install starts semi-auto = hunt lines 0 until
user toggles = official behavior OR patchable.

**VERDICT (one line)**: **CODE DEFAULT = FALSE** (both trees, code read path AND layout XML agree);
the observed ON was a **saved pref** (key present, value true, origin = prior user tap / backup
restore — not the code). → **Decision (a): document as official default; NO patch** (a patch would be
a no-op: the 261216 prefs-read default literal is *already* false).

---

## 1. f5860 identity + read chain (jadx-out)

| piece | location | content |
|---|---|---|
| field decl | [C1244.java#L1838](jadx-out/sources/p044/C1244.java#L1838) | `public boolean f5860;` (class = com.lineagem.botv3 config holder, jadx-renamed 䊌-holder) |
| prefs READ | [C1244.java#L3009](jadx-out/sources/p044/C1244.java#L3009) | `this.f5860 = p136.C2602.m9333(p067.C1497.m6528("54AX1SibbrcYfJrzQz1y\n", "Ag2dPa8xizyNmjJSpoH9uiP+AyFR8f483TD1HByGxHs=\n"));` inside `m5815(boolean z)` (the per-boot C1244 prefs load) |
| key decode | dbg_hi3.py L38 + tmp/hi_keys.txt L1 | the encrypted pair decodes to **"半自動模式"** (m6528 XOR/decrypt helper, dbg_pref_common.py) |
| reader impl | [C2602.java#L40-L42](jadx-out/sources/p136/C2602.java#L40-L42) | `m9333(str) → m9330(str, false) → m9339().getBoolean(str, false)` — **SharedPreferences("PREF_SETTING", 0).getBoolean("半自動模式", false)** → **code default = FALSE** |
| consumer | [C0882.java#L303-L309](jadx-out/sources/p015/C0882.java#L303-L309) | `if (this.f4316.f5459) m4504(); else if (this.f4316.f5860) m4508(false); else m4684();` |

Sibling keys for context (same m5815 load): 製作秘笈→f5459 = m9333 → **false** default
(C1244:2718); 掛機排程模式→f5328 = m9331 (int, default 0) (C1244:2453); 暫停半自動→f5625 = m9333
(C1244:3010, consumed at C0882:30138 as m4521's paused-delegate `m4508(true)` — hunt_idle.md L152).

**No write of `true` exists anywhere for f5860**: grep `f5860` over jadx-out = 3 hits only (decl,
read, consumer). The only writers of the key are the UI save paths (§2), which write `isChecked()`.

## 2. UI path: layout defaultValue + write paths (both agree: false)

- **Layout** (apktool-decoded, binary AXML → text): `res/layout/setting_assist.xml`:
  ```xml
  <com.gamebot.sdk.view.CheckBoxEx android:text="@string/assist_mode"
      app:defaultValue="false" app:uniqueKey="半自動模式" />
  ```
  label `@string/assist_mode` = **啟用半自動模式** (values/strings.xml). Siblings on the same tab:
  暫停半自動 `defaultValue="true"`, 半自動組隊模式 `defaultValue="true"`.
  Verified identical in **both** trees: 1209 lineage (`天堂M助手+1209_cracked.apk` → out/apk_se) and
  261216 base (`downloads/lineagem_botv3_261216.apk` → out/apk_261216res). (The 261216 rebuild swaps
  only classes.dex + libplugin64.bin + libhelper.so — rebuild_apk_261216.py L44-56 — res carried.)
- **CheckBoxEx init** ([CheckBoxEx.java#L20-L28](jadx-out/sources/com/gamebot/sdk/view/CheckBoxEx.java#L20-L28)):
  `f2191 = TypedArray.getBoolean(defaultAttr, false)`; `setChecked(m9330(key, f2191))` → key absent →
  checkbox state = XML default = **false**.
- **Settings-panel load** ([FloatingViewService.java#L2691-L2700](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java#L2691-L2700), m4129): key absent →
  `setChecked(getDefaultValue())` and, when the write flag z=true, `m9329(uniqueKey, getDefaultValue())`
  → persists **false**, never true.
- **Save paths** (only writers): CheckBoxEx.mo2588 → `m9329(key, isChecked())`; FloatingViewService
  m3976 → `m9329(str, booleanValue())` on 儲存設定. So a saved `true` requires an actual checkbox tap
  + save (or a 備份 restore carrying one).

## 3. Device timeline: the ON was a saved pref, then flipped OFF at 13:45

| time | evidence | 半自動模式 |
|---|---|---|
| ≤13:15 | tmp/cc_set.xml (crash-census UI dump 13:15): node text=啟用半自動模式 **checked=true** | saved **true** |
| 13:36 | tmp/hi_prefs_261216.xml L536: `<boolean name="半自動模式" value="true" />` | saved **true** |
| 13:45:31 | hunt-idle tap OFF + 儲存設定 (serializer_drop.md §7 corrects provenance: NOT their instrument pass) | toggle |
| 13:51+ | tmp/hi_ui_pre_toggle.xml / hi_ui_post_toggle.xml / hi_ui_tabs_半自動.xml: checked=**false** | **false** |
| 13:52:06→13:52:13 | hunt_idle.md L49: 停止→啟動 = fresh C1244 load → **m4684 branch active**; L61 end state bot 20094 script-running on m4684 | **false** |
| 14:11 (this session) | device: `su -c grep 半自動模式 …/PREF_SETTING.xml` → `value="false"`; file mtime 13:45; 873-entry dump (tmp/hi_prefs_now.xml L536 = false) | **false** |

Origin of the pre-13:45 `true`: NOT the code (§1-§2 prove false-false). Remaining candidates: a prior
user tap + 儲存 in the human's manual session (drain_fix.md §9 "user's manual session"), or a 本地備份
restore (guide item 6; prefs key 備份名稱 exists). Either way = **saved pref**, carried across
reinstalls because PREF_SETTING.xml lives in /data/data (survives APK replace).

## 4. Official behavior: original 1209 same lineage; guide = opt-in phrasing

- **Code lineage**: 1209 tree read = `smali_out/ᙬ/ⰼ.smali:16268` and 261216 tree read =
  `smali_out_261216//ⵢ.smali:16268` — byte-identical const-string pair → m9333 → getBoolean(…, false).
  The crack patched classes.dex only; the res/layout defaultValue="false" ships from the ORIGINAL APK
  in both lines. → **original 1209 also defaults OFF** (no prefs carried = OFF).
- **Usage guide** (goo.gl/gf9n5z → gdlmg.net forum):
  - tid **14834** 天堂M助手+外掛詳細使用說明, 使用須知 item 7: 「這是助手【暫停按鈕】，現在暫停會直接
    執行半自動模式。」— the *pause button* is the always-available semi-auto entry (matches
    暫停半自動 defaultValue=true + f5625→m4508(true) delegate).
  - tid **46133** 半自動使用教學 (feature thread linked from 14834 item 6): 「**啟用半自動模式** —
    勾選後助手啟動後將執行半自動模式。只生效半自動下的相關設定，不會跑地監和任務。此功能用於玩家PK，
    手動掛機。」+「暫停時執行半自動模式 — 全自動運行時，點擊暫停，將切換成半自動模式，方便掛機途中
    突襲PK。」— **opt-in phrasing (勾選後…), no default-ON statement**; the default posture is
    全自動/一般掛機 (hunt), semi-auto = PK/manual mode the user enables.
- ⇒ Official default = **OFF**; fresh install starts on the m4684 hunt branch; semi-auto remains
  reachable without the master switch via the pause button (暫停半自動=true default).

## 5. Decision: (a) document — no patch

- (b) "patch default to false in the 261216 tree" is **already true**: the prefs-read default literal
  (m9333→getBoolean(key,false)) and the layout `app:defaultValue="false"` are both false in smali_out,
  smali_out_261216, and both APKs. A patch_smali_261216.py pass would edit nothing (idempotent no-op);
  the only way to get a *different* fresh-install default would be flipping the read default to true,
  which contradicts both the original APK and the guide.
- Consequence for H4: the pre-13:45 "hunt lines 0 by construction" was a **device-state artifact**
  (saved true), not official behavior. Post-flip + restart (13:52) the resident bot runs **m4684**
  (hunt-idle verified: SIGQUIT/branch active, script-running bot 20094). Remaining hunt-lines-0 in
  that window = the **starved 95B cmd-101 feed** (primary layer per hunt_idle/serializer-drop), not
  the branch.
- Documented user flow: 半自動 tab → 啟用半自動模式 checkbox (default unchecked) → 儲存設定 (stops
  required per guide: 設定要在停止狀態改+保存再啟動) → restart script.

## 6. Cross-check with serializer-drop (device, 14:11-14:1x)

- Installed base.apk md5 = **ee5830ea24e1bd17b8011d4a7577ee7b** = their `lineagem_botv3_261216_cracked_sd.apk`
  (serializer_drop.md §3: install -r -g Success; takes effect next game restart) → **LIVE**.
- Game pids 13723/14041 (~5 min old = post-sd restart), bot pid 14600; `monkey -p com.lineagem.botv3 1`
  fired 14:11:34 → bot MainActivity splash foreground; **no ball window, script not started** at
  14:12 (tmp/se_s0.png = splash 不封號才好玩 / 立即啟動, version stamp 20261216093302) — superseded:
  serializer-drop's reply records 腳本開始 14:12:09 (their 啟動 tap; ball appeared after my monkey).
- PREF_SETTING 半自動模式 = **false** persisted (mtime 13:45) → any bot start now loads f5860=false →
  run() → **m4684** branch (same as hunt-idle's 13:52 verification; step-4 verify condition "fresh
  prefs → m4684" already satisfied by the persisted false + hunt-idle's restart proof).
- Coordination: message sent to serializer-drop (14:12) asking (1) whether they are mid-choreography,
  (2) populated-vs-95B wire verdict (their §4/§6 pending), (3) who captures the payoff run-log modal
  screenshots. **Reply received 14:1x**: (1) they were mid-choreography — their restart job finished
  14:12; game gens churned 13723→13776→14041→15995→16208+ = the freeze-detector restart loop on the
  starved feed ([13:52:24][系統] 遊戲卡死，正在重啟遊戲 every ~60s); bot 14600 = **腳本開始 14:12:09**
  (他們 tapped 啟動; my 14:11:34 monkey harmless, ball appeared after). (2) SD-gen wire **not yet
  measured** — their running probe answers it (envelope+0x48/0x50/0x58 probe slots record the sent
  string tag/len/first-8; sd.bin 4974d100 confirmed active device-side). Expect pre-fix verdict =
  fail-form {status:"failed",message:"connection closed"} (48-50B → constant 95B wire); **populated
  >95B only AFTER their fix build (~14:3x)**. (3) in-world ✗ yet (login/black-screen churn).
  **Division**: they own the payoff modal census (6 min, sd_modal_t0..t300 + HUNT/卡死 grep) after the
  fix build and will ping me; I capture the semi_default t0/t60/t120 shots then, or they grab during
  their 5-min soak. Their note: my (a)-document verdict + their starved-feed root cause compose
  cleanly (hunt-idle census already shows 半自動 OFF + schedule populated = still 0 hunt lines).
- **Post-reply device state (14:30-14:51, this session)**: installed base.apk md5 = **6305105b** =
  `lineagem_botv3_261216_cracked_sd2.apk` = their **gate-bypass fix build** (serializer_drop.md §5.2:
  probe verdict §4 = sent 49B `{"message":…,"status":"failed"}` fail-form, prefix "messag", w19=0 on
  every poll → cmd switch never reached; fix = 1 word @0x29D810 `tbz w19,#0,…→b 0x29d814`); sd3 bin/apk
  built 14:38:58 (next iteration, not installed as of 14:51). Bot script-running (yellow star,
  tmp/se_s1.png 14:38) but game/login churn continues (game gens 13723→…→23324/23635; bot pids
  14600→26577→24216); in-world not reached → populated wire unmeasured at 14:51.
- **PAYOFF MOMENT captured 14:55-14:58 (their ping 14:54: sd4 = first-gate bypass @0x29d6e4
  `b 0x29d9cc→b 0x29d820`, sd4.bin bc0f1cce installed; probe verdict POPULATED — sent lens
  {1675×10, 14621×9, 3849, 1377, 30×3} prefixes '[{"child' / '[],"stat' / 'ted":tru' / 'e":"map ',
  fail-form 95B down to 1×; recvfrom {71:91, 51:43, 31:3, 104:306} + sendto {115:180, 159:5})**:
  - run-log modal OPEN with game resumed (AppActivity t224); shots
    [se_pay_t0.png](tmp/se_pay_t0.png) / [se_pay_t60.png](tmp/se_pay_t60.png) /
    [se_pay_t120.png](tmp/se_pay_t120.png) + dumps tmp/se_pay_t{0,60,120}.xml.
  - **Census (modal TextView, 34 lines newest-first, identical t0/t60/t120 = canvas frozen at
    [14:55:27]): HUNT-family = 1 → `[14:55:13][系統] 切換掛機點 乾枯的不毛之地`** (first hunt line in
    the modal for this session family; tag [系統] but content in serializer-drop's HUNT list),
    卡死 = **0** (lead add-on satisfied: freeze-detector spam gone with cmd-3 fed), rest = SYS login/
    update lines (選中角色進入遊戲 / 登入伺服器 / 選擇伺服器 / 正在檢查遊戲更新 / 啟動遊戲).
  - Reading: 半自動=false (m4684 branch) + populated wire → hunt line EMERGED (H4 branch + feed
    compose); but the modal canvas froze at 14:55:27 across my 2.5-min window (same frozen-canvas
    family as hunt-idle's 21-line census) → accumulation beyond t0 unproven from my window; their
    t0..t300 census + 5-min soak decides whether hunt lines keep accumulating (their standing
    caveat: hunt lines staying 0 with populated wire = H4-refuted/H3-standing — here one HUNT line
    landed post-population, so neither refuted nor fully proven yet).
  - Device otherwise serializer-drop's (modal census + soak running); my window = zero taps,
    read-only screencap + uiautomator dumps only.

## 7. Evidence index

- jadx: C1244.java L1838/L2453/L2718/L3009-3010; C2602.java L15-42; C0882.java L303-309;
  CheckBoxEx.java L20-28/L52-54; FloatingViewService.java L2411-2428/L2684-2700.
- smali reads: smali_out/ᙬ/ⰼ.smali:16268; smali_out_261216/㹻/ⵢ.smali:16268; smali_check/ᙬ/ⰼ.smali:16268.
- layouts: out/apk_se/res/layout/setting_assist.xml; out/apk_261216res/res/layout/setting_assist.xml
  (apktool -s decodes of 天堂M助手+1209_cracked.apk / downloads/lineagem_botv3_261216.apk).
- device: tmp/hi_prefs_261216.xml L536 (true, 13:36); tmp/hi_prefs_now.xml L536 (false, 873 entries);
  tmp/cc_set.xml (checked=true, 13:15); tmp/hi_ui_{pre,post}_toggle.xml (false, 13:51+); tmp/se_s0.png
  (14:12 splash); live `su -c grep` = false.
- docs: hunt_idle.md L31-33/L49/L61/L149-158/L190; botloop_analysis.md L11/L66/L220/L311;
  天堂M助手+1209-報告.md L142/L437-447/L566-570; serializer_drop.md §3/§7; drain_fix.md §9.
- web: gdlmg.net forum tid=14834 (使用須知 item 7 + feature list item 6→46133); tid=46133
  (半自動使用教學: 勾選後… / 暫停時執行半自動模式).
- scripts: dbg_hi3.py (key decode), dbg_pref_common.py (m6528); apktool decodes (no new dbg_se script
  needed — binary AXML parsed via apktool, superseding the drafted dbg_se1.py).