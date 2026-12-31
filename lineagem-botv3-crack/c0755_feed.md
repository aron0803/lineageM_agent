# c0755_feed.md — C0755 plugin feed：m3955／m4667／f4266 gate 鏈之完整餉

> 任務：lead 委派（天堂M助手+ bot class ॴ.Խ = jadx `p015/C0882.java`）。
> 來源（唯讀）：`jadx-out/sources/com/lineagem/botv3/plugin/C0755.java`（1016 行、95 個 plugin API）、`jadx-out/sources/p015/C0882.java`（48769 行）、`jadx-out/sources/p048/C1301.java`（狀態store）、`jadx-out/sources/p095/C2017.java`、`C2012.java`、`C2011.java`、`C2010.java`、`jadx-out/sources/p090/C1801.java`、`jadx-out/sources/com/lineagem/botv3/util/SocketUtils.java`。
> 腳本：`dbg_c0755_strings.py`（m6528 解碼）、`dbg_c0755_calls.py`（95 方法×89 呼叫點→區域映射，輸出 `dbg_c0755_calls_out.txt`）、`dbg_c0755_size.py`（95B 回應尺寸論證）。
> 交叉：`botloop_analysis.md`（gate 鏈 §11 Q1）、`gate_hunt.md`（@lmv3eng 95B 回應 §7）、`plugin_analysis.md`（6444 協定 §3）。

---

## 0. 10-line summary

1. **m3955()**（C0755.java:958，jadx 名 䆺）＝ `SocketUtils.m4273(6444, new C1801(201))` → **cmd id 201**；回應型別 **C2017**（非 C2012；C2017 extends C2012）。C1801＝`{timestamp:int(秒), sign:String(從未赋值→Gson 略), cmd:int}`；`6444` 參數在 Java 端**被丢弃**（m4273 直接忽略，傳輸由 libhelper JNI nativeSendRequest 处理）。
2. m3955 回 **null** 的三條件：回應空字串／Gson parse 失败（m7104 非 JSON 或型別不合）／`m7256()` false（＝C2012.status ≠ **"success"**，解碼自 m6528("IM7+54Nnhw==\n",…)）。
3. **C2017**＝32 欄位角色快照（30 自有＋继承 message/status）：x,y,curHP,maxHP,curMP,maxMP,exp(float),level,mapName,zoneID,**zone**,worldID,serverID,appellationID,equipSet,fishingStage,earthObjectID,recvTimer,duel,self,auto,leaf,targetID,targetType,partyTargetKey,selectID,selectType,masterGroupID,partyInviter,partyInviterServerID。
4. **m4667()**（C0882.java:44885-44933）＝唯一的快照讀取器：呼叫 `C0755.m3955()`（m4667 內唯一 C0755 呼叫）；null → **return false**（全部欄位不更新）；非 null → 赋值 ~32 欄位（f4310=HP%、f4304=MP%、**f4301=worldID**、f4317=Point(x,y)、f4287=mapName…）。
5. **f4266（EnumC1456）**：`m7284()`（**zone==1**）→ **f7258**；`m7288()`（**zone==2**）→ **f7260**；否则 → **f7259**。EnumC1456 為無名三值列舉（f7258/f7259/f7260＝ordinal 0/1/2）；語意由用法決定：**f7258＝in-game（行走 gate 值，~40 處比對）**、f7259＝初始/未知（constructor 預設 @253）、f7260＝zone==2（非行走 gate）。
6. m4667 尾端另讀 UI 記錄：`f4303.m6021/m6023('RootNode>>SceneTypeMain>>Hud_TopMenu_Layout>>Nd_Set>>Nd_Icon_Inventory>>Label_Percentage')` → f4296＝背包百分比（去 '%'）；不影響 gate（兩分支都 return true）。
7. **每 iteration 必要的 C0755 getter（gate 鏈三段）**：① **m3928() cmd 101 → C2010&lt;List&lt;C0729&gt;&gt;**（C1301.m6026@239 每次 m4521 iteration 呼叫＝狀態樹來源；m4626@42056 每 1000ms 轮询决定 exit）② **m3932() cmd 3 → C2011{isReady,recvTimer,scheduleUpdateTimer}**（7 個狀態 case 全部先呼叫：4866/7347/10194/13054/15902/18738/21582/24441/27288＋m4508@3433；戰鬥 case  additionally 需要 isReady==true 且兩 timer <60s）③ **m3955() cmd 201 → C2017**（仅經 m4667，20 個呼叫點；zone==1 → f4266=f7258）。**三者缺一 gate 不开**。
8. **狀態來源新發現**：m4521 的 state 字串＝`f4303.m6026()`，而 **m6026 本身就是 m3928（cmd 101）的函式**：refresh C0729 樹 → ~40 個 UI-path flag 分类 → **戰鬥(818933)＝樹含 `RootNode>>SceneTypeMain`**（C1301:508-509，最後一个检查）；`SceneTypeLoading>>LoadSceneLayout` 存在 → 整块跳過 → null；樹空 → null。**標題(880979) 不在 m6026 的任何回傳裡**（全 jadx-out 只在 C0882:7332 case 本體出現）→「凍在標題」精確地說＝m6026 回 null/舊值、戰鬥分类不成立。
9. **95B AF_UNIX 回应 ≠ m3955 快照**：C2017 滿填 JSON＝488B → base64 652B＝**6.9×95B**（加密流無損壓縮無效，尺寸论證 encoding-independent）；95B 容得下的是 C2011 ready(91B)/C2010 data=[](30B)/C2012 ack-err(20-47B) 等小回应。**週期论證**：1.05s＝m4626 sleep(1000)+overhead 精確吻合，且每週期**單一** connect/req/resp/close（m4684/m4521 iteration 會发 ≥3 個請求 burst：m3928+m3932+m3955）→ 观察到的 1Hz traffic＝**m4626 的連線轮询（cmd 101）**，同一 AF_UNIX @lmv3eng 傳輸、同一 native（nativeSendRequest），但**不是** cmd 201；libhelper 的 auth heartbeat（HTTP/curl、stopHeartbeat）是第三條通道，亦非此。
10. **Verdict（最小解凍集）**：傳輸已活（@lmv3eng 1Hz 有問有答）→ 非傳輸問題。阻塞點在**内容**：第一張牌＝**cmd 101 必須回 status=success 且樹含 `RootNode>>SceneTypeMain`**（否則 m6026→null、m4626 永不 exit、狀態機饿死）；第二＝cmd 3 isReady/timer 新鮮；第三＝**cmd 201 回 C2017 且 zone==1 → f4266=f7258**（行走 gate 的直接來源）。95B 小回应＝plugin 遊戲側讀取管线（libAK hook→UI樹/快照）没产出資料或回錯誤——**修遊戲側資料供给，不是修 socket**。

