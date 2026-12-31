# prefs_trial_analysis.md — 天堂M助手+1209（com.lineagem.botv3 v261209）prefs / trial / 排程 / 球 / 離線 gate

產出腳本：[`dbg_pref_common.py`](dbg_pref_common.py)（共用：m6528 XOR-base64 解碼器、C2602 call-site 掃描、layout uniqueKey 解析）＋
[`dbg_pref1_schema.py`](dbg_pref1_schema.py) → [`dbg_pref1_schema.txt`](dbg_pref1_schema.txt)、
[`dbg_pref2_trial.py`](dbg_pref2_trial.py) → [`dbg_pref2_trial.txt`](dbg_pref2_trial.txt)、
[`dbg_pref3_schedule.py`](dbg_pref3_schedule.py) → [`dbg_pref3_schedule.txt`](dbg_pref3_schedule.txt)、
[`dbg_pref4_ball.py`](dbg_pref4_ball.py) → [`dbg_pref4_ball.txt`](dbg_pref4_ball.txt)、
[`dbg_pref5_offline.py`](dbg_pref5_offline.py) → [`dbg_pref5_offline.txt`](dbg_pref5_offline.txt)。
重跑：`python dbg_pref1_schema.py` …（每個 <1s）。交叉引用：[天堂M助手+1209-報告.md](天堂M助手+1209-報告.md)（§1.4/§2/§3/§4/§4.7/§5.5）、[native_analysis.md](native_analysis.md) §2、[string_audit.md](string_audit.md)。

---

## 1. SharedPreferences schema

### 1.1 只有一個 prefs 檔：`PREF_SETTING`

全 dex 只有一個 SharedPreferences 檔名常數：`p136.C2602.f11289 = "PREF_SETTING"`
（[C2602.java:9](jadx-out/sources/p136/C2602.java)；smali 側唯一 `getSharedPreferences` 呼叫點
`smali_out/䄒/Ⲩ.smali:1039`，mode=0、所有寫入 `.commit()` 同步落盤）。C2602 是靜態 facade，
`m9337(Context)` 注入 WeakReference context。

| facade 方法 | 語義 | 型別/默认 |
|---|---|---|
| `m9328(key)` | `contains(key)` | — |
| `m9329(key,z)` | putBoolean | write |
| `m9330(key,z)` | getBoolean | bool，默认=呼叫端給定 |
| `m9331(key)` | getInt | int，默认 **0**（=m9336(key,0)） |
| `m9332(key)` | getString | string，默认 **""** |
| `m9333(key)` | getBoolean | bool，默认 **false** |
| `m9334(key,def)` | getString | string，默认=def |
| `m9335(key,v)` | putString | write |
| `m9336(key,i)` | getInt | int，默认=i |
| `m9338(key,i)` | putInt | write |

Key 本身也是加密字串：所有 key 以 `p067.C1497.m6528(a,b) = UTF8(Base64(a) XOR_cyclic Base64(b))`
儲存於呼叫端（報告 §1.4/§5.3，5,913 sites 100% 解碼）。例如
`m6528("LsEh0jF3Wr2o\n","x2i2Opz…") = "驗證碼"`、`m6528("oisLxS7cGqOSEEbN\n","RKWQ…") = "掛機排程"`。

### 1.2 誰讀、誰寫（935 個 call-site 的結構）

- **讀（886/935）**：`p044/C1244.java`（settings reader；C0882 以 `f4316` 持有，[C0882.java:278](jadx-out/sources/p015/C0882.java)）
  一個巨型 load 方法（~L2200–2800）把所有 key 讀進 f5xxx 欄位；bot thread 啟動時由
  `run()` → `f4316.m5813()` 呼叫（[C0882.java:298](jadx-out/sources/p015/C0882.java)）。
