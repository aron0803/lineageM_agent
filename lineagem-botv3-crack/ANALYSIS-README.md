# 天堂M助手+1209 APK 破解與逆向全索引

`天堂M助手+1209.apk`（`com.lineagem.botv3`，versionName 261209，build 20261209210513）的完整逆向與破解：
三程序架構（helper 主程式 / su+app_process64 core / 注入 `com.gamania.lineagem` 的 libplugin64 插件）、
RC4 K1/K2 雙金鑰資產、Java 層 XOR-base64 字串加密（5,913 call sites）、libhelper.so SHA-256 完整性門禁。
**破解 = 免序號、免 server 驗證、免試用上限/對話框，APK 照常啟動並掛機**：改動在 classes.dex 的 smali
 ＋ libhelper 兩道 native 門（m7177 SHA-256 hash const re-encode + image-word checker p5keyed key @0x6E70C8），
 共 **36 處 smali 編輯**（m4650 驗證門 force-true ×5 出口、2×isAuth 門、5 個試用/驗證對話框 → nop、
 14 個航點探測 probe + helper `㊕` 插入、離線 auth/heartbeat try-catch 包復、㖖 site variant-B save/restore、
 m4402 pass 8 goto 删除无条件 poll m3928、㠇/㠽 pass-12 ×4）**＋ smali 9a-9d**（pass 9 ball overlay：heartbeat exit→nop /
 ball-window guard / onCreate launch prime / BALL3P probe；另 launch private→public——p5keyed 本身 = native fix，
 無 pass 10）**＋ pass 11a/11b 已 ship**（pump fix：pass 11a = m4650 㳪 頂部 fast-true；pass 11b = libhelper v3 =
 resume-gate nop @0x43bbe9 + K7' re-key @0x6E70C8 + m7177 re-encode for sha256(v3)、[`pump_fix.md`](pump_fix.md)）。實測於 **LDPlayer9（Android 9 x86_64 + houdini）
 emulator-5556**：verifier 全過 → 線上/離線（airplane）啟動 → 試用期限/次數/對話框全免 → 設定/序號 UI 回歸 →
  zip/簽名完整 → bot 跨 session 練等（Lv 5→14）→ **pump 33 connects/60s @~1Hz + script-run 6m50s no exit-173
  → populated wire（1675/14621B '[{"child'）+ 第一条 hunt line + 卡死 0（sd4 dispatch gate bypass、報告 §5.48）**。產物 [`天堂M助手+1209_cracked.apk`](天堂M助手+1209_cracked.apk)
 （v1 重簽，`crack.keystore`）。主報告＝[`天堂M助手+1209-報告.md`](天堂M助手+1209-報告.md)（§3 破解改動、§4 實測、§5 各層分析、§6 全解機率、§7 操作守則、§8 使用者 facing 摘要）。

## 產物索引