---

## 1. m3955() — 請求與回應（任務 #1）

**C0755.java:958-965**（jadx renamed 䆺）：

```java
public static p095.C2017 m3955() {
    java.lang.String strM4273 = SocketUtils.m4273(6444, new p090.C1801(201));   // ★ cmd 201
    if (C2074.m7465(strM4273) || (c2017 = (p095.C2017) C1742.m7105(strM4273, p095.C2017.class)) == null
            || !c2017.m7256()) {
        return null;
    }
    return c2017;
}
```

| 項 | 值 | 證據 |
|---|---|---|
| cmd id | **201**（`C1801(201)`） | C0755.java:960 |
| 請求 wrapper | `p090.C1801`＝`{timestamp:int(=now/1000, 默认值), sign:String(ctor 不填→null→Gson 略), cmd:int}` | C1801.java 全文 |
| port 參數 | `6444` **Java 端未使用**（m4273 直接丢棄；~95 個呼叫點全传 6444；實際連線＝libhelper JNI `nativeSendRequest`＝AF_UNIX @lmv3eng，gate_hunt R1/R5） | SocketUtils.java:12-14、plugin_analysis §3.1、gate_hunt §9 |
| 回應型別 | **C2017**（extends C2012）——**非** C2012 | C0755.java:958/961 |
| 成功判定 | `m7256()` ⇔ C2012.`status` == **"success"**（m6528 解碼 "IM7+54Nnhw==\n"） | C2012.java:16-18、dbg_c0755_strings_out.txt |
| null 条件 | 空回应 ∪ parse 失败（m7104 先验 JSON 形；Gson m7907 型別不符抛 → catch → null） ∪ status≠success | C0755.java:961、C1742.java |
| 相似指令 | `C1801(225)`＝m3949（C2010&lt;C0979&gt;）；cmd 201 為 m3955 独有 | C0755.java:898-905 |