- **寫**：widget 自動存檔三件套 `CheckBoxEx/EditTextEx/SpinnerEx`（key=XML `app:uniqueKey`，
  默认=`app:defaultValue/defaultText/defaultIndex`；如 [EditTextEx.java:26/42](jadx-out/sources/com/gamebot/sdk/view/EditTextEx.java)）；
  「儲存設定」按鈕的 generic dispatch（bool/string/int 分型 putBoolean/putString/putInt，
  [FloatingViewService.java:2417-2425](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java)）；
  列表類 view（RecyclerViewEx/ScheduleListViewEx/SwitchListView/Expandable*ViewEx/ReplenishListView，
  各 1 read + 1 write，key 同样来自 uniqueKey，值為 JSON 字串）。
- **可變 key sites（43 個）**：上列 widget/list 路徑全部用 `getUniqueKey()` 或參數當 key —
  明細見 dbg_pref1_schema.txt「Variable-key sites」節。

### 1.3 Key → 10 個設定頁籤（UI regression 對照）

Tab 註冊順序 = `FloatingViewService.mo4236()` 內 10 個 `m7064(R.string.tab_*, view)`
（[FloatingViewService.java:4988-5485](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java)）；
key→tab 的權威來源 = 各 `setting_*.xml` 的 `app:uniqueKey`（共 **864 個不重复 key**，全部為解密後中文）。

| # | tab（strings.xml） | layout | uniqueKey widgets | 例子（dbg_pref1_schema.txt L11+） |
|---|---|---|---|---|
| 1 | 使用說明 tab_help | setting_help.xml | **1** | `驗證碼`（EditTextEx `edt_serial_number`，defaultText=""）|
| 2 | 全局設定 tab_global | setting_global.xml | **54** | `備份名稱`、`啟動操作`、`自動登入伺服器`、`掛機範圍檢測頻率秒數`(30) |
| 3 | 防衛系統 tab_protect | setting_protect.xml | **147** | 世界首領*、血盟/敵盟逃跑、鎖定裝備組… |
| 4 | 掛機排程 tab_schedule | setting_schedule.xml | **6** | `掛機排程模式`、`掛機排程重置`(false)、`掛機排程重置小時/分鐘`、`掛機排程村莊重置`、**`掛機排程`**（ScheduleListViewEx 列表本體）|
| 5 | 回城補給 tab_replenish | setting_replenish.xml | **6** | 補給紅水/橘水/白水… |
| 6 | 一般掛機 tab_normal | setting_normal.xml | **120** | SELF、掛機反擊、尋路… |
| 7 | 半自動 tab_assist | setting_assist.xml | **116** | 指定怪物技能/武器列表… |
| 8 | 組隊系統 tab_party | setting_party.xml | **50** | 組隊模式、組隊技能… |
| 9 | 切換角色 tab_switch | setting_switch.xml | **16** | 切換角色名單… |
| 10 | 其他設定 tab_other | setting_other.xml | **349** | 活動任務*、怪物圖鑑*、測試頻道… |

**非 tab-layout 的 key（java literal 但不在 10 個 setting_*.xml）**：
- popup/列表 key（各 popup_*.xml 各 1 個：`怪物過濾列表`、`道具過濾列表`、`指定怪物技能列表`、
  `聖物聖靈收集列表`、`變身傭兵派遣列表`、`魔法娃娃探險列表`…）；
- **派生 key**：`掛機排程原地` = `掛機排程` + `原地`（見 §3）；`原地` 本身；`活動試煉副本原地AUTO`；
- 純 java key：`測試頻道`、`職業技能`、`補給恢復經驗`、`記憶體不足重啟遊戲` 等（C1244 讀、其他路徑寫）。

**UI regression 證據（報告 §4，18:2x 實測）**：星星球 → 設定 → 全部 10 頁籤
（使用說明/全局設定/防衛系統/掛機排程/回城補給/一般掛機/半自動/組隊系統/切換角色/其他設定）+
驗證碼輸入框 + 「留空驗證碼可以免費試用 30 分鐘，每天 3 次」提示**完整**；儲存設定後遊戲重載、bot 持續執行。
即 prefs schema 在破解 build 中零損傷（補丁只改 `ॴ/Խ.smali`，未動 prefs 路徑）。

