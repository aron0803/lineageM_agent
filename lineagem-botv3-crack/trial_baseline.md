# trial_baseline.md — ORIGINAL v261209 啟動/trial/日誌 baseline（emulator-5558）

產出：2026-12-16 00:28–00:35 實測（LDPlayer instance 2 = emulator-5558，com.lineagem.botv3 **original** v261209，build 20261209210513）。
對照：[`天堂M助手+1209-報告.md`](天堂M助手+1209-報告.md) §4/§4.4/§4.7/§4.8、[`prefs_trial_analysis.md`](prefs_trial_analysis.md) §2/§5、[auth_error_msg.json](jadx-out/resources/res/raw/auth_error_msg.json)。
截圖：`tb_s1..tb_s6`、`tb_panel/tb_set1/tb_log/tb_log2/tb_res`；UI dump：`tb_ui2.xml`（設定頁）、`tb_ui3.xml`（日誌全文）；logcat：`tb_log.txt`/`tb_log2.txt`/`tb_log3.txt`。

---

## 0. 環境與操作陷阱（先讀）

- **球選單 3.5s 自動收合**（m7044/m7040）：ball tap 與 啟動 tap 必須在**同一個 adb 呼叫序列**內（sleep 1 間隔），跨 pwsh/ssh call 必_miss_（本次前兩次 tap 因此落空：一次打到 launcher icon → MainActivity 重開＝splash 再出現、一次打到空白）。
- **LDStore**（com.android.ld.appstore）會蓋在球上：先 `am force-stop com.android.ld.appstore`（本次已做）。
- **root**：su grant toast「超級使用者授予了「天堂M助手+」」在 core 拉起時出現（00:33:00.867，SuReceiver）；core = `app_process64 … CoreService`（pid 5206、port 9128、uid 0）✓。
- **座標**（800×600，ball window frame `[746,143][800,232]`，dumpsys window 實測）：ball≈(773,187)、啟動≈(583,186)、設定≈(683,186)；lead 給的 (783,225)/(584,229)/(684,229) 為同配置另一 y（選單 y 在 211–245 間浮動），**以球 window frame 為準**。
- **1280×720@240**（本報告後半段使用）：ball window frame `[1226,143][1280,232]`、ball≈(1253,187)、啟動≈(1063,186)、設定≈(1163,186)。
- **wm 切换**：5558 原為 800×600@**270**（`wm size`/`wm density` 實測）→ 本報告為讓 start 走過解析度 gate，`wm size 1280x720; wm density 240` 後续測。**5558 現停留 1280×720@240**（bot running、trial 到 01:03）；還原指令 `wm size 800x600; wm density 270`。

---

## 1. Fresh launch 四步（800×600，tb_s1..tb_s4）

| 步 | 動作 | 截圖 | 觀察 |
|---|---|---|---|
| s1 | `am start -n com.lineagem.botv3/.MainActivity` | [tb_s1.png](tb_s1.png) | splash：手遊助手 gdlmg.net／「不封號 才好玩」／**立即啟動** button ≈(400,395)／左下版本戳 **20261209210513** = original v261209 ✓ |
| s2 | tap 立即啟動 (400,395) | [tb_s2.png](tb_s2.png) | MainActivity finish → focus 回 launcher；foreground notification「天堂M助手+ / 天堂M助手+**運行中**」；球 overlay window 出現（frame `[746,143][800,232]`）；pid 4220 活 |
| s3 | tap ball (773,187) | [tb_s3.png](tb_s3.png)、[tb_panel.png](tb_panel.png) | 球選單展開：**啟動**≈(583,186)、**設定**≈(683,186)（surface-drawn，uiautomator 看不到；靠 window frame/像素） |
| s4 | tap 啟動 (583,186) | [tb_s4.png](tb_s4.png)（+2s）、[tb_s4_after7s.png](tb_s4_after7s.png)（+7s） | **+2s 灰色膠囊 overlay toast：「只支援解析度 1280x720 DPI 240，請重新設定後再試」**；+7s toast 消失、球保持灰星（停止）。**無 core、無 腳本開始 toast、無 dialog、botv3 pid 在 logcat 零輸出** |