**C2017 欄位表**（@InterfaceC2210 注解名；C2017.java 全文 281 行）：

- 继承 C2012：`message`(String)、`status`(String→m7256/m7257)
- 自有 30 欄：`x`(m7263)、`y`(m7292)、`curHP`(m7285)、`maxHP`(m7272)、`curMP`(m7293)、`maxMP`(m7270)、`exp` float(m7264)、`level`(m7283)、`mapName`(m7287)、`zoneID`(m7286)、**`zone`(m7284: ==1 / m7288: ==2)**、`worldID`(m7265)、`serverID`(m7273)、`appellationID`(m7274)、`equipSet`(m7281)、`fishingStage`(m7271)、`earthObjectID`(m7275)、`recvTimer` long(m7277)、`duel`(m7278)、`self`(m7279)、`auto`(m7268)、`leaf`(m7290)、`targetID`(m7276)、`targetType`(m7269)、`partyTargetKey`(m7267)、`selectID`(m7280)、`selectType`(m7282)、`masterGroupID`(m7291)、`partyInviter`(m7266)、`partyInviterServerID`(m7289)

## 2. m4667() — 快照讀取器與 f4266 常量（任務 #2）

**C0882.java:44885-44933**（jadx renamed 㾔）。結構：

```java
public final boolean m4667() {
    p095.C2017 c = C0755.m3955();          // ★ 唯一 C0755 呼叫（@44887）
    if (c == null) return false;           // ★ null → 全冻结（f4266 维持旧值）
    f4292=c.m7277(); f4258=c.m7268(); f4318=c.m7279(); f4308=c.m7273(); f4293=c.m7283();
    f4310=(c.m7285()/c.m7272())*100f;      // HP%
    f4304=(c.m7293()/c.m7270())*100f;      // MP%
    f4276=c.m7264(); f4269=c.m7290(); f4301=c.m7265();   // f4301=worldID（地图 gate 用）
    f4281=c.m7286(); f4295=c.m7278(); f4287=c.m7287();
    if (!f4295) f4278.f5996=false;
    if (c.m7284())      f4266 = EnumC1456.f7258;   // zone==1 → in-game ★行走gate
    else if (c.m7288()) f4266 = EnumC1456.f7260;   // zone==2
    else                f4266 = EnumC1456.f7259;   // 其他/初始
    f4317.x=c.m7263(); f4317.y=c.m7292();           // 座標 Point
    f4264=c.m7280(); f4306=c.m7282(); f4311=c.m7276(); f4261=c.m7269(); f4283=c.m7266();
    f4297=c.m7289(); f4279=c.m7267(); f4274=c.m7281(); f4270=c.m7271(); f4290=c.m7274();
    f4268=c.m7291(); f4265=c.m7275();
    // 尾端：UI 記錄讀取（背包百分比）
    if (f4303.m6021("RootNode>>SceneTypeMain>>Hud_TopMenu_Layout>>Nd_Set>>Nd_Icon_Inventory>>Label_Percentage")
            && (rec = f4303.m6023(同path)) != null) {
        f4296 = m4401(rec.m3702().replace("%", ""));
    }
    return true;
}
```

**f7258/f7259/f7260 常量語意**（EnumC1456.java 僅 `f7258, f7259, f7260` 三值、無名字、無 ctor 引數＝純 ordinal 列舉；語意由用法解出）：

| 常量 | ordinal | 来源条件 | 語意 | 用法證據 |
|---|---|---|---|---|
| **f7258** | 0 | `m7284()`＝**zone==1** | **in-game／世界內**（行走 gate） | ~40 處 `f4266==f7258` 比對：m4684 全部 dispatch 分支（48014-48532）、46935（補給入口）、41992、42993、46935…（botloop §6/§11 同） |
| **f7259** | 1 | else（zone≠1,2） | **初始/未知**（constructor 預設 @253） | 冻结态：m3955 从未成功 → f4266 永停此值 → 所有 gate 失败 |
| **f7260** | 2 | `m7288()`＝**zone==2** | 第二区域（zone==2；botloop 記「f7260＝m7288」） | 無 f7260 比對 hot path（仅赋值）→ 非行走 gate 值 |