---

## 2. Trial state machine

### 2.1 m4650（= smali `ॴ/Խ.㳪()Z`，[C0882.java:43680-43710](jadx-out/sources/p015/C0882.java)）

```
sendAuthSync("261209",                       <- m6528("6Zn8IR6O\n","26/NEy63…") = 版本/app id
             ApplicationEx.m3584(),          <- 16 字元裝置指紋
             prefs["驗證碼"].toUpperCase())   <- C2602.m9334("驗證碼","")
  ret==0 → getExpireTime() > 0 ?             (native；server 簽發的 epoch seconds)
         → getOnlineData() != null ?         (航點路徑 JSON "x,y;x,y;…")
         → 解析(C1742.m7105→p059.C1353) size>0 ?
             yes → m4538("系統", "有效期到："+fmt(expire*1000,"yyyy-MM-dd HH:mm")) dialogs
                   f4313.putAll(map); mo4392(2500) sleep; return TRUE
  5 個失敗出口（全部 converge 到 :goto_bf）：
    E1 ret==-1（C0882:43684）  E2 ret>0 → f4275.m4490(code) 查表訊息（:43688）
    E3 expireTime<=0（:43692） E4 onlineData==null（:43697） E5 map null/empty（:43701）
    每個出口 → m4385(VerifyResponse.emptyResponse("").getMessage()) = dialog "驗證異常（RESPONSE_FAILED）"
  caller：C0882.run()（bot Thread）:291 `if(!m4650()){ stopHeartbeat; m4394; return; }`
```

dialog 實作：`m4385(String)` = `ڙ/ᡋ;->ܓ(String)`（[AbstractC0849.java:92-94](jadx-out/sources/p007/AbstractC0849.java)，
经 f3719.mo4230 彈 AlertDialog）；`emptyResponse` 解出 `"驗證異常（" + "RESPONSE_FAILED" + "）"`
（[VerifyResponse.java:14-20](jadx-out/sources/com/lineagem/botv3/verification/VerifyResponse.java)）。
錯誤碼查表：`p013.C0878.m4490(int)` 把 `res/raw/auth_error_msg.json` parse 成 HashMap 再 `get(code+"")`
（[C0878.java:68-70](jadx-out/sources/p013/C0878.java)；`R.raw.auth_error_msg = 0x7f100000`）。

### 2.2 auth_error_msg.json codes → handlers（[auth_error_msg.json](jadx-out/resources/res/raw/auth_error_msg.json)，26 codes）

trial 相關：**2002 每天試用次數達到上限**（3/day 用盡）、**2015 試用時間結束**（30 分鐘窗口）、
**2005 驗證碼已過期**、2008 臨時窗口上限、2020 IP启动次数达到上限、2016 免費體驗模式已關閉。
其他：2001 版本過老／2003・2011 驗證碼錯誤／2004 請輸入密碼／2006・2007・2019・2028 被其他設備使用／
2009 密碼錯誤／2010 簽名驗證失敗／2012 token驗證失敗／2013 同設備／2014 卡號還未激活／
2017 數據校驗出錯／2018 請切換驗證模式／3001 伺服器繁忙／3002 心跳token不存在／3003-3005 雲備份表單。
全部 code 的 handler 都是同一條：`m4490(code)` → `m4385(msg)` dialog（m4650 E2、兩個 isAuth 迴圈、
heartbeat 路徑共用）。完整表見 dbg_pref2_trial.txt。

### 2.3 3/day + 30-min：local vs server（[native_analysis.md §2](native_analysis.md)）

- **計數完全在 server**：m4650 內零本地計數/計時；全部 887 個 decoded key 中**沒有任何**試用計數/日期 key。
  「每天 3 次」= server 回 2002；「30 分鐘」= server 回 2015（窗口結束）。