| 檔案 | 內容 | 關鍵結論（一行） |
|---|---|---|
| [`天堂M助手+1209-報告.md`](天堂M助手+1209-報告.md) | **主報告**：架構 §1–§2、破解 §3、LDPlayer 實測 §4、各層分析摘要 §5、全解機率 §6、操作守則 §7、使用者 facing 摘要 §8 | 三程序架構；36-edit build + pass 11a/11b：pump ~1Hz + 6m50s no-173 ＋ **N5 serializer-drop 收斂（sd4 → populated wire + first hunt line + 卡死 0，§5.48）**；殘留 = run-log canvas freeze + hunt-line 累積（hunt-soak-final）；「像 VMP」＝OLLVM+加密字串表，無 VMP |
| [`native_analysis.md`](native_analysis.md) | AuthService 六個 native 的實作位置、trial 本地/伺服器、core socket 協定 | auth native 全由 libhelper.so 唯一符號 `JNI_OnLoad` runtime 註冊，方法名任何檔案都不是明文 |
| [`plugin_analysis.md`](plugin_analysis.md) | RC4 密鑰／plugin 容器格式／6444 JSON 協定 | K1（資產萬能鑰）+K2（libplugin64 專用）兩把 64-byte key；`libplugin64.bin` 是 raw copy 不走 RC4 |
| [`plugin_init_analysis.md`](plugin_init_analysis.md) | libplugin64.so init / server-start 逆向 | maps ×7 = 7 個 PT_LOAD；字串 scheme = splitmix64 per-byte XOR；server-start = init_array[6]→pthread_create→seg[9] |
| [`botloop_analysis.md`](botloop_analysis.md) | bot 主迴圈／航點尋路／排程狀態機 | run() 三分支；m4521 = 7 case 遊戲狀態機；14 個 㪕 site = 已補丁 probe；hunting gate = f4266==f7258（plugin 快照） |
| [`c0755_feed.md`](c0755_feed.md) | C0755 plugin feed 全鏈：cmd 101/3/201 三 getter → m4667 → f4266 gate 之完整餉 | 第一張牌＝**cmd 101 UI 樹必含 `RootNode>>SceneTypeMain`**（否則 m6026→null、狀態機饿死）；blocker＝**內容非傳輸**（C2017 滿填 652B ≫ 95B；1Hz 95B traffic＝cmd 101 轮询） |
| [`string_audit.md`](string_audit.md) | m6528/m6530 call-site 全量稽核 | 5,913 sites 100% 覆蓋、3,274 unique strings、0 mismatch；Python 獨立重現逐字吻合 |
| [`jadx_smali_map.md`](jadx_smali_map.md) | jadx (mNNNN) ↔ smali (Unicode) 指紋對映（10 錨點版） | 10 個 1:1 錨點：m4650↔㳪、m4640↔㪕、m4547↔ᕎ、m4385↔ܓ 等 |
| [`jadx_smali_map2.md`](jadx_smali_map2.md) | **完整版**跨層對映（1551 類別 section） | 9275/9320 jadx methods = 99.5% matched；残差 = synthetic/bridge accessors |
| [`map_jadx_smali.py`](map_jadx_smali.py) / [`map_jadx_smali2.py`](map_jadx_smali2.py) | 對映表產生腳本（指紋版 / 完整版） | join key = 未混淆呼叫集+回傳型+參數數目+XOR-pair 數 |
| [`ollvm_unflatten.md`](ollvm_unflatten.md) | libplugin64 OLLVM 控制流扁平化解碼 | worker A/B（11/11、9/9 states）+ init wrapper 全解；seg[2] listener 側 22/22；seg[9] = coroutine/thunk VM 非普通碼 |
| [`seg9_vm_analysis.md`](seg9_vm_analysis.md) | seg[9] thunk-VM command programs 解碼 | 1,303 VM units／9 groups；opcode = 11-byte record 仿射解密；opcode→handler = computed-goto；一次 accept-loop iteration 完整重建 |
| [`seg9_handlers.md`](seg9_handlers.md) | seg[9] thunk-VM handler 全解剖：field-decrypt table／endpoint census／twin verdict（+ `seg9_workmap.json`） | **1,303/1,303 units ~99% typed、78/78 stubs 全解**；dispatch hub＝160 slot→stub pairs＋per-group raw T table；**twin g4/g5＝同一程序編譯兩次**（241/241 排程全同、僅編碼異）；g6＝590-unit mega-program |
| [`libload_analysis.md`](libload_analysis.md) | libload_x64/arm64 載入器逆向 | handshake = hook + 檔案副作用（x64 hook NativeBridgeItf loadLibrary、arm64 hook libc `unlink`），無 argv/env/struct；[0x654378] 寫入者 = plugin setter 家族 |
| [`native_auth_analysis.md`](native_auth_analysis.md) | libhelper.so 原生認證層（VVMPIBT3 VM） | 31 個 VM programs；JNI_OnLoad = prog0（763 records、12 方法精確吻合）；heartbeat = prog 0x85de18；試用碼 2002/2015… = server 透傳 |
| [`snr_analysis.md`](snr_analysis.md) | SocketUtils.nativeSendRequest 全鏈識別 + 27042/6444/@lmv3eng 三 transport 真起源 | nativeSendRequest = **prog5（pool 0x780d90，3235 rec）** pure AF_UNIX @"lmv3eng" one-shot（addrlen=10、send strlen、recv 256、115B/95B）；27042 = prog29 packed 0xa2690002 heartbeat 探针（C0786 1Hz，ECONNREFUSED tolerated）；6444 = Java-only 装饰（libhelper 零足跡；§3.3A 修正）；plan table @0x2f88 = 12 natives 全映射 |
| [`inject_analysis.md`](inject_analysis.md) | 三支注入器／五顆 RC4-K1 ELF／注入時序 × 6444 | inject64=LIBINJECT、inject12=RevenyInjector、inject12a=AndKittyInjector；timing race 不能單獨解釋 6444-down |
| [`libengine_analysis.md`](libengine_analysis.md) | libengine.so（core 程序 native 層）全解 | 截圖 = SurfaceControl hidden API；SDK secret = `@gamebotSDK2018`；cmd 110/111 = sendPointerSync；OLLVM 5.0.2 |
| [`prefs_trial_analysis.md`](prefs_trial_analysis.md) | SharedPreferences / trial / 排程 / 球 / 離線 gate | PREF_SETTING 單檔 864 keys 全 XOR-base64；trial 3/day+30min = **server-side**（零本地計數器）；offline gate 鏈 m7041→…→m4650 |
| [`plugin_strings_full.md`](plugin_strings_full.md) + [`plugin_strings_all.txt`](plugin_strings_all.txt) | libplugin64 加密字串子表全量還原（349 列 dump） | 349 子表 = 343 STR + 6 bin；C2017 32/32、C1791 26/26 全 present；舊 pass 漏的 53 條全部補回 |
| [`trial_baseline.md`](trial_baseline.md) | ORIGINAL v261209 啟動/trial/日誌 baseline（emulator-5558） | 800×600 的「啟動 no-op」真因 = **解析度 gate**（非 trial）；換 1280×720@240 → 空驗證碼 trial 成功、零 dialog |
| [`gate_hunt.md`](gate_hunt.md) | 「6444 無 listener」動態證據（strace／/proc／memory probe） | **Verdict：setup 跑了，走 AF_UNIX `@lmv3eng` 分支**；port slot=0 → 6444/27042 = vestigial dead-ends |
| [`variantb_report.md`](variantb_report.md) | 㖖 site variant-B save/restore 補丁實作＋裝置驗證（emulator-5556） | **total edits 31**（baseline 28＋pass-7 ×3）；陷阱＝plain `move-object` 上限 v15 → 必用 `move-object/from16`；實測零 VerifyError、ps=4、bot 運行（黃星＋暫停鍵） |
| [`m4402fix_report.md`](m4402fix_report.md) | patch #32：m4626 mismatch branch 删 goto → 无条件 poll m3928 | **total edits 32**；m3928 每秒被 poll ✓ 但 prog5 零 syscall = remaining blocker；ball frame running [1232,172][1280,311] 但 bubble center 仍 212 |
| [`tree_probe.md`](tree_probe.md) | freeze 三層 breakage 動態＋靜態判定（in-world @lmv3eng probe） | **H3＞H1＞H2＞H4**：N1 m4402 dumpsys DUMP denial（bot 零 polling）＋ N2 prog5 早夭＋ N3 plugin hook 注册失敗（tree count=1）；seedNode @0x2c77b8 存在但零靜態 refs |
| [`prog5_bail.md`](prog5_bail.md) | prog5（nativeSendRequest）zero-socket bail 根因 | **G1 = rec252-261 string gate**（[0x4330b0]&1＝0、全 libhelper 無 writer）先 exit；G2 timestamp gate dormant；**fix pair = 0x7746A9 0xAD→0xA9 + 0x77E461 0x2C→0x21** |
| [`prog5_patch.md`](prog5_patch.md) | libhelper 2-byte gate pair 套用＋SHA-256 integrity gate 發現 | **hidden second gate = ApplicationEx.onCreate 的 libhelper.so SHA-256 blob hash** → re-encode hash const（㓁/Ⲩ.smali:848）→ exit loop 消；@lmv3eng plugin server alive ✓ |
| [`plugin_seed_report.md`](plugin_seed_report.md) | patch #33 lazy-seed trampoline（cave @0x47babc） | 任何 .text byte 改動 = game exit(173) loop（單 dead word 也loop）→ consumer 扫全 .text；pre-patch H1 实锤（count=1、seeded before scene） |
| [`text_sens.md`](text_sens.md) | exit(173) 全模型＋re-home＋v2o bug | consumer = plugin validator/word-checker 扫 L1/L9/L10/phdr；**re-home = 13th PT_LOAD RX @0x723000**；v2o bug = descriptor pair 落 file gap 非 L10；v5b 活 62s 但 dlopen flaky 1/10 |
| [`hunt_final.md`](hunt_final.md) | definitive session 嘗試（build identity + plugin A/B） | v4b build 驗證；plugin load flaky 1/7（trigger timing）；bot blank + death loop = 最後 blocker；tmp-bin provenance = exiting VM instances self-dump |
| [`hunt_soak2.md`](hunt_soak2.md) | bot-survival session（pre-flight + launch trace + payoff） | **libload trigger gap = 量測假象**（zygote64 COW inherit）；**service path 活**（pid 2608 2+min）；173 gate 只在 activity path；**top gap = ball overlay 不 materialize** |
| [`checker_neutral.md`](checker_neutral.md) | image-word checker = SHA-256 stage-2 解剖 + v6 key patch | **checker stage-2 = standard SHA-256**（key-skip 32 zeros、mismatch = exit 173）；**32-byte key patch @0x6EBE50 → v6 load 1/1 resident 6+min zero exit-173**；tree count 0 = gate is bot-side |
| [`ball_overlay.md`](ball_overlay.md) | ball overlay 复活（service path）+ libhelper SHA checker 同型 gate | **root cause = libhelper image-word checker**（p5 patch 在 fold range → verdict 3 → exit 173 on first VM entry）；**p5keyed fix（key @0x6E70C8）+ m7177 re-encode + launch private→public + smali 9a-9d**；dialer 96 connects @1Hz + tree seed 0→1 + 5min soak resident |
| [`bot173.md`](bot173.md) | activity-path exit(173) 診斷 + p5keyed shipping build | activity path stable + ball live + dialer ~1Hz + @lmv3eng persistent through 5min soak（= 当前 installed build） |
| [`hunt_lines.md`](hunt_lines.md) | 终局 session：run-log modal / hunting lines / silent pump | **tree growth >1 未達**（COUNT=1 全窗口）+ log modal canvas 全空 + @lmv3eng connects=0 → 唯一 failing domino = **bot-side pump thread never starts** → patch #35 = pump_fix.md（已產出；pump SOLVED、殘留 = tree-pop）；提醒 modal leave-up rule + ball y per-gen frame 推導 + 3.5min 173 預算 |
| [`sites6_analysis.md`](sites6_analysis.md) | 殘留 6 個 㪕 walk site 终判 + pass 12 reshape | 㠇/㠽 = **YES（重組 probe，pass-12 ×4 edits → 36-edit build）**；㛩/㖖/䊋 = NO；㖖 = pass 7 done；device ×4 runs 零 VerifyError/零 FATAL |
| [`pump_fix.md`](pump_fix.md) | patch #35：pump 双 gate（sendAuthSync block + resume-verdict exit-173）+ libhelper v3 | **pump SOLVED**：pass 11a m4650 fast-true + pass 11b nop/K7'/m7177 re-encode → run-3 lmv3eng 33/60s @1.044–1.053s from pump tid；script-run 6m50s no 173；tree COUNT=1 = 殘留（N5） |
| [`tree_pop.md`](tree_pop.md) | tree-pop agent：scene-root source `[B+0x654aa0]` + cave off-by-one bug（patch #tp2） | COUNT=1 殘留根因＝shipped cave `seedNode(COUNT)`（off-by-one：sentinel+0x10 = COUNT）；tp2 bin/APK 已 build/install；device payoff 收口中（churn） |
| [`soak_master.md`](soak_master.md) | definitive 15-min soak（tp2 build）：pre-flight→boot→in-world→2-min sampling ×8 + t=7 run-log modal + final census + pid-lifetimes | **pump re-confirmed 29/30s @1.034s**（ECONNREFUSED = game NOBASE）；exit-173=0；bot 全 transitions = sibling force-stops；殘留 = plugin-load flaky → tree/hunting-lines/canvas 仍 dead；無 APK switch ⇒ 無 re-soak |
| [`bin_race.md`](bin_race.md) | libplugin64.bin self-dump vs load-source race：mapping＋census＋fix | **race 強形式 DISPROVED**：10-launch census = **10/10 LOADED**（vs 0/17 pre-fix）、12+ gens 零 bin churn（churn 真身 = tree-pop local pushes，非 writer）；writer = plugin VM explicit-exit path（現行 build exit173=0 → dormant）；reader 全圖＝libload `.bin`→RC4-K2→`.so`→loadLibraryExt→remove |
| [`hunt_world.md`](hunt_world.md) | tp3 build in-world session：payoff trio（strace payload/tree probe/run-log modal）+ floating-info parity + soak | **re-seed live in-world**（nested[0] list pointer oscillates、count stable = cmd-101 hot path rebuild）＋ 58×95B empty form/60s（652B=0，首個 payload-size 量測）＋ **左下浮動資訊 widget 存在但純黑**（feed = cmd-101 response content，非 in-memory tree） |
| [`reapply261216.md`](reapply261216.md) | 1209 全 crack port 到 261216 APK（36 edits 全部 shape re-anchor；libhelper/plugin 全 site 重推導） | **261216 chain re-applied in-world 風木村莊**（1.8.69、無 NETWORK_TIMEOUT stall）；bot 33:52 resident / 0 exit-173 / 0 crash；sharedcpp trigger 0/10+ gens（manual tp3 push per drain_fix flow） |
| [`drain_fix.md`](drain_fix.md) | cmd-101 95B empty response 根因（peek walker / worker drainer / scnroot gate）＋ (b′) fix | **95B double-failure**：post-reboot scnroot=0 & queue=0（producer A 死）＋ pre-reboot count=1 仍 95B×24（record 未達 wire）→ **(b′) worker-entry→ret 1-word fix**（1209+261216 雙 trees、各 36B diff）；load matrix 0/≥6 gens pending wrap control |
| [`integrate261216df.md`](integrate261216df.md)（final） | (b′) 整合進 261216 build（ID_DF_WRAP=1）＋ loader-wrap discovery ＋ (b′+) drain staged ＋ device phase | **off-by-one RC4 wrap discovery**（dbg rc4() 洩漏 i=255 vs loader i=j=0 → i-leak wrap 解出 non-ELF garbage）＝load matrix 真因；df_ks.bin 2f86fe33… → df APK `79B67E0A…`；device phase：**tree queue seeded on B**（COUNT=1＋populated RootNode 25 children、~20 probes × 2 gens、mutex free 28/28）但 **wire 恒 95B empty**（57×+57×）→ 殘留＝**serializer/handoff drop**；b′+ drain staged 未激活（COUNT flat ×10） |
| [`crash_census.md`](crash_census.md) | 1209 vs 261216 definitive A/B crash census（N=8 windows × 2 builds、同機/同 houdini/同 session） | **Crash A 8/8 vs B 0/8 ＋ residency 3/8 vs 8/8 ＋ in-world 5/8 vs 8/8 ＋ churn 8/8 vs 0/8 → 使用者假設 SUPPORTED**（1209 注入面 predates game 1.8.69 shapes；1216 changelog「適遊戲版本更新」＝恰為該版本錯配）；houdini flake 拒絕；drain payoff 雙樹仍 95B |
| [`hunt_idle.md`](hunt_idle.md) | running-idle follow-up：掛機排程/掛機點 config vs re-anchored name pool ＋ 10-min run-log modal census | **H1（排程空）/H2（name pool）皆 REFUTED**（排程 1 row 全週 enabled ＋ name pool 5708 sites/3271 uniques 雙樹、diff = 5 version stamps）；**H4 半自動 = saved-pref artifact**（13:45 前屬實但 OFF+restart 仍 0 hunt lines）；**H3 = primary**（95B starved feed；cmd-3 共 serializer → freeze detector C0882:3441/6272 stale → 卡死 spam） |
| [`semi_default.md`](semi_default.md) | 半自動模式（f5860）default origin：code default vs saved pref；patch-vs-document | **CODE DEFAULT = FALSE**（getBoolean(key,false) read path ＋ layout `defaultValue="false"` 雙樹一致）；觀察到的 ON = saved pref → **decision (a)：文件為 official default（opt-in）、不 patch**（patch = no-op） |
| [`serializer_drop.md`](serializer_drop.md) | 95B 恒常 response：serializer I/O probe ＋ gate 考古 ＋ fix builds（sd→sd4）＋ payoff | **DROP POINT = dispatch signature gates**（memcmp w19=0 全 poll → fail blocks → walker never runs = 95B 根因）；probe = 49B `{"message":"Signature failed.","status":"failed"}` ×39/39（cave v1 crash-loop → branchless csel 17-instr fix）→ **sd4 三個 1-word bypass ＝ 現行 installed**（APK `2b4bc978…`/bin `bc0f1cce…`）→ **populated wire（1675/14621/3849/1377B '[{"child'）+ first hunt line（切換掛機點 乾枯的不毛之地）+ 卡死 0 + soak COUNT=1 stable**；count=1 flat = worker-ret drain alternation；殘留 = run-log canvas freeze（hunt-soak-final decider） |
| [`hunt_soak_final.md`](hunt_soak_final.md) | 15-min 累積 soak + frozen-canvas decider（close+reopen ×5） | **PARTIAL unfreeze：feed YES / accumulation NO / movement YES**（掛機時長 00:08:42→00:16:42、coords 32362,33164→32546,33240、zone 風木之城→風木村莊、pixel diff 37-77%）；wire = 24531×256B chunks + mixed、95B absent；frozen canvas = 55@[14:57:24] ×5 opens（writer stall vs event-quiet 待判）；star false-negative = panel dims star |
| [`canvas_probe.md`](canvas_probe.md) | 運行日誌 modal 冻结機制静态+实验判定 | **modal = plain EditText、click-time snapshot by design**（䃐@69386 = addAll(㩳)→reverse→join→setText；open 期间无人 re-populate）；30 threads 無 log/writer = no writer thread to stall；forced transition = [15:23:34] 切換掛機點 within seconds ⇒ writer alive、silence = **EVENT-QUIET**；verdict = VIEW-STALE/cosmetic；optional live-modal hook documented §4 |
| [`hunt_accumulate.md`](hunt_accumulate.md) | writer-stall vs event-quiet discriminator + 累積證據 | **EVENT-QUIET 判定 + accumulation at transition granularity**：model 55→69（HUNT 1→5：切換掛機點 崩塌的雪壁 ×2 + 開始補給 + 補給×5 + 半自動×4）；forced transition = +34 lines（incl. 切換掛機點 崩塌的雪壁 + 尋路）；10-min window 119→147→185（HUNT 14→27、卡死 0）；movement 81% pixel change + 物理地图变更；TQ1/TQ2 = writer healthy ×2 ⇒ **FULL unfreeze holds at transition granularity** |
| [`modal_live.md`](modal_live.md) | live-modal hook（pass 16）+ thread bug + pass 16b 定版 | v1 = bot thread setText → CalledFromWrongThreadException（殺 pump thread）；**v1b = post runnable 到 main looper、UI thread 重跑 populate** → modal 開著 29→50 行不重開；5min soak trend 50×6 + fresh-open 50==50；cycle watch 50→55（HUNT 行）= 累積证据；0 crash；**deploy 定版 = APK D0DB6244…**；小痕跡 = 保存設定掉 modal 一次、modal 開時球 star 被吞 |
| [`soak_final30.md`](soak_final30.md) | 30-min 定版 build（D0DB6244）稳定 soak、六軸採樣 | **DEPLOY-GRADE on all six axes**：bot 單 pid 30min（etime 43:14→01:18:04）+ exit-173 0 + SIGSEGV 0 ×8 + dropbox Δ0；wire populated ×8 + U2rf95 0（sparse 95B = control frames）；累積 99→259 lines（HUNT 2→7、卡死 0 ×9、growth 全 lands on transitions）；**live-modal 開著 +51 lines while open、fresh==canvas 每 census**；movement pixel diff 64% + level 22→26 + gold/loot drift；MemAvail 無 monotonic decline；residuals = view-lifecycle family（open-modal drop ×4/30min 等）+ event-quiet by design |
| [`mini_interp2.md`](mini_interp2.md) | libplugin64 mini-interp windows 解码 + 全解百分比 | **Windows dissolved**（11 windows = ordinary pack/ALU stubs interior；genuine = 22 stubs）；**~98 records 全解**（CSEL machine + flag writes + two-tier XOR fog）；blr = 3 chains × 2 arms（C exercised、A/B reserved）；**seg[9] 100% typed、library-wide 93-96%**（was 85-90%）；sd4 = +0x1C4 shift 全 transfer |
| [`residual_close.md`](residual_close.md) | libplugin64 mini-interp 六項殘余收口（blr chains／yield-N／0x38 schema／SIMD／chains A-B／typed-%） | **六項全 close**：yield N 双法驗證（9 switch clusters **ΣN=1208 精確**＝per-group 15/15/30/241/241/534/30/78/24；g6 N=534 需 dec(+2)∈{0,1,2}）、0x38 descriptor = **Elf64_Phdr**（phdr table @0x720000 + checker block VVMPINT1）、SIMD pack **bit-exact 4/4 vectors**（fmov d13 = seed broadcast）、chains A/B = **fog-only reserved**（C-side callback contract：pool worker/walker/serializer）、**seg[9] 174,474 insns 100% typed / library-wide 93-96%** |
| [`ptr_probe.md`](ptr_probe.md) | item 10（chain-B/C runtime pointer VALUES）收口：frame capture ＋ static reachability | **CLOSED by static reachability + mechanism**：3 probes（top-window ×5／sp-window ×17／full 305MB）0 frames = **VM idle window**（duty 0.1-5% × 1-of-117 threads、倉庫 modal = Java-side activity）；chain B = fog-only reserved-slot contract；chain C = computed-goto **>48-bit VA = runtime callback-table offset**（serializer/walker boundary）；completeness residual = **documented artifacts not opaque**（6 scan-artifact units + 46 unused stubs + 2 reserved chains） |
| [`modal_drop_fix.md`](modal_drop_fix.md) | R1 open-modal drop：window-chain 機制錨定 ＋ pass 17 repair ＋ **R1 CLOSED** | Drop = **panel-window root `䀂` hide/detach**（`ݭ` stale-but-VISIBLE、never dismissed；pass 16b 只 re-populate 不 re-attach）；pass 17 = static flag `Ḃ:Z` + onDestroy capture + onCreate restore + refresh-runnable repair（17a-e）+ tree repair（ㅌ/ጼ.smali 缺檔）；APK **`DFF8BF08…`** installed；**drops 4/30min → 0 over 28.5min**（補給 burst + game relaunch + soak 三 transition classes survive with growth、xf==canvas、VerifyError 0）＝fix shipped 非 accepted-cosmetic |
| [`portable_i2.md`](portable_i2.md) | 部署包可移植性证明 on **emulator-5558**（LDPlayer index 2、从没跑过 cracked 的第二实例） | **PORTABILITY CONFIRMED**：fresh instance（login dialog + 创角）→ 完整 deploy flow → in-world → 10min mini soak **drops 0 ×96 + xf EQUAL + star-tap reachable（pass 18 contract）+ pid monotonic** + §9 驗證清單全過 → deploy 包在任何符合規格机器直接跑 |
| [`r3_star_fix.md`](r3_star_fix.md) | R3 star-swallow 机制錨定 ＋ pass 18 Z-bump ＋ **R3 CLOSED** | 机制 = ball/panel 同 OVERLAY_TYPE 0x7d2 且 ᱞ() ball first/panel second ⇒ panel 全屏 scrim 吞 ball-region touch；(a) FLAG_NOT_TOUCH_MODAL = no-op（window 本就 full-screen）、(b) split rejected、**(c) Z-bump chosen**：18a = 䃐（唯一 VISIBLE writer）内 ball remove+add → ball on top while modal open（16b/17 repair chain 继承）、18b = 㝪 内 panel restore、18c/d = ḃ mirror + sput in 㜴()；APK **`A8BDE373…`** installed 20:06；**star tap opens ball menu while modal open** + Z contract flips on open/close + drops 0 ×41 soak + xf 25==25/26==26 + VerifyError 0；signal discovery = ball views never in uiautomator dumps → menu-expansion = dumpsys ball FRAME WIDTH |
| [`soak_dff8.md`](soak_dff8.md) | 30-min DEPLOY-GRADE soak of the FINAL build（**DFF8BF08** = pass 17）＝soak_final30 的 closing loop | **DEPLOY-GRADE on all six axes + modal axis**：bot 427 單 pid 30min（etime 47:19→01:19:53）+ exit-173 0 + SIGSEGV 0 ×8 + dropbox Δ0 ×8（crashbuf +20 全 wrapper pids）；wire populated ×8 + U2rf95 0；census 75 flat ×8（HUNT 1、卡死 0）= zero-append event-quiet；**modal 開著 30min：47 observations drops 0、xf==canvas EQUAL ×6 marks + fin、出現異常/VerifyError 0**；movement = 3.3% px churn + world-chat advancing（角色 parked = 沒有可用排程 state，coord drift 未 exercised）；MemAvail 2.28→2.34 GB 無 decline；residuals = schedule-exhausted parked state + growth classes 僅 md2/md4 proven + pass17b/c 未 device-fired + **R3 CLOSED pass 18（[`r3_star_fix.md`](r3_star_fix.md)；shipping = `A8BDE373…`）** |
| [`decoded_strings.txt`](decoded_strings.txt) / [`decoded_strings.json`](decoded_strings.json) | Java 層 XOR-base64 解密字串目錄（3,274 條） | unique 3274、badutf8 0；每條含 source files |
| [`helper_strings.txt`](helper_strings.txt) | libhelper.so printable strings dump | 原始字串普查原料（auth 名稱池不在其中 → runtime 構造） |
| [`engine_auth_strings.txt`](engine_auth_strings.txt) | libengine.so runtime-decoded（.datadiv）字串 | x64 973 條 / arm64 靠 RELATIVE relocs；SDK secret 推導的原料 |
| [`probe_liveness.txt`](probe_liveness.txt) | 14 航點 probe 的 register 活躍性分析 | 14/14 全 SAFE（write-first）→ probe 不 clobber 任何 live register |
| [`smali_method_index.md`](smali_method_index.md) | ॴ/Խ（jadx p015.C0882）203 方法索引 | smali 行範圍／指令數／registers／簽名 = 「哪裡可以改」地圖 |
| [`patch_smali.py`](patch_smali.py) | 補丁腳本（可重跑：還原 `.orig` → 套用） | m4650 ×5、isAuth ×2、dialog ×5 nop、14 probes+helper ㊕、offline auth/heartbeat wrap、variant-B pass 7 |
| [`rebuild_apk.py`](rebuild_apk.py) | APK 重建（ZIP surgery） | 保留原資源位元組、換入新 dex、stored entries 4-byte 對齊 |
| [`dbg_*.py`](dbg_audit.py)（+ 對應 `*_out.txt`/`.json`；snr 家族在 [`tools/dbg_snr*.py`](tools/dbg_snr1.py)） | 各輪動態/靜態除錯腳本（audit/ollvm/eng/inj/pref/pstrings/probe/ui/c0755/seg9/tree/snr…） | 每份分析的可重跑證據鏈；輸出檔與腳本同名成對 |
| [`天堂M助手+1209_cracked.apk`](天堂M助手+1209_cracked.apk) | **破解產物**（1242 entries，v1 簽名） | 與原 APK 簽名不同 → 安裝前需先解除安裝舊版 |
| [`天堂M助手_261216_cracked.apk`](天堂M助手_261216_cracked.apk) | **現行 shipping 破解產物**（261216 tree + 全 chain + sd4 + live-modal 16b；md5 D0DB6244…、jar verified） | = deploy\天堂M助手_261216_cracked_sd4.apk 同值；部署指南 = deploy\DEPLOY.md + deploy.ps1 |
| [`crack.keystore`](crack.keystore) | 簽名金鑰 | alias `lineagemcrack`、storepass/keypass `crack1234` |