**m4667 的 20 個呼叫點**（grep `m4667()`）：m4508@3444（半自動）；m4521 各 case：戰鬥@4873,6279／標題@7349,8765／選服@10196,11612,13056,14472／更新@15904,17303／死亡@18740,20139／排隊@21584,22983／選角@24443,25860,27290,28706；m4605@39601（`while(!isInterrupted() && m4667())`＝迴圈 gate）。**m4684 本體无直接 m4667 呼叫**——它靠 m4521 case 内的 m4667 更新 f4266 後再比對。

**case 内嵌結構差异**：
- 戰鬥 case@4866-4873：`m3932() != null && m3932().m7255()(isReady)` → `now-recvTimer(m7253) < 60000` → `now-scheduleUpdateTimer(m7254) < 60000` → **才** `m4667()`（三層 gate 後）。
- 標題 case@7347-7349：`m3932() != null` → **直接** `m4667()`（無 isReady/timer 檢查）。
- 其餘 case 同標題形（m3932≠null → m4667）。

## 3. 每 iteration 的 C0755 getter 清單（任務 #3）

C0755 共 **95** 個方法；C0882 呼叫其中 **89** 個（完整表＋89 個方法的 cmd/req/ret/kind/呼叫點→區域映射：`dbg_c0755_calls_out.txt`；腳本 `dbg_c0755_calls.py` 可重跑）。型態分類：**GETTER(data)**＝回傳 C20xx/C2010（有資料）；**command(ack bool)**＝回傳 boolean（動作+成功 ack）；local-helper＝m3867（base64 解碼）/m3872/m3931（无 socket）。

**Gate 鏈三段（全部必須成功）**：

| # | getter | cmd | 回應型 | 呼叫位置 | 角色／失败後果 |
|---|---|---|---|---|---|
| ① | **m3928()** | **101** | C2010&lt;List&lt;C0729&gt;&gt;（UI 記錄樹） | **C1301.m6026()@239**（m4521@4832 每 iteration 呼叫）；m4626@42056（1Hz 轮询）；m4508@3454 | 狀態樹 refresh＋狀態分类來源。null → m6026 抛 Exception → m4521 重試 10 次（250ms×10）→ m4505 重啟；m4626 永不 exit → 卡啟動/重啟循环。**戰鬥(818933)＝樹含 `RootNode>>SceneTypeMain`**（C1301:508）；樹空/只有 Loading layout → null |
| ② | **m3932()** | **3** | C2011{isReady, recvTimer, scheduleUpdateTimer} | 7 個狀態 case 全數：4866(戰鬥)/7347(標題)/10194,13054(選服)/15902(更新)/18738(死亡)/21582(排隊)/24441,27288(選角)＋m4508@3433 | case 自动化的外層 ready gate。戰鬥 additionally 需要 isReady==true 且 `now-recvTimer<60s` 且 `now-scheduleUpdateTimer<60s`（否则 m4505 重啟或跳過 automation）；null → 整个 case 的 m4667 分支不跑 |
| ③ | **m3955()** | **201** | **C2017**（32 欄快照） | 仅 via m4667（@44887；20 個 m4667 呼叫點） | **f4266/f4301/f4317/HP%/MP%/mapName… 的唯一來源**。null → m4667 false → f4266 停舊值（初始 f7259）→ 全部 `f4266==f7258` dispatch gate 失败 → 不行走、无掛機 log |

**Gate 打开後（戰鬥 automation 内）每 iteration 還會呼叫的 getter**（非 gate 必要，但存在於 hot path，完整行號見 out 檔）：m3870(cmd 221)、m3873(208)、m3877、m3881、m3882(212)、m3887(213)、m3897、m3898、m3901、m3905(219)、m3908(activated)、m3909(203)、m3921(214)、m3922、m3924、m3925(215)、m3936(216)、m3948、m3949(225)；commands：m3907×3、m3950(7)、m3957(1)、m3959(407)、m3937(404-406)、m3930(403)、m3938、m3944、m3923、m3911、m3926、m3934(405)、m3869(2)、m3871(11)、m3872/m3890(210/222)、m3940、m3935/m3879(402/410 點座標)、m3919、m3931、m3913/m3939(421/422)、m3920/m3946(409/431)、m3910、m3912、m3956(406)、m3958(421)、m3960(411)、m3943、m3947、m3899(445)、m3900(414)、m3902、m3903、m3874/m3875/m3876/m3878/m3880/m3896/m3945(401/411/412/413/425/426/432/437-441)、m3884/m3868/m3914(416/435/436)、m3915、m3885、m3942、m3916、m3894、m3866(433)、m3927(424)、m3895/m3933(-1 full config)、m3918、m3886…