- **本地只存序號**：`PREF_SETTING["驗證碼"]`（setting_help.xml 的 EditTextEx；
  load [EditTextEx.java:26](jadx-out/sources/com/gamebot/sdk/view/EditTextEx.java) `m9334(key,default)`、
  save `:42` `m9335(key,text)`）。留空 = trial 模式。
- **本地執行點 = native heartbeat 快取**：`isAuth()`/`getExpireTime()`/`getErrorCode()` 皆 libhelper native
  （server 回應快取）；`FloatingViewService$C0786` heartbeat false → `System.exit(0)`；3002 = token 也是 server 簽發。
- Runtime 證據（報告 §4，16:57）：當日試用已用盡（server 回 2002）→ 無彈窗（dialog 已 nop）、
  toast「腳本開始」、球變黃 + 暫停鍵 = bot 執行中。

### 2.4 m4650 的 dialog = 哪些 patched-to-nop sites（報告 §3 #1-5/#8-12）

smali_out 現行 `㳪()Z`（[dbg_pref2_trial.txt](dbg_pref2_trial.txt) 實測）：

| patch | 物理編輯 | 位置（smali_out/ॴ/Խ.smali） |
|---|---|---|
| #1-5（五个失敗出口 return false→true） | **單一** `:goto_bf` 後 `const/4 v0, 0x0` → `0x1`（patch_smali.py:56-65/282-284）；五出口 cond_83/cond_8f/cond_9b/cond_a7(-1)/cond_b6 全部 converge 於此 | 方法內 relative line 389（absolute ~284437） |
| #8-12（五个失敗出口對話框靜默） | `invoke-virtual ڙ/ᡋ;->ܓ(String)V`（=m4385）→ `nop` ×5 | absolute **284365 / 284390 / 284415 / 284447 / 284468**（pre-patch 為 284329/284354/284379/284411/284432，見 [m4650.txt](m4650.txt)、[m4650_inv.txt](m4650_inv.txt)） |
| #6-7（isAuth 迴圈 gate） | `invoke-static isAuth + move-result` → `const/4 vX, 0x1` | C0882.java:3404 與 :4783 兩個 `while(!isInterrupted())` 迴圈 |

成功路徑的 `有效期到：` dialog（relative 257 之前的 `ᑥ(String,String)`，absolute 284283）**保留** —
有序號+有網路時仍顯示到期日（報告 §4「完整原始行為」）。

---

## 3. Schedule／掛機 persistence

### 3.1 資料模型

- **一個排程 row = [`C0728`](jadx-out/sources/com/lineagem/botv3/model/C0728.java)**，欄位以
  `@p106.InterfaceC2210("jsonName")` 標註序列化名稱：`enableDuration`(f3363)、`resumeSchedule`(f3364)、
  `durationMinutes`(f3367)、`forceMap`(f3368)、`mapType`(f3369)、`mapName`(f3370)、`finishHour/Minute`(f3371/f3373)、
  `enabled`(f3372)、`finished`(f3374)、`startHour/Minute`(f3375/f3380)、`escapeTime`(f3376, long, -1=无限)、
  **`settings`(f3378) = 內嵌 ScheduleSetting**、`dayOfWeek`(f3379, boolean[7] 全 true)、
  `entryCount`(f3366)、`entryTime`(f3377)、`duration`(f3365)。
- **[`ScheduleSetting`](jadx-out/sources/com/lineagem/botv3/model/ScheduleSetting.java) = 每個 row 的掛機設定明細，150+ 欄位**
  （全部清單+型別+默认值+中文 renames 由 dbg_pref3_schedule.py  dump 到
  [dbg_pref3_schedule.txt](dbg_pref3_schedule.txt)）。任務點名的兩個：
  - `f3315 = 鎖定掛機範圍開關`（boolean，默认 false，L139）— gate；
  - `f3314 = 鎖定掛機範圍距離設定`（int，默认 **30**，L142）— 範圍值。
  兩者由 botloop gate 鏈消費（報告 §4.1/§4.2：原地掛機 + 範圍檢查；`f4285` 指向当前排程項目）。
  其他例：`f3300/f3298/f3299` 路徑掛機開關/模式/超時(30)、`f3297` 路徑掛機坐標 `List<Point>`、
  `f3194/f3193` 定點掛機、`f3253` 禮貌模式(默认 true)、`f3153` 主動怪物優先攻擊(默认 true)、
  `f3262` 組隊模式(默认 true)、釣竿系列 f3307-f3313（f3313 釣竿高級 默认 true）。