### s4 的真實身分 = 解析度 gate（不是 trial gate）

[`FloatingViewService.mo4147()`](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java#L3140-L3148)：只接受
(1280,720,240) / (960,540,160) / (1920,1080,320) / (2560,1440,480) 四組；800×600@270 全不合 →
`m4170(只支援解析度…)` + `mo4203()`（UI 重置回停止）+ **return**（core/bot thread 根本不啟動）。
`m4170`（[:3545](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java#L3545-L3554)）= 自建 WindowManager overlay TextView
（灰膠囊、白色 12sp、rounded_copy_button 背景），**不是 Toast**（故 logcat 無 "Toast callstack"、§4.4 觀察者容易漏看）。
→ **報告 §4.4 的「啟動 tap = 靜默 no-op」在 800×600 的實際成因是這顆 2 秒解析度膠囊**，trial/isAuth gate 還沒轮到出场；
且 m4650 的五個對話框出口在 800×600 **永遠到不了**（gate 在它前面）。

---

## 2. 換 1280×720@240 後：啟動 = 完整成功（trial 模式）

`wm size 1280x720; wm density 240` → ball frame `[1226,143][1280,232]`（[tb_res.png](tb_res.png)）→ ball(1253,187) → 啟動(1063,186)：

| 時刻 | 證據 | 內容 |
|---|---|---|
| +0s | logcat pid 4220 | `W System.err: java.lang.Exception: Toast callstack! strTip=**腳本開始**`（00:33:00.747，ڙ/.run = toast helper）→ **原版也有 腳本開始 toast** |
| +0s | logcat pid 5206 | `app_process main … com.gamebot.sdk.core.CoreService …/lib/x86_64/libengine.so … 4220 9128`（uid 0）= **core 拉起** |
| +0s | logcat pid 4402 | su grant toast「超級使用者授予了「天堂M助手+」」 |
| +3s | [tb_s5.png](tb_s5.png) | **球變黃星**（ic_floating_running）+ **暫停鍵**出現 = f8947 running |
| +7s | [tb_s6.png](tb_s6.png) | 黃星+暫停鍵持續；底部 toast「**[初始化] 開始**」 |
| 日誌 | [tb_ui3.xml](tb_ui3.xml) | `[00:33:05] [系統] 有效期到：2026-12-16 01:03` ← **trial 30 分鐘窗口**（00:33+30min）；`[00:33:08] [初始化] 開始`／`[00:33:10] 正在加載遊戲數據`／`[00:33:12] 完成`×2／`[00:33:12] [系統] 啟動遊戲`；其後 `[系統] 正在檢查遊戲更新` 每秒 loop（遊戲沒開＝管理循環） |

**設定頁實拍**（[tb_set1.png](tb_set1.png)、[tb_ui2.xml](tb_ui2.xml)）：使用說明 tab 預設選中；**驗證碼輸入框空白**（= trial 模式）；
「一個驗證碼不能多個帳號同時在線」／「留空驗證碼可以免費試用 30 分鐘，每天 3 次」提示完整；助手版本 261209；
綠按鈕 **查看運行日誌** + 回報當前遊戲畫面（請在客服要求時使用）；後方球＝黃星+暫停（bot 仍在跑）。

**結論：original + 空驗證碼 + 可接受解析度 + 試用可用 → 啟動完全成功**（腳本開始 toast + core + 初始化日誌 + 黃星）。
server 給這個 device fingerprint 的 fresh trial → **m4650 走成功路徑**（`有效期到：` log line），**五個失敗出口對話框一個都沒彈**。

---

## 3. 啟動 tap 在 ORIGINAL 上做什麼（summarized）

1. **800×600@270**：解析度 gate → 灰膠囊 toast「只支援解析度 1280x720 DPI 240，請重新設定後再試」→ `mo4203()` 重置 → 其餘全無（§4.4 "silent no-op" 的實物）。
2. **1280×720@240 + trial 可用**：腳本開始 toast → su core（app_process64, port 9128）→ m4650 成功 → `有效期到：<+30min>` log → [初始化] 序列 → [系統] 啟動遊戲 → 檢查遊戲更新 loop；球黃星+暫停鍵。**無 AlertDialog**。
3. **對話框何時出現**（今日未觸發）：m4650 五失敗出口 → `m4385(msg)` → [`mo4230`](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java#L4834) → `m7046` → [`m7055`](jadx-out/sources/p081/AbstractServiceC1721.java#L502-L510)：
   **AlertDialog**：title = `mo4389()` = `R.string.app_name` =「天堂M助手+」；message = code 查表文字或「驗證異常（RESPONSE_FAILED）」；
   `setCancelable(false)`；**單一按鈕 = android.R.string.ok（OK）**；window type 2038（≥26）/2003。
   5558 今日试用未用完 → 無 dialog；2002/2015/2005 需试用耗尽/窗口結束才彈（server-side 計數，prefs §2.3）。

---

## 4. 查看運行日誌（log view）— original 存在 ✓

設定 → 使用說明 tab → 綠按鈕 **查看運行日誌**（`btn_view_log`，[setting_help.xml:84-88](jadx-out/resources/res/layout/setting_help.xml#L84-L88)，handler m4215）→
全螢幕 log overlay：`EditText id/edt_log_history`（newest-first、可卷動）+ 右上綠按鈕 **關閉**。
實拍 [tb_log.png](tb_log.png)（捲到頂）、[tb_log2.png](tb_log2.png)（捲底）；全文 dump [tb_ui3.xml](tb_ui3.xml)：

```
[00:33:47] [系統] 正在檢查遊戲更新      ← …每秒一條，loop 中（遊戲沒開）
[00:33:35] [系統] 開始更新
[00:33:12] [系統] 啟動遊戲
[00:33:12] [初始化] 完成
[00:33:12] [初始化] 完成
[00:33:10] [初始化] 正在加載遊戲數據
[00:33:08] [初始化] 開始
[00:33:05] [系統] 有效期到：2026-12-16 01:03   ← trial 成功行（m4538）
```

→ **log view 在 original 與 cracked 相同存在**（同一 dex 資源；cracked 補丁只動 `ॴ/Խ.smali`）。

---

## 5. Original vs Cracked 對照表

| 情境 | ORIGINAL（5558，本報告實測） | CRACKED（5556，報告 §4/§4.7/§4.8） |
|---|---|---|
| 啟動、無序號、**可接受解析度**、試用可用 | ✅ 完整啟動：腳本開始 toast + core + `有效期到：<+30min>` + 初始化日誌 + 黃星/暫停鍵；無 dialog | ✅ 同左（16:52–18:2x 多輪實測） |
| 啟動、無序號、**800×600@270** | ⛔ 解析度膠囊 toast「只支援解析度 1280x720 DPI 240…」→ mo4203 重置；無 core/logcat（§4.4 "no-op" 實物） | 同 gate（mo4147 未補丁）→ 同膠囊；cracked 實測僅做過 1280×720 |
| 啟動、無序號、**server 回失敗 code**（2002 試用上限／2015 窗口結束／2005 過期…） | ⚠️ m4650 false → **bot 不啟動** + **AlertDialog（天堂M助手+ / code 文字 / 單一 OK / 不可 cancel）** | ✅ bot 照常啟動；**5 個 dialog invoke 已 nop**（smali 284365–284468）；16:57 實測 2002 → 零彈窗 + 腳本開始 |
| **離線** start（airplane 雙關） | ⛔ 靜默 no-op：`sendAuthSync` libcurl throw 穿過 m4650（run() try 外）→ UncaughtExceptionHandler m4177 只寫 ring buffer（prefs §5；補丁未及此處） | ✅ patch 27（sendAuthSync 包 try/catch→true）+ patch 28（heartbeat catch）→ ps=4、無 FATAL（§4.8，00:1x 驗證） |
| **Trial dialog 可見性** | 可見（五失敗出口對話框保留）；今日 5558 未觸發（trial 可用） | 不可見（nop ×5）；僅成功路徑 `有效期到：` 保留 |
| **Log view（查看運行日誌）** | ✅ 存在且正常（edt_log_history + 關閉） | ✅ 同（未補丁路徑） |
| isAuth 迴圈 gate（heartbeat/30min 到期停擺） | 會停（m4508/第二迴圈 `while(!isInterrupted())` 內 isAuth false → 停） | _force true_（patch #6-7）→ 不停 |

---

## 6. Trial 代碼 ↔ 對話框文字（[auth_error_msg.json](jadx-out/resources/res/raw/auth_error_msg.json)）

對話框統一結構：**title「天堂M助手+」＋ message＝下表文字 ＋ 單一 OK ＋ setCancelable(false)**（m7055）。

| code | message（original 彈、cracked nop） | 觸發條件 |
|---|---|---|
| 2002 | 每天試用次數達到上限，請購買後再試。 | server 日計數 3 次用盡（5556 16:57 實測 code） |
| 2015 | 試用時間結束。 | 30 分鐘 trial 窗口結束（5558 今日窗口＝00:33→01:03） |
| 2005 | 驗證碼已過期，請重新購買後再試。 | 有序號但過期 |
| 2008 | 當前在臨時窗口已達上限值 | 臨時窗口上限 |
| 2020 | IP启动次数达到上限 | IP 啟動次數上限 |
| （無 code） | 驗證異常（RESPONSE_FAILED） | m4650 失敗出口 E1/E3/E4/E5 的 `emptyResponse("")` 訊息 |

成功路徑（今日 5558 實走）：**無 dialog**，改彈 log line `[系統] 有效期到：yyyy-MM-dd HH:mm`（= start+30min）。

---

## 7. 十行總結

1. 5558 original v261209 fresh launch 全鏈打通：splash 立即啟動 → notification「運行中」+ 球 → 球選單 → 啟動。
2. **800×600@270 的啟動 no-op 真因 = mo4147 解析度 gate** 的 2 秒灰膠囊「只支援解析度 1280x720 DPI 240，請重新設定後再試」（m4170 自建 overlay，非 Toast）；§4.4 漏看它。
3. 換 1280×720@240 後 original 啟動**完全成功**：腳本開始 toast（logcat Toast callstack 實錘）+ core app_process64 port 9128 + 黃星+暫停鍵。
4. 空驗證碼 = trial：server 簽 30 分鐘窗口 → log `[系統] 有效期到：2026-12-16 01:03` → **m4650 走成功路徑、零 dialog**。
5. Trial 失敗對話框今日未觸發（5558 fingerprint 試用未用盡）；其結構 = AlertDialog title 天堂M助手+ / code 文字 / 單一 OK / 不可 cancel。
6. 2002/2015/2005/2008/2020 ↔ auth_error_msg.json 文字一一對上；cracked 把五出口 dialog invoke nop（2002 實測零彈窗）。
7. **查看運行日誌在 original 存在**：使用說明 tab → btn_view_log → edt_log_history full-screen log（newest-first）+ 關閉；全文含 初始化序列 與 檢查遊戲更新 loop。
8. 操作教訓：球選單 3.5s 自動收合 → ball/啟動 必須同一 adb 序列；LDStore 需 force-stop；ball 座標以 dumpsys window frame 為準。
9. 5558 現況：1280×720@240、bot running（trial 到 01:03）、球黃星；還原 800×600@270 指令見 §0。
10. 對照結論：original = gate 鏈（解析度→版本→plugin→m4650→isAuth）逐道擋；cracked = 只盖 m4650/isAuth/heartbeat 三道，**解析度 gate 兩者共用未補**。