**walk handler 内**（m4535/m4544/m4584/m4588/m4653/m4686 等，46833 前後的 handler 區＋48653+ m4685）：m3935(x,y) 點座標、m4638（點名）等——botloop §5 walk block 模板已覆盖。

## 4. 95B AF_UNIX 回应交叉比對（任務 #4）

gate_hunt.md §7：bot thread 25829 每 ~1.05s `connect(@lmv3eng)` → **115B 請求**（"k1nV3B9neV…"）→ **95B 回應**（"U2rfjhiwr49…"）→ close。

**尺寸论證**（`dbg_c0755_size.py`；Gson 省略 null 欄位、separators 最compact）：

| 候選回應 | JSON | base64 | vs 95B |
|---|---:|---:|---:|
| **C2017 滿填快照（32 欄）** | **488B** | **652B** | **6.86×** ← 不可能 |
| C2017 僅 status | 20B | 28B | 0.29× |
| C2011 ready（cmd 3） | 91B | 124B | 1.31× ← 接近 |
| C2010 data=[]（cmd 101） | 30B | 40B | 0.42× |
| C2010 單节点樹（cmd 101） | 74B | 100B | 1.05× ← 接近 |
| C2012 ack/err | 20-47B | 28-64B | 0.29-0.67× |

- 請求侧：C1801{timestamp,cmd}＝32-34B JSON → 115B wire ⇒ envelope（加密+base64+標頭）≈80B；回应 envelope 未必对称（無 sign/標頭），95B 对应 ~15-90B _payload_——**小回应**无疑。加密流无法靠压缩缩小（encryption destroys redundancy），6.9× 差距無法用任何 encoding 解释。
- **週期论證（决定性）**：1.05s＝m4626 的 `sleep(1000)`+overhead 精確吻合，且每週期**單一** connect→req→resp→close。若 bot 在 m4684/m4521 迴圈，每 iteration 至少发 **3 個請求**（m3928＋m3932＋m3955）形成 burst——觀察到的是平穩 1Hz 單一請求（accept4 每 1.05s 一次、fd 復用）。
- ⇒ **观察到的 1Hz traffic＝m4626 的連線轮询（cmd 101／m3928）**：同一 AF_UNIX @lmv3eng 傳輸、同一 native（libhelper `nativeSendRequest`），**但 cmd 不同於快照**。95B 回应＝小 payload（error/empty/ready 形）→ m3928 的 null 检查（parse/`status=="success"`）失败 → m4626 永不 exit → 600s → m4505 重啟（＝「卡死重啟每 ~10min」）。
- 「@lmv3eng traffic＝heartbeat？」——**部分對**：它是**指令轮询**（request/response 型，非 push）；libhelper 另有真正的 auth heartbeat（HTTP/curl、`AuthService.stopHeartbeat`、FloatingViewService.heartbeat）＝第三條通道（auth server），與此無關。plugin→bot 的 push 通道＝`mo4201(String)`→C1200{type 101-104}（角色事件/log/toast/wake），亦非 1Hz 来源。
- **Caveat**：115B/95B 的 raw payload 未在 repo 内（gate_hunt 的 bot-side capture 原始檔未存）；envelope 對稱性無法從現有證據钉死，但 6.9× 尺寸比與 1.05s 週期比兩条論證独立成立。

## 5. Verdict — 最小解凍變更集（任務 #5）