### 3.2 序列化（掛機排程 rows → JSON string → PREF_SETTING）

- JSON helper：`p086.C1742` — `m7105(String,Class)` 反序列化、`m7106(Object)` 序列化
  （內建 Gson 2.11.0 於 p057/p105）。
- **Keys**：list key = **`掛機排程`**（`C0728[]` JSON）；current key = **`掛機排程原地`**
  = `掛機排程` + `原地`（suffix literal `m6528("znqznd4v\n","K/Qse…") = "原地"`）— 單一 `C0728` JSON。
- **READ**：[C1244.java:2457-2462](jadx-out/sources/p044/C1244.java)（`掛機排程原地` → C0728；空 → new C0728）
  與 `:2464-2481`（`掛機排程` → C0728[]，逐 row 重設 `m3679(false)/m3672(0)/m3671()/m3665()/m3656()` 後
  填入 `f5547`）。C1244 同時是 §1.2 的全部 886 個讀取的所在地 — **bot start 時一次讀完所有 prefs**。
- **WRITE**：[ScheduleListViewEx.java:50-51](jadx-out/sources/com/lineagem/botv3/view/ScheduleListViewEx.java)
  `m9335(uniqueKey+"原地", m7106(C0941.m4763()))` + `m9335(uniqueKey, m7106(C0941.mo4709()))`；
  uniqueKey f3642 来自 setting_schedule.xml:152-159 的 ScheduleListViewEx `app:uniqueKey="掛機排程"`。
- **深拷貝**：[C0941.java:139](jadx-out/sources/p016/C0941.java) `m7105(m7106(row), C0728.class)`（json round-trip）。
- row 清單内存體：`C0941.f4452`（UI 編輯用）與 `C1244.f5547`（bot 用）都是 `ArrayList<C0728>`。

### 3.3 地图常數表（p062）與 server 覆盖

row 的 `mapName` 經 `C0728.m3634()`/`p062.C1459.m6447(name)` 解析成 `C1459.C1460` 地图物件；
`p062/C1461-C1462`、`C1464`（Point[]/int[] 座標）、`C1465-C1466` 為 companion 常數表。
`sendAuthSync` 的 `getOnlineData()` 带來 server 端航點（ALBINO_WATERFALL_AREA 等）存入 `C0882.f4313`；
離線時 14 個 probe sites 使這些 lookup 落回 p062 預設座標（報告 §3.1）。

---

## 4. Ball icon state machine

### 4.1 Resource id 對映（public.xml 實解，[dbg_pref4_ball.txt](dbg_pref4_ball.txt)）