輔助目錄（非本表產物）：`jadx-out/`（jadx 1.5.7 反編譯）、`smali_out/`（含 `.orig` 備份）、
`native/` + `decrypted/`（原始 .so/.bin 與 RC4 解密後 ELF）、`tmp/`（gate_hunt strace/probe 足跡）。

## 构建链（重跑方式）

```powershell
# 0. 解包（已做）
jadx -d jadx-out <天堂M助手+1209.apk>
java -jar tools\baksmali.jar d classes.dex -o smali_out

# 1. 補丁（還原 .orig → 全額外套用；印出 total edits）
python patch_smali.py

# 2. 組 dex（smali 2.5.2 + tools\*.jar classpath）
java -cp "tools\smali.jar;tools\baksmali.jar;tools\util.jar;tools\guava.jar;tools\jcommander.jar;tools\dexlib2.jar;tools\antlr.jar" `
  org.jf.smali.Main a smali_out -o classes_patched.dex

# 3. 重建 APK（ZIP surgery 換入 classes_patched.dex）
python rebuild_apk.py

# 4. v1 重簽
jarsigner -sigfile CERT -keystore crack.keystore -storepass crack1234 -keypass crack1234 `
  天堂M助手+1209_cracked.apk lineagemcrack

# 5. 安裝（新簽名 → 先 uninstall 舊版）
C:\LDPlayer\LDPlayer9\adb.exe -s emulator-5556 install -r 天堂M助手+1209_cracked.apk
```

注意：smali assemble **不驗型別**——型別衝突只在 device ART verifier 爆（`FATAL VerifyError … [0x2EC]`），
每個新 probe site 都要 device FATAL 驗證（已入流程）；`.catch` 文法必須 `.catch Type; { :t0 .. :t1 } :handler`。
classes.dex 3.3MB → 5.8MB 是 baksmali/smali round-trip 固有膨脹，與補丁無關。

### 261216 chain（同 shape、新 anchors）

```powershell
# 1'. 261216 smali 補丁（shape re-anchor；36 edits 同 1209 數；patcher 自建/還原 .orig＝idempotent）
$env:PYTHONIOENCODING = 'utf-8'    # 必要：cp950 console 下 pass11a print 會 UnicodeEncodeError
python patch_smali_261216.py       # → smali_out_261216（ॴ/Խ → 䉗/ढ 全錨點重推）

# 2'. 組 dex（同 step 2 的 jar classpath）
java -cp "tools\smali.jar;tools\baksmali.jar;tools\util.jar;tools\guava.jar;tools\jcommander.jar;tools\dexlib2.jar;tools\antlr.jar" `
  org.jf.smali.Main a smali_out_261216 -o classes_261216_patched.dex

# 3'. 重建 APK（rebuild_apk_261216.py；ID_DF_WRAP=1 → 換入 df plugin → lineagem_botv3_261216_cracked_df.apk）
python rebuild_apk_261216.py
ID_DF_WRAP=1 python rebuild_apk_261216.py

# 4'/5'. jarsigner v1 重簽 + install（同 step 4/5，keystore/alias 相同）
```

`.orig` 守則：`patch_smali.py`＝還原 `.orig` → 全額外套用（重跑 idempotent）；`patch_smali_261216.py`＝
patcher **自己建立** `.orig` snapshots（main class + `$ᵋ`）且每次 run 還原 → 同為 idempotent。
**PYTHONIOENCODING=utf-8 為兩樹共同需求**（pass11a 的 Unicode print 在 cp950 console 爆
UnicodeEncodeError——write 已完成、exit 1 表面性；utf-8 則乾淨 exit 0）。

## 裝置操作（LDPlayer9 / adb）

- **adb**：`C:\LDPlayer\LDPlayer9\adb.exe`；模擬器休眠時 `C:\LDPlayer\LDPlayer9\ldconsole.exe launch --index 1`。
- **emulator-5556**（instance 1）＝主要測試機，本就 1280×720@240 ✓；**emulator-5558**（instance 2）＝
  original baseline 機，原 800×600@270，trial_baseline 實測後停留 1280×720@240（還原：`wm size 800x600; wm density 270`）。
- **Tap choreography 陷阱**（[`trial_baseline.md`](trial_baseline.md) §0）：
  - splash 有「**立即啟動**」button（800×600 ≈ (400,395)）→ 點完才起 FloatingViewService + 球；
  - **球選單 3.5s 自動收合**（m7044/m7040）→ ball tap 與 啟動 tap 必須在**同一個 adb 呼叫序列**內（sleep 1 間隔），跨 pwsh/ssh call 必落空；
  - **ball y 在 210–245 間浮動**，選單按鈕（啟動/設定）的 y **跟隨球 y** → 座標以 `dumpsys window` 的球 frame 為準，別用固定值
    （800×600：ball≈(773,187)、啟動≈(583,186)、設定≈(683,186)；1280×720@240：ball≈(1253,187)、啟動≈(1063,186)、設定≈(1163,186)）；
  - **LDStore**（com.android.ld.appstore）會蓋在球上吃 touch → 先 `am force-stop com.android.ld.appstore`；
  - 球選單是 surface-drawn，uiautomator 看不到 → 靠 window frame/像素。
- **解析度 gate**（mo4147，两者共用、未補丁）：只接受 1280×720@240 / 960×540@160 / 1920×1080@320 / 2560×1440@480；
  不合 → 灰膠囊「只支援解析度 1280x720 DPI 240…」（m4170 自建 WindowManager TextView，**非 Toast → logcat 無痕**）→ core/bot 不啟動。
- **離線限制**：`svc wifi disable` 會 deadlock adbd（解法 `ldconsole reboot --index 1`）；airplane broadcast 被 shell uid 拒。
  操作鏈：助手「立即啟動」→ 星星球 →「啟動」（toast「腳本開始」+ 黃星 + 暫停鍵）→ 遊戲自身流程進世界；遊戲沒開時 bot 在注入等待迴圈。

## 未結事項

1. **6444 之謎＝已解**：真 transport = **AF_UNIX `@lmv3eng`**，實作＝`nativeSendRequest`＝**prog5**
   （pure AF_UNIX one-shot client，[`snr_analysis.md`](snr_analysis.md)）；bot 每 ~1.05s connect、115B req→95B resp
   ＝**cmd 101 連線轮询**（[`c0755_feed.md`](c0755_feed.md) §9）；struct port slot=0 → TCP 6444/27042 分支從未被選，
   皆 vestigial dead-ends（[`gate_hunt.md`](gate_hunt.md) R1/R2/R5 confirmed）。
2. **Freeze＝三層 breakage（全部已修）**：N1 m4402 dumpsys DUMP denial → **patch #32 fall-through 无条件 poll m3928**；
   N2 prog5 早夭（G1 string gate）→ **libhelper 2-byte pair + SHA-256 hash const re-encode**；
   N3 plugin hook 注册失敗（tree count=1）→ **patch #33 lazy-seed + v6 32-byte key patch @0x6EBE50**
   （checker stage-2 = 標準 SHA-256、key-skip → load 1/1 resident 6+ min、zero exit-173）；libhelper 自己的
   同型 SHA checker → **p5keyed key recompute @0x6E70C8 + m7177 re-encode + launch public + smali 9a-9d → ball alive**；
   全鏈時間線＝報告 §4.14；證據見 [`checker_neutral.md`](checker_neutral.md)＋[`ball_overlay.md`](ball_overlay.md)＋[`bot173.md`](bot173.md)＋[`hunt_lines.md`](hunt_lines.md)。
3. **Pump/transport/tree/residency/wire-content＝全 SOLVED；殘留＝run-log canvas freeze + hunt-line 累積**：pump SOLVED（patch #35 =
   pass 11a + 11b：33 connects/60s @1.04s + 6m50s no-173，[`pump_fix.md`](pump_fix.md)）；tree-pop SOLVED
   （tp2 cave off-by-one → tp3 build；**re-seed liveness in-world 實測** = nested[0] list pointer 振盪、
   count stable（[`tree_pop.md`](tree_pop.md)＋[`hunt_world.md`](hunt_world.md) §3b））；residency SOLVED
   （bot single-pid 24+ min、zero exit-173；終點 = guest reboot 外因，[`hunt_world.md`](hunt_world.md) §5）。
   **殘留** = cmd-101 response 恒 95B empty form（652B never）：[`drain_fix.md`](drain_fix.md) 双 failure
   → (b′) worker-entry→ret 1-word fix（雙 trees）→ [`integrate261216df.md`](integrate261216df.md)（final）
   off-by-one RC4 wrap discovery ＋ device phase：**tree queue seeded on B**（COUNT=1＋populated RootNode
   ~20 probes × 2 gens）但 **wire 恒 95B empty**（57×+57×；census B gen-1 58×）→ 殘留定位 **serializer/handoff
   drop**（walk record 未達 send buffer；seed/drain/worker/wrap 全排除）；[`serializer_drop.md`](serializer_drop.md)
    probe = sent 49B fail-form（w19=0 → cmd switch 未達）→ gate-bypass sd2/sd3/**sd4（三個 1-word bypass、
    現行 installed `2b4bc978…`/bin `bc0f1cce…`）→ populated-wire PAYOFF**：sent lens 1675/14621/3849/1377、
     '[{"child' prefixes ＋ **first hunt line**（`[14:55:13][系統] 切換掛機點 乾枯的不毛之地`）＋ **卡死 0** ＋
     5-min soak COUNT=1 stable（[`serializer_drop.md`](serializer_drop.md) §6；報告 §5.48）；count=1 flat =
     worker-ret drain alternation（populated↔drained-empty）非 stall；卡死 spam = 同根已消（cmd-3 C2011
     isReady 共 serializer → freeze detector C0882:3441/6272 stale → fed）。
     **殘留刷新（docs-sync5）** = canvas freeze 已解（[`hunt_soak_final.md`](hunt_soak_final.md) PARTIAL
     unfreeze → [`hunt_accumulate.md`](hunt_accumulate.md) EVENT-QUIET + accumulation at transition
     granularity → [`modal_live.md`](modal_live.md) pass 16b live-modal → [`soak_final30.md`](soak_final30.md)
     DEPLOY-GRADE 六軸全 YES → [`soak_dff8.md`](soak_dff8.md) 定版 build（DFF8BF08）30-min
     DEPLOY-GRADE 六軸＋modal 軸全 YES）；view-lifecycle family：R1 open-modal drops **CLOSED**
     （[`modal_drop_fix.md`](modal_drop_fix.md) pass 17 shipped、0 drops/28.5min；
     [`soak_dff8.md`](soak_dff8.md) 30min drops 0 ×47 observations）、
    R2（panel-close drop）= self-heals on next append（accepted）；**R3 star-swallowed = CLOSED**（[`r3_star_fix.md`](r3_star_fix.md) pass 18 Z-bump：ball window on top while modal open = star tap opens menu；shipping = `A8BDE373…`）；**(b′+) walker drain-on-read = moot**
    （soak 全程 COUNT=1 + queue sentinel count=1 stable、零 bloat → 激活條件未出現）。
4. **Variant-B probe＝已解**：㖖 site save/restore（v19 暫存＋`move-object/from16`——plain `move-object` 上限 v15）
   已入 [`patch_smali.py`](patch_smali.py) pass 7，**total edits 31**；airplane 實測零 FATAL/VerifyError、ps=4、
   bot 運行（黃星＋暫停鍵）（[`variantb_report.md`](variantb_report.md)）。
5. **libplugin64 全解＝CLOSED**（[`residual_close.md`](residual_close.md) ＋ [`ptr_probe.md`](ptr_probe.md)）：
   mini_interp2 §6 六項殘余全 close——yield-N 双法驗證 **1208=ΣN**、0x38 = **Elf64_Phdr**、SIMD
   **bit-exact 4/4**、chains A/B fog-only reserved、seg[9] handler 全解；item 10（chain-B/C runtime
   values）**CLOSED by static reachability + mechanism**（3 probes 0 frames = VM idle window；chain B =
   reserved-slot contract、chain C = runtime callback-table offset >48-bit VA）；completeness residual =
   **documented artifacts not opaque**（6 scan-artifact units + 46 unused stubs + 2 reserved chains）。
   **Verdict = seg[9] 174,474 insns 100% typed、library-wide 93-96%**；舊 blockers（[`ollvm_unflatten.md`](ollvm_unflatten.md) §4
   ranked (1)-(5)）全數解除；gate_hunt server-state caveat 維持 open（非阻塞）。
6. **exit(173) 模型＋flaky dlopen（已解）**：exit(173) = seg9 VM inline syscall（22 sites）；consumer = plugin validator/word-checker
   扫 L1/L9/L10/phdr（[`text_sens.md`](text_sens.md)）→ **stage-2 = 標準 SHA-256（key-skip）** → v6 32-byte key patch
   → **load 1/1 resident 6+ min、zero exit-173**；13-phdr flaky 隨 v6 消失（12-phdr load 1/1）
   （[`checker_neutral.md`](checker_neutral.md)）；libhelper 同型 checker → p5keyed → **p5keyed_v3（installed**，pass 11b）。
7. **剩餘補丁缺口**：6 個未補丁 㪕 walk site（㛩/㠇/㠽/㱚 gate 太遠；㖖 異源；䊋 base64 座標）＝
   [`botloop_analysis.md`](botloop_analysis.md) §7 的已知殘量。
8. **Learned gotcha＝loader wrap off-by-one**：樹內有兩套 RC4——dbg_df26 `rc4()` 從 KSA 洩漏 i=255
   （首個 PRGA step 用 i=0），loader RC4-K2 明示 i=j=0（首 step i=1）；只有後者的 keystream = ks
   （= v6.bin ⊕ v6.so），每個 shipping generation 皆滿足 `asset ⊕ ks = ELF`。i-leak-wrapped bins
   （tp2.bin a87b1930／df.bin c3a45be0／dfk／dfb）在 loader 下 decode 成 non-ELF garbage → dlopen 失敗
   → libplugin64=0（＝1209 load matrix 0/≥8 的真因，與 ret-word/key content 無關）。**新 wrap 出一顆就過
   loader-rc4 round-trip 檢查**（[`integrate261216df.md`](integrate261216df.md) §2；corrected = df_ks/261216_df_ks）。
9. **Crash A/B census ＋ running-idle ＝ verdict 定讞**：[`crash_census.md`](crash_census.md) — 1209 build
   crash 8/8 windows（~2/min GLThread SIGSEGV、libhoudini backtrace）＋ residency 3/8 ＋ churn 8/8 vs
   261216+df **0/8 ＋ 8/8 ＋ 0/8** → **使用者假設 SUPPORTED**（助手沒更新到 1216 → 注入面 version-mismatch；
   1216 changelog「適遊戲版本更新」＝恰為該錯配）；houdini/memory-flake 解讀拒絕；census 終態 = B installed
   （面板讀 助手版本：261216）。[`hunt_idle.md`](hunt_idle.md) — H1/H2 REFUTED、H4 = saved-pref artifact、
   **H3 primary**（starved feed）；[`semi_default.md`](semi_default.md) — 半自動模式 code default = FALSE
   （read path ＋ layout XML 一致）→ **文件為 official default（opt-in）、不 patch**；裝置現行 = serializer-drop
   gate-bypass 迭代 **sd4**（`2b4bc978…`；MANIFEST §1b）。
10. **Learned gotchas（batch 2）**：(i) **m6528 call-site regex 必覆蓋 pair** = `m65(?:28|30)\(` —
    m6528/m6530 為 XOR-base64 解密雙入口（string_audit 5,913 sites 全量；hunt_idle name-pool 稽核同一 decoder），
    只 match `m6528\(` 會漏計。(ii) **Device state ≠ code default** — 半自動模式 ON 是 saved pref
    （PREF_SETTING.xml 在 /data/data、跨重裝存活），code default ＋ layout defaultValue 皆 false：
    判「official behavior」前先讀 code path（[`semi_default.md`](semi_default.md) lesson）。
    (iii) **Freeze detector = C0882:3441/6272** — cmd-3 C2011 isReady（m3932）gated、與 cmd-101 共用同一
    serializer/send buffer → starved feed 令 timer stale → 卡死 spam ＋ hunt branch never entered
     （與 95B 殘留同根；[`serializer_drop.md`](serializer_drop.md) lead add-on）。
11. **Learned gotchas（batch 3）**：(i) **signature gates = the 95B root** — drop 不在 serializer/send，
     而在 dispatch 端三道 gate 串聯（type check 0x29D0E4 / first gate 0x29D6E0-e4 / signature gate
     0x29D810）：memcmp w19=0 全 poll → fail blocks → walker never runs → wire 恒 95B fail-form。
     教訓：「serializer drop」直覺指向 serialize/send 本身，實測 probe（cave 記錄 sent string）才定位
     drop 在 dispatch（[`serializer_drop.md`](serializer_drop.md) §5）。
     (ii) **cave inline-string fault** — JsonCpp small string（≤22B）inline 存於 pair+1，cave 無條件
     `[x8+0x10]` 載入 → ASCII garbage pointer → fault every poll（crash loop ~10s、SIGILL +
     all-libhoudini backtrace、probe slots never written）；fix = **branchless csel 17-instr**
      （tag bit0 揀 heap ptr vs x8+1）＝恰好填滿 68B zero-run（[`serializer_drop.md`](serializer_drop.md) §3.1）。
12. **Learned gotchas（batch 4）**：(i) **Device-shell traps** — adb exec-out command-length 上限
     **~11.5 KB → rc=255**（[`ptr_probe.md`](ptr_probe.md) dbg_pp_t1：長 script 必須 device-side 批次化，
     one `su -c sh` per sweep）；busybox v1.22.1 **grep 無 `-b`**（首轮 "0 hits" 作廢 → awk index() 代）；
     **mksh printf arg-list overflow ≥64KB regions**（"Argument list too long" 恰吃掉了 stacks 本體 →
     改直接 `dd|od|tr|awk` pipe，170 s full scan 0 errors）。(ii) **VM-idle capture budget** — seg9
     dispatch frame = transient（per-call `sub sp,#0x420`、epilogue 即回收）、117-121 threads 只有
     **1 個**跑 VM、in-dispatch duty ≈ **0.1-5%** → idle window ~2,000 thread-window samples 0 hits 是
     **預期值而非失敗**；raw-value capture 需 VM-active window（accept-pump burst / modal closed 让
     bot loop 跑 protocol，[`ptr_probe.md`](ptr_probe.md) §5）。

---

*同工作區另含前期「大尾3 / libgstd.so × 天堂M 1.8.63」與 AutoUI VMP 破解的分析，見 [`FINDINGS.md`](FINDINGS.md)、
[`docs/`](docs/)、[`captured/`](captured/)；本索引只涵蓋天堂M助手+1209 專案。*