```
run() → m4684 → while { m4521(true,true)
                          └ f4303.m6026() ── C0755.m3928()  cmd 101 ─→ C0729樹 → 狀態分类
                              │   null → Exception → 10×retry → m4505 重啟
                              ▼
                          switch(state)  case 戰鬥(818933)@4848
                          └ C0755.m3932()  cmd 3 ─→ C2011{isReady,timers}
                              │   null/!isReady/timer旧 → automation 跳過
                              ▼
                          m4667() ── C0755.m3955()  cmd 201 ─→ C2017
                              │   null → return false（f4266 停 f7259）
                              ▼   zone==1 → f4266=f7258 ★
                          m4684 gate: state==戰鬥 ∧ f4285≠null ∧ f4266==f7258
                              ∧ 地图解析 → dispatch → walk handler → 掛機 log
```

**傳輸层（已排除）**：AF_UNIX @lmv3eng 活著（accept 迴圈+1Hz 有問有答）；TCP 6444＝vestigial（port slot=0）；无需任何 socket 变更。

**阻塞點在内容，按鏈序三張牌**：

1. **cmd 101（m3928）＝第一張牌（当前实际阻塞點）**：回應必須 ① parse 成 C2010&lt;List&lt;C0729&gt;&gt; ② `status=="success"` ③ 樹含 `RootNode>>SceneTypeMain`（→戰鬥）。观察到的 95B 小回应＝树空/錯誤 → m4626 永不 exit、m6026 永不回戰鬥、狀態機饿死（m3955 根本不会被呼叫——這解释為什麼 strace 看得到 1Hz 轮询卻看不到大回应）。**修法＝讓 plugin 遊戲側讀取管线（libAK hook→UI 樹）产出資料**；或等價地：bot 侧 patch 让 m4626 的 `m3928()!=null` 条件放寬（但樹空時戰鬥分类仍不成立，故根治在遊戲側）。
2. **cmd 3（m3932）**：isReady==true＋兩 timer <60s（戰鬥 case 的三层 gate）；否则 case automation（含 m4667）不跑。
3. **cmd 201（m3955）＝行走 gate 的直接來源**：C2017 非 null（status=success）且 **zone==1** → f4266=f7258 → m4684 的 ~40 個 `f4266==f7258` dispatch 分支打开。**若問「單一 getter/回应 必须 non-null 才能解凍行走」＝m3955 的 C2017（zone==1），via AF_UNIX @lmv3eng（nativeSendRequest）**；但它上游还有 ①② 兩道門——三張牌全到，gate 才开。

**一句話**：6444/@lmv3eng 傳輸没问题、server 活著；凍結根因＝plugin 遊戲側資料供给没产出（cmd 101 樹空/錯誤 → 狀態機饿死 → cmd 201 快照从未到达 → f4266 停 f7259）。最小解凍＝讓 cmd 101 回帶 `SceneTypeMain` 的成功樹、cmd 3 回 ready、cmd 201 回 zone==1 的 C2017——三者同一 transport、同一 native，只差**回應内容**。

---

## 附錄：證據索引

| 檔案 | 内容 |
|---|---|
| `dbg_c0755_strings.py` / `dbg_c0755_strings_out.txt` | m6528 解碼：status token="success"、戰鬥 token、m6021/m6023 UI path、"%"、loadLibrary="helper" |
| `dbg_c0755_calls.py` / `dbg_c0755_calls_out.txt` | 95 方法全表（cmd/req/ret/kind）＋89 方法呼叫點→22 個區域映射＋gate 鏈总结 |
| `dbg_c0755_size.py` | 请求/回應 JSON 尺寸 vs 115B/95B wire；verdict 輸出 |
| `jadx-out/.../C0755.java:958` | m3955＝cmd 201→C2017 |
| `jadx-out/.../p015/C0882.java:44885` | m4667 全文；:4848-4900 戰鬥 case（m3932→m4667 嵌套）；:7329-7359 標題 case；:42042-42065 m4626；:46833-48607 m4684 |
| `jadx-out/.../p048/C1301.java:237-515` | m6026＝m3928 樹→40 flag 分类；:508-509 戰鬥=`RootNode>>SceneTypeMain`；:514 树空→null |
| `jadx-out/.../p095/C2017.java` | 32 欄位定義＋getter 對照（m7263-m7293） |
| `gate_hunt.md` §7/§9 | 115B/95B、1.05s、@lmv3eng、port=0、verdict R1-R7 |
| `botloop_analysis.md` §3/§11 | m4667 欄位表、gate 鏈 7 步、f4266 語意 |