| 常數 | id | 资源 | 角色 |
|---|---|---|---|
| C0540.f2333 | 0x7f0c00a3 | layout/**view_floating** | 球 overlay 根 |
| C0544.f2346 | 0x7f0901f1 | id/**icon** | 球本體 ImageView（f8954）|
| C0544.f2344 | 0x7f090201 | id/**launchBtn** | 啟動/停止按鈕（f8948）|
| C0544.f2345 | 0x7f090244 | id/**panelLayout** | launchBtn+settingBtn 彈层 |
| C0544.f2347 | 0x7f090249 | id/**pauseBtn** | 暫停/繼續觸控鍵（f8943）|
| C0544.f2348 | 0x7f090278 | id/**settingBtn** | 開設定 overlay（f8949）|
| C0542.f2336 | 0x7f11005c | string/**btn_start**「啟動」 | launchBtn 停止時文字 |
| C0542.f2337 | 0x7f11005d | string/**btn_stop**「停止」 | launchBtn 運行時文字 |
| （drawables） | — | **ic_floating** / **ic_floating_running** / **btn_pause** / **btn_resume** | 球與暫停鍵圖示 |

Icon provider（FloatingViewService overrides）：`mo4227()=ic_floating`（[:4777](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java)，停止）、
`mo4171()=ic_floating_running`（[:3574](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java)，運行=黃星）、
`mo4186()=btn_pause`（[:4009](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java)）、
`mo4165()=btn_resume`（[:3493](jadx-out/sources/com/lineagem/botv3/service/FloatingViewService.java)）。

### 4.2 Driving fields 與狀態移轉（[AbstractServiceC1721.java](jadx-out/sources/p081/AbstractServiceC1721.java)）

Driving fields：**`f8947` = running flag**（setter `m7038(z)` :208-210、getter `m7058()` :541-543）、
`f8941` = paused flag（UI）、`f8945` = panel-open、`f8936` = start timestamp；
bot 側镜像 = `AbstractC0849.f3717`（`m4387(z)` :107-109）。

```
TAP BALL (icon click) → m7052 (:448)：開/關 panelLayout（3.5s 自動收合 m7044/m7040）
TAP launchBtn → m7041 (:255)：f8947 ? m7050() 停止 : mo4259() 啟動

START mo4259 (:598)：
  f8936=now; icon ← mo4171() = ic_floating_running        (:600)
  pauseBtn ← mo4186()=btn_pause + VISIBLE                 (:601-602)
  launchBtn.setText(f2337)=停止                           (:607-610)
  m7038(true) → f8947=true  ← DRIVING FIELD              (:611)
  m7040 關 panel; m7037 殺舊 core; mo4147() 真啟動         (:612-614)
  mo4147 (FVS:3140)：解析度/版本/plugin 檢查 → m7061() su 起 core
                     → new C0882(+UncaughtExceptionHandler m4177) → start()

STOP m7050 (:326) / m4175 (FVS:3623)：
  mo4248 (FVS:6442)：f3521.interrupt() + m7037() 殺 core
  icon ← mo4227() = ic_floating                          (:328)
  launchBtn.setText(f2336)=啟動                          (:329-332)
  收 pauseBtn + f8938；f8941=false；f8936=0              (:333-343)
  m4175 再 m7038(false) → f8947=false；f3521=null

PAUSE/RESUME pauseBtn touch → m7048 (:304)，僅 f8947 時：
  f8941=true  → pauseBtn 圖示=btn_pause，mo4159 → m4387(false) 恢復執行，f8941=false
  f8941=false → pauseBtn 圖示=btn_resume，mo4205 → m4387(true)  暫停，f8941=true
  （圖示顯示「下一步動作」；f3717 為 bot 迴圈讀的暂停 flag）
```

### 4.3 Device 對照（報告 §4/§4.1/§4.2）

停止 = `ic_floating`；運行 = `ic_floating_running`（星星球變黃）+ pauseBtn 出現；按鈕文字 啟動↔停止。
用户说的「icon 變色」= 這兩張 drawable 的差異。原版 APK（emulator-5558, 800×600）start tap =
靜默 no-op（isAuth/trial gate，§4.4）；cracked build 同 tap 直進運行態（patch #2 force isAuth=true 效果鏈）。

---

## 5. The offline-start gate（airplane mode 誰 throw）

**結論：start path 中唯一的 network call = `AuthService.sendAuthSync`（native → libhelper 內靜態 linked
libcurl 7.51.0 POST）；airplane OFFLINE 時它經 JNI **throw**（UnknownHost 类），不是回傳 -1/code。**
完整鏈與行號見 [dbg_pref5_offline.txt](dbg_pref5_offline.txt)：

```
launchBtn tap → m7041 (AbstractServiceC1721:255) → mo4259 (:598) → mo4147() (:614)
  → FloatingViewService.mo4147 (:3140)：解析度/版本/C0539.m2601 plugin 檢查（皆非網路）
  → m7061() su 起 core（非網路）→ new C0882 + UncaughtExceptionHandler(m4177) → start() (:3174)
  → C0882.run() (:287) → m4395() 解析度 gate (:289)
  → m4650() (:291)  ←←← 在 run() 的 try{ 之外（try 自 :296 才開始，只 catch IOException）
      → sendAuthSync(...) (:43682; smali ॴ/Խ.smali:284129)
      → libhelper：JNI_OnLoad→RegisterNatives runtime 名稱池；libcurl 7.51.0 靜態 linked
        （native_analysis.md:35 'CLIENT libcurl 7.51.0'×3、'# Fatal libcurl error'；報告 §5.5）
        auth server URL runtime 組成（無明文，native_analysis.md:120）
      → OFFLINE：DNS/connect 失敗 → throw 穿出 m4650（無 try/catch）→ 穿過 run()（m4650 在 try 外）
      → Thread 死 → UncaughtExceptionHandler m4177 (FVS:3673-3685)：只把 stacktrace 寫進 f3536
        ring buffer（≤1000）— 無 dialog、無 toast、無 crash =「靜默 no-op」
      → 「腳本開始」路徑（m4534(…R.string.msg_start…) e.g. C0882:3399）在 m4650 成功之後才会跑 → 永遠到不了
```

**为什么 cracked build 也挡不住（報告 §4.7）**：patches #1-5（goto_bf return flip）、#6-7（isAuth gates）、
#8-12（五个 dialog nops）**全部位于 sendAuthSync invoke（smali 284129）之後** — 它们改的是「結果」，
盖不到「呼叫本身 throw」。純離線 start 需要再盖一處（future work：把該 call site 包 try/catch 或
force return，例如 Throwable→-1）。

**對照組**：
- 17:18「離線實測」= wifi off + **data on**（仍 online）→ start 成功（報告 §3.1）。
- 22:3x（報告 §4.7）= airplane（雙關）→ ball→啟動 靜默 no-op；airplane off → 同 tap = bot 跑（ps=4）+ game 啟動。
- 原版 APK emulator-5558 800×600（報告 §4.4）：start tap = 靜默 no-op，但成因是 **isAuth/trial gate**
  （無序號 + server 不可達時 m4650 回 false → bot 不啟動）— 與 §5 的 throw 是同一种「看起來」不同因。
- 版本檢查的 network call（`AsyncTaskC2633` → linkapi.gdlmg.net，okhttp，報告 §4.5）**不在** start path，
  離線時安全降級（報告 §4.5：update server 回 261209/update=0）。

---

## 6. 一頁結論

1. Prefs = 單一 `PREF_SETTING` 檔、864 個 uniqueKey（10 tabs：1/54/147/6/6/120/116/50/16/349）+
   派生 key `掛機排程原地`；讀 = C1244 巨型 load（bot start 時）、寫 = widget 自動存檔 + 儲存按鈕 dispatch。
2. Trial = server 判定（2002 每日 3 次、2015 30 分鐘窗口）；本地只存 `驗證碼`；
   m4650 五失敗出口已被 patched（goto_bf flip + 5 dialog nops + 2 isAuth gates）。
3. 掛機排程 = `C0728[]`（內嵌 150+ 欄位 ScheduleSetting，含 f3314 距離=30/f3315 開關）JSON 存於
   keys `掛機排程`/`掛機排程原地`，Gson 2.11.0 round-trip。
4. 球 = `icon`(ic_floating↔ic_floating_running) + `launchBtn`(btn_start↔btn_stop 文字) + `pauseBtn`
   (btn_pause↔btn_resume)；driving field = `f8947`（m7038），bot 側 `f3717`（m4387）。
5. 離線 start gate = `sendAuthSync`（libcurl 靜態 linked）throw 於 m4650、在 run() 的 try 之外 →
   m4177 只寫 log buffer → 靜默 no-op；現有 19 處補丁全在 call 之後，盖不到它。