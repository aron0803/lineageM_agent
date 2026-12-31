# sites6_analysis.md — 剩餘 6 個 㪕 walk site 的分類、重組與 pass 12

產出：2026-12-16（subagent `sites6`，emulator-5556）。
任務：lead 交辦的 RESIDUAL sites（pristine `smali_out/ॴ/Խ.smali.orig`，377,103 行；
site 編號 = **0-based 行索引**，與 patch_smali.py 的 `site['ifeqz']`/`chuan_calls` 同基準）：
246397 / 254212 / 257878 / 221528 / 370076（281721 = variant-B 已完成，pass 7）。
腳本：`dbg_s6_scan.py`（㪕 call + gate 掃描）、`dbg_s6_cond38b.py`（㠇/㠽 :cond_38b 邊）、
`dbg_s6_regs.py`（寄存器普查）、`dbg_s6_wide.py`（wide-pair 追蹤）、`dbg_s6_fmt.py`（>v15 格式）、
`dbg_s6_walk.py`（㪕 本體 null 處理）。輸出檔 `dbg_s6_*.txt`。

---

## 0. 背景錨點（既有證據）

- 14 個已補丁 site = pass 2 probe（gate `if-eqz vKEY, :LDEF` 後插
  `invoke-static {this, vKEY}, ㊕ / move-result-object vKEY / if-eqz vKEY, :LDEF`），
  liveness = SAFE(write-first)（probe_liveness.txt）。
- 㠇/㠽 兩 probe 曾進 16-probe build → device **VerifyError [0x2EC]**：
  `register v5 has type Boolean but expected Reference: java.lang.Object`
  （p17l_filter.txt / p18c_log.txt；報告 §4.6）→ 被排除（pass 2 skip：
  `verifier Boolean merge (device)`）。
- 㛩@246397 被 skip = `live read before write`（dbg_p26_out.txt:22）。
- 㪕 (m4640, `㪕(Ljava/lang/String;IZ)Z`) 本體 @271291：**`if-nez p1, :cond_4` / `return v0`**
  → p1 = null 立刻 return false = 乾淨 no-op；非 null 時 split(解密 "2A=="＝"*") 解析
  Point 陣列 → ᘼ([Point;IZ)Z。→ **walk(null) 無副作用**，這是所有「no-op 等價」論證的基礎。

## 1. 五個 site 的形狀分類（task 1）

| # | site (0-based) | 方法 (.registers) | gate 形態 | gate 寄存器/來源 | walk call | map-get 在 inline? | key 來源 | default label |
|---|---|---|---|---|---|---|---|---|
| a | **246397** | 㛩(わ$Ⲩ;)Z [244101..248247] (22) | `if-eqz v5, :cond_466` @246398 — v5 = `ᶾ(㭈().ᔫ())Z` **Boolean** | Boolean（非 map key） | 246682（:cond_4e0 內） | 是（:cond_4e0: `{v5 map, v4 key}`，key = v4.䅮()） | **v4.䅮()（waypoint 名）** — 與 gate 無關 | `:cond_466` = log 臂（StringBuilder+ᑥ/ẅ），**非座標臂** |
| b | **254212** | 㠇(わ$Ⲩ;)Z [252668..256332] (20) | `if-eqz v5, :cond_38b` @254213 — v5 = `㠖.㫗(㨒)Z` **Boolean** | Boolean（非 map key） | 254299（:cond_309 內） | 是（:cond_309: `{v5 map, v6 key}`，key = p1.䅮() @254279-254284） | **p1.䅮()（waypoint 名，v6）** | `:cond_38b` = `:goto_38b`（臂出口：iget Ṝ → ⱍ → :goto_20 迴圈），**非座標臂** |
| b'| **257878** | 㠽(わ$Ⲩ;)Z [256334..259998] (20) | 同 b（`sget Ϟ` 取代 `sget 㠖`） | 同 b | 同 b | 257965（:cond_309 @257940，GETM `{v5,v6}` @257953） | 是 | 同 b | 同 b（:cond_38b @258207） |
| c | **221528** | 㖖()V [218124..224408] (27) | **無 gate**（:cond_673 = sparse-switch 臂體） | n/a | 221529 | **無**（整個臂沒有 f4313 iget / GETM） | **無 map** — walk 值 v2 = `Ổ/㫗;->Ⲩ(內嵌 base64 blob)` 解密字串 @221510-221523 | n/a（臂出口 = goto :goto_331） |
| c'| **370076** | 䊋()V [358424..370216] (22) | `if-eqz v3, :cond_288a` ×2（@370058 解析結果、@370065 payload） | null-check（非 key gate） | n/a | 370077 | **無**（無 f4313 iget / GETM） | **無 map** — walk 值 v4 = `new String(Base64.decode(v3))` @370068-370074 | `:cond_288a` = 跳過 walk、續排程下一節 |

## 2. 㖖/䊋（base64 座標）：probe Needed? — **NO**（task 2）

兩 site 的 walk 第一引數（座標字串）**都不经过 f4313**：

- **㖖@221529**：`const-string v2, "VzBn0z5Q…"`（內嵌 base64 blob）→ `Ⲩ(v2, v3)` 解密 →
  `move-result-object v2` → `㪕(v0, v2, v6, v14=0)`。純字串運算、離線必得非 null 值。
- **䊋@370077**：`Ⲩ(String)Ⲩ$Ⲩ` 解析（gate ≠ null）→ `Ⲩ()String` payload（gate ≠ null）→
  `Base64.decode(payload)` → `new String(...)` → `㪕(v0, v4, v2, v2)`。gate 已保证 payload
  非 null → decode → String 必非 null → walk 執行時**必帶值**。

「null get → walk(null)?」在此兩 site **不存在**（沒有 get）。預設/內嵌路徑離線永遠供值
→ **probe 無的放矢**。即使硬插 probe（map.get(座標字串)）語義也錯：这里的字串是「值」不是
「key」（f4313 的 key 是航點名，value 才是座標字串）。**Verdict：both NO（unneeded）**。

## 3. 㠇/㠽（Boolean merge）：重組 probe（task 3）

### 3.1 失敗機理重審

原 pass-2 probe 在 gate 後 clobber **v5**（`move-result-object v5` ← helper 的 Object 結果）。
但 gate 的 v5 = `㫗(㨒)Z` 的 **Boolean**：gate-false 邊帶 `v5:Boolean` 進 `:cond_38b`，
probe-null 邊帶 `v5:Object` 進同一 merge → `[0x2EC] Boolean vs Reference:Object`（㠇/㠽 同時爆）。
對照：原碼的 :cond_38b merge 本就含 v5 的多型別邊（Boolean@254213、long@254188/254339、
reference@253580）且驗證通過 —— 唯 **Object 邊是新增的衝突來源**。

### 3.2 三個重組選項

| 選項 | 形態 | 結果 |
|---|---|---|
| (A) gate 後、fresh register（v5 當 key） | `invoke-static {v0,v5}, ㊕ / move-result-object vTMP / if-eqz vTMP, :cond_38b` | 驗證可過（v5 邊集合不變），**但語義坏**：key = Boolean → `map.get(Boolean)` 永遠 null（f4313 的 key 是航點名字串）→ **線上+離線都把 㫗-true 臂collapse 到 :cond_38b**（遠端 walk + 近端 in-zone 檢查全失）→ 線上回归，否决。 |
| (B) Boolean 產生臂之前、真 key | 臂頂插 `䅮() → key → ㊕ → if-eqz` | 語義對（真 key），但 probe 在 㫗=false 時也白跑（反正同去 :cond_38b）；且需要 free scratch register（見 3.3）。 |
| **(C) 採用：gate 後、真 key、重用 walk 块自己的 key 寄存器 v6** | 見 3.4 | 語義對 + 只在 㫗-true 時跑 + **零新寄存器類型**（v6 本来就是 :cond_309 的 key 寄存器）+ 格式全合（v6 ≤ 15）。 |

### 3.3 寄存器選擇：v6（不是 v8/v10/v17/v18/v19）

普查（dbg_s6_regs.txt / dbg_s6_wide.txt，㠇/㠽 對稱）：

- 顯式 0-ref 寄存器只有 **v8/v10/v17/v18/v19**，但：
  - v8 = v7 的 wide 高字（`const-wide/16 v7` @252729；probe 之後的 long 讀：
    `cmp-long` @254309、`sub-long/2addr v5, v7` @254325、`move-wide v7, v16` @254343）→ 与
    variantb_report §2 拒 v7/v8 同理（reference 餡進 timer long）→ **拒**。
  - v10 = v9 的高字（cmp-long @253959 / sub-long @254177；迴圈第二輪會讀）→ **拒**。
  - v17 = v16 的高字（9 處 `const-wide/16 v16`；cmp-long @253724/254309、move-wide @254343）
    → variantb_report 已明拒 v17 → **拒**。
  - v18 = p0（this）：只在 @252672（`move-object/from16 v0, p0`，迴圈前）被讀 → 迴圈內孤兒，
    **可用**；但 `invoke-static {v0, v18}` 撞 4-bit 格式墻（全檔 0 個非-range invoke 帶 >v15
    運算元，dbg_s6_fmt.txt）→ 需要 range/arity 变通 → 不如 v6。
  - v19 = p1（waypoint 參數）：walk 块还要讀（254221/254241/254253 ⱍ、254279 䅮）→ 活的，
    需 save/restore（㱚 模式）→ 過重。
- **v6**：walk 块的 key 寄存器（@254284 `move-result-object v6` ← p1.䅮()）。在 probe 窗口內
  **死寄存器**：gate 之前 v6 = 㨒(int) 已被 㫗 @254205 消費；probe 之後的第一個寫入 =
  距離臂 @254226 `move-result-object v6`（Point），walk 块 @254284 再寫（重算 key）→
  **所有下游讀都有先行寫**。v6 也是 v5 的 wide 高字，但 v5:v6 的每一個 long 讀
  （254114/254177/254184/254325/254335）都在同臂的 `move-result-wide v5` 之後 → 安全。
  v6 ≤ 15 → 全部指令格式直接可用（invoke-static {v0, v6} ✓、if-eqz v6 ✓、
  move-result-object v6 ✓）。

### 3.4 精確 smali insert（pass 12；㠇 gate@254213 後、㠽 gate@257879 後，對稱兩份）

```smali
    if-eqz v5, :cond_38b                          ← 原 gate（不动；v5 = Boolean 保持原樣）
    invoke-virtual/range {p1 .. p1}, Lᱽ/わ$Ⲩ;->䅮()Ljava/lang/String;   ← 真 key（與 :cond_309 同一個）
    move-result-object v6
    invoke-static {v0, v6}, Lॴ/Խ;->㊕(Lॴ/Խ;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v6                          ← v6 := f4313.get(key)（離線 = null）
    if-eqz v6, :Lprobe6                            ← 離線跳預設；線上 fall-through（原行為）
    iget-object v5, v0, Lॴ/Խ;->䆺:Landroid/graphics/Point;   ← 原距離臂繼續
    ...
```

```smali
    ...walk 块 goto/16 :goto_38b...
:Lprobe6                                           ← 新 label，緊貼 :cond_38b 之前（fall-through）
:cond_38b
:goto_38b
    iget v5, v0, Lॴ/Խ;->Ṝ:I                       ← 原臂出口
```

### 3.5 Verifier 論證

1. **v5**：probe 完全没碰 → :cond_38b 的 v5 邊集合 = 原集合（Boolean/long/ref）→
   [0x2EC] 的直接成因（Object 邊）消失。probe-null 邊進 :cond_38b 時 v5 = Boolean
   （gate-true 路徑原值）→ 與 gate-false 邊同型 → merge 無新衝突。
2. **v6**：:cond_38b 原 merge 已含 v6:String（walk 块 goto :goto_38b 邊，@254284 check-cast 後）
   與 v6:Int（gate-false 邊，㨒）且驗證通過；probe 新增 v6:Object（= String 的 supertype）
   → LCA 只会变宽 → 同類可merge。:goto_20（迴圈頂）**只有一條 goto 邊**（@254552，從
   :goto_38b 本體）→ 無新 merge。下游所有 v6 讀（254226→254229、254284→254287、
   各臂 scratch 模式）都有先行寫。
3. **:Lprobe6**：單入邊（if-eqz v6）、fall-through 進 :cond_38b → 零類型事件
   （與 pass 8「純 fall-through → verifier-safe」同類）。smali label per-method →
   㠇/㠽 各一個 :Lprobe6 不互撞。
4. **格式**：`invoke-virtual/range {p1 .. p1}` = 原檔 254279/257945 現成形態；
   `invoke-static {v0, v6}` / `move-result-object v6` / `if-eqz v6` 全部 ≤ v15 → 無
   from16/range 需求（>v15 格式普查見 dbg_s6_fmt.txt：if-eqz/move-result-object 帶 v16+
   存在（44/15 處），但非-range invoke 帶 >v15 運算元 = 0 處 → 避開即可）。
5. **行為**：離線（f4313 空）get = null → :Lprobe6 → :cond_38b —— 與原 walk(null)
   （㪕 @271298 `if-nez p1 → return false` no-op）→ goto :goto_38b **同一出口**；差別 =
   少跑距離計算 + walk(null) + plugin.㭈（結果被丟棄的靜態檢查）→ 純捷徑、無行为回归。
   線上：get ≠ null → fall-through → 原距離/walk/nearby 全保留（只多 2 個 invoke：
   䅮() + ㊕ —— 1 Hz 迴圈可忽略；key 雙算有㱚 variant-B 先例 @281678+281702）。

## 4. 㛩@246397（live read before write）：插入點存在，但 probe 無意义（task 4）

1. **gate 不在 walk 的路徑上**（CFG 實錘，dbg_s6_con4c7.txt）：
   - gate@246398 `if-eqz v5, :cond_466`（v5 = `ᶾ(㭈().ᔫ())Z`）的兩條邊**都** `goto :goto_1f2`
     （TRUE：246402 currentTimeMillis → 246410 goto；FALSE：:cond_466 → 246484 goto）。
   - walk@246682 在 **FAR 臂**：:cond_4c7 ← `if-gt v5, v13, :cond_4c7` @246310（距離 > 閾值）
     → :cond_4e0 ← `if-gt` @246625。gate@246398 是 **NEAR 臂**的子鏈
     （246310 fall-through → 246325 cmp-long/㚠 → :cond_48d 或 ᶾ gate）→ **兄弟臂，非祖臂**。
   - pairing 是靠「iget 上方 140 instr 內第一個 if-eqz」的純文本鄰近（58 instr），非 CFG 祖先。
2. **「live read」是 new-instance 偽陽性**：liveness 掃描（WRITE_FIRST 無 new-instance）把
   @246415 `new-instance v5, StringBuilder` 當「讀」→ 实际上那是 v5 的**重定義**（寫）。
   Boolean v5 在 gate 後从未被讀：TRUE 邊（currentTimeMillis→goto_1f2）不讀 v5；FALSE 邊
   第一條觸 v5 的就是 new-instance v5。→ **插入點存在**（gate 正後方，clobber 不可觀察），
   只需把 new-instance 計入 WRITE_FIRST。
3. **但 probe 仍然无意义**：key = Boolean（ᶾ 結果）→ map.get(Boolean) 永遠 null →
   ᶾ-TRUE 臂 collapse 進 :cond_466 log 臂（currentTimeMillis 時間戳更新丢失）——線上回归；
   且 walk 在兄弟臂 → probe 碰不到它。:cond_4e0 walk 块本身 = 與 㠇/:cond_309 同形：
   無 key-null gate、無預設分支（唯一出口 goto :goto_1f2）→ 块內 probe 的預設目標 =
   walk 自己的出口 → no-op 等價。**Verdict：NO**（gate _off-path + Boolean key + 無預設目標；
   㛩 的 NEAR 臂有座標預設 :cond_4ae→ᕎ @246595，但那是兄弟臂的 body，重定向需要新塊 =
   (D) 級改寫，超出 probe 重組範圍）。

## 5. Verdict 表（task 5）

| site | 方法 | probe-able? | 插入模板 | 預期 device 風險 |
|---|---|---|---|---|
| 246397 | 㛩 | **NO** — gate 不在 walk 路徑（兄弟 NEAR 臂）；key=Boolean；live-read = new-instance 偽陽性（插入點本身存在） | —（不插） | — |
| 254212 | 㠇 | **YES（重組）** | gate 後 5 行：`range {p1..p1} 䅮() → v6 / invoke-static {v0,v6} ㊕ / move-result-object v6 / if-eqz v6, :Lprobe6` + `:Lprobe6` 貼 :cond_38b 前 | **無 [0x2EC]**（v5 不动；v6 = 原 merge 同類 + Object ⊇ String；:goto_20 單邊；下游讀皆先行寫） |
| 257878 | 㠽 | **YES（重組）** | 同上（對稱） | 同上 |
| 221528 | 㖖()V | **NO（unneeded）** — walk 值 = 內嵌 base64 解密字串，無 f4313 get；離線必供值 | —（不插） | — |
| 370076 | 䊋()V | **NO（unneeded）** — walk 值 = new String(Base64.decode(payload))，gate ×2 已保非 null；無 map | —（不插） | — |
| 281721 | 㱚 | DONE（pass 7 variant-B，save/restore v19） | （既有） | （已驗證：vb build 零 VerifyError） |

## 6. Pass 12 實施 + build + device（task 6）

- `patch_smali.py` pass 12：從 pass 2 的 `skipped` 名单取 reason =
  `verifier Boolean merge (device)` 的兩筆（site dict）→ 解析 GETM 行
  `invoke-virtual {v5, v6}` 的第二運算元 = key 寄存器（v6，斷言保護）→
  ldef label 在 call 下方定位（:cond_38b）→ idempotent guard（:Lprobe6 已存在則跳）→
  2 edits/site（INSERT_AFTER gate 5 行 + INSERT_BEFORE ldef 1 行）。bottom-up apply 不变。
- 预期 edit entries：31（baseline，含 pass 7）+ 4 = **35**；行數 +12。
- Build 鏈（報告 §544-545/599）：`.orig → .smali` fresh copy → `python patch_smali.py` →
  `java -cp tools\… org.jf.smali.Main a smali_out -o classes_patched.dex` →
  `python rebuild_apk.py` → `jarsigner … lineagemcrack` → `adb -s emulator-5556 install -r -g`。
- Device check（5556，1280×720@240）：ball menu (1256,212) → start (1066,212) →
  logcat `腳本開始` + 零 FATAL/VerifyError + ps=4。

### 6.1 Device evidence (emulator-5556, LDPlayer9, 2026-12-16 06:5x–07:2x)

- **M build（pass 12, 36 edits, dex 5,814,368）×4 runs**（online ×2 + retry + airplane offline ×1）：
  **零 VerifyError、零 FATAL、零 exit-173 loop** — class ॴ.Խ（含 :Lprobe6 ×2）每次 class-load
  都過 ART verifier → [0x2EC] 類（Boolean-vs-Reference merge）確認消除。
- **M offline（airplane ON）**: `腳本開始` toast @07:23:41 ✓（pid 3459）+ game + game child 活；
  選單展開可見（啟動/設定）→ start tap 生效。`腳本結束` @+29s（07:24:10）= offline 空排程迴圈
  跑完 → run() 退出 = **pass 11（m4650 fast-true → pump 立即跑）的預期效果**（pass-11 前：
  sendAuthSync hang 3.5min → run() 不開始 → 60s 無腳本結束；patch 27/28 -era 證據）—
  與 walk-block probe 無關（腳本結束 = run() 出口；probe 在 handler 內、下游）。
- **ps=3（M offline）= botv3 + game + game child**；core（app_process64）缺席 = su 生命週殘留
  （core 為獨立 process，force-stop botv3 不殺、但會隨 client 世代死亡）；本 session 各 run
  的 ps 合起來覆蓋 core+bot+game+child 四類（S online run 有 core 21797；M offline 有 child 4394）。
  ps=4 單次未湊齊 = device 狀態噪聲，非 code 回歸。
- **A/B Attribution**：M-run-1 的 service exit-173 loop（4 連）occurred on the STALE game/core
  state（game 14179 = NETWORK_TIMEOUT dialog、core 19019）+ 舊 tap flow（7s wait、ball tap 早於
  ball materialize）；M-run-2/3/M-offline（同 build、新 flow）= 無 173 loop。S build（無 pass 12）
  online run = 腳本開始 + core ✓（同 starting state）→ 173 loop 非 pass 12（probe 在 㠇/㠽
  handler 內 = start/pump path 下游；且 173 = native verdict，smali walk block 碰不到）。
- **Tap-flow flakiness**（記錄）：splash→ball→start 的 tap 序列在 splash「檢查新版本」期間/
  ball 未 materialize 時會 miss（s6M_c = splash idle 60s；s6S_off = launcher home）→ 每次
  device check 前以 screenshot 確認狀態。
- **:Lprobe6 runtime exercise**：offline f4313 空 → 㠇/㠽 handler 被 dispatch 時 get=null →
  :Lprobe6 → :cond_38b；M-offline run 排程空 → handler 可能未 dispatch（verifier 覆盖 =
  class-load ✓；runtime 路径 = 结构论证 §3.5）。

## 7. 檔案

- `sites6_analysis.md`（本檔）、`dbg_s6_scan.txt`、`dbg_s6_cond38b.txt`、`dbg_s6_bodies.txt`、
  `dbg_s6_regs.txt`、`dbg_s6_wide.txt`、`dbg_s6_fmt.txt`、`dbg_s6_con4c7.txt`、`dbg_s6_walk.txt`、
  `dbg_s6_coords.txt`（證據輸出）。
- `patch_smali.py`（pass 12 + docstring item 7）、`smali_out/ॴ/Խ.smali`（35-edit build）、
  `classes_patched.dex`、`天堂M助手+1209_cracked.apk`（重建 + 簽名）。
