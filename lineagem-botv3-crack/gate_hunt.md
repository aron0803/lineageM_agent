# gate_hunt.md — libplugin64「6444 無 listener」之動態證據（strace／/proc sampling／memory probe）

- **日期**：2026-12-16（emulator-5556，LDPlayer9 x86_64，houdini v3；device 侧工具：`/system/bin/strace`、`/system/xbin/busybox dd` 讀 `/proc/PID/mem`、`/proc` 取樣）
- **任務**：為「libplugin64.so mapped ×7 但 TCP 6444 永不 listen」補動態證據，裁决候選 ④（teardown 置 null 未重建）vs ⑤（setup 沒跑／thread 早夭）。
- **交叉檔案**：`plugin_init_analysis.md`、`libload_analysis.md`、`ollvm_unflatten.md`、`seg9_vm_analysis.md`。腳本與原始輸出見 `tmp/`（§10）。

---

## 0. 10-line summary（lead 索取）

1. **環境/instance 生態**：bot 管理循環會把 force-stop 後的**第一個** instance 在 **+14~16s SIGKILL** 再重啟第二個（第二個存活數分鐘）；strace 掛在 boot 期會拖慢啟動、把 plugin 載入推到 kill 之後。本轮observe：25895→29318→29438→30586→7425→7892→9699/9798/9823/9924/9997→12129→12886→13321。**plugin base 恆為 0x0c3b0000、maps ×7 "(deleted)"**（libplugin64.bin 7,472,064B @00:11；.so 寫出後即 remove）。
2. **Steady-state strace（25s，96,706 行）**：`socket/bind/listen/clone/exit_group = 0/0/0/0/0`；唯一 accept4 = **unix socket 迴圈**（fd 61→inode 339678，~1.05s 一accept、fd 复用）→ plugin 的 TCP 路徑完全 dormant。
3. **真正的 server = AF_UNIX `@lmv3eng`**：plugin 簽章字串 `lmv3eng`（plugin_init_analysis §3.4）就是 abstract unix socket 名；**bot 25574 thread 25829 每 ~1.05s `connect(@"lmv3eng")`**（115B 請求→95B 回應→close）——server 活著且在服務。accept 迴圈簽名 `accept4(fd, NULL, NULL, 0)` 與靜態 accept wrapper 0x2eabf8（`accept([struct+0x38],NULL,NULL)`）逐字吻合。
4. **Server struct 解碼（決定性）**：`[+0x654378]` 在**全部 6 個 instance 非零**（29438=0x7638754AAF40、30586=0x76388BF58340、7892=0x763874B79580、9997=0x763874F38AC0、13321=dec 129984851532928…）。struct 內容：`[+0]=0`（**port slot = 0，6444 從未填入**）、`[+4]=10`（backlog ✓）、`[+0x20]=0x0E`＝**SSO tag（7<<1）+ `[+0x21]="lmv3eng"`**（tagged config = std::string "lmv3eng"，len 7 < 0x6c → 0x2ea3e8 gate → **AF_UNIX 分支**）、`[+0x38]=live listen fd`（61/55… ✓ = /proc/net/unix 的 @lmv3eng inode）、`[+0xB8]="D_TEXT"`（VM tag）＋ "TextBMFont" 等 UI/VM 字串。
5. **④ 被駁斥**：[0x654378] 每個 instance 都非空、struct 持 live fd → setter 家族（0x4695e4..0x469710，state=2 gate）**跑了且注册成功**；無「teardown 置 null 未重建」的殘留 null 型態。
6. **⑤ 被駁斥**：service/connector threads **生在 inject window 且不死**——未named native threads（comm "amania.lineagem"）birth：30586/30792=**+7.82s**；13321/13473=**+8.01s**、13498+13499=**+9.31s**、13502+13504=**+9.36s**（＝init[6] service thread + 0x2a654c/0x2a70f0/0x3eab08 connector 家族）；9997/10179=**+11.32s**（accept thread）。60s /proc 取樣（2s×30）：106 threads 平穩、只有 2 個Transient AsyncTask 死亡、**0 個 plugin thread 死亡**；25s strace `exit_group=0`。
7. **init_array 有跑**：once[0x654c00]=1、armcap[0x654da4]=1、arch gate[0x6580e0/e8]=0（ro.arch≠exynos9810 — x86/houdini 下预期）— 全部 6 instance 一致。
8. **bind() syscall 未被直接捕捉**（capture 限制）：setup 完成於最早可用 attach 前 ~0.5-1s（PTRACE_SEIZE EPERM window +2~9s 不定 + boot 速度 + bot +14s kill）；但 **struct[+0x38]=live fd + /proc/net/unix 具名 socket + accept 迴圈在跑** ＝ socket+bind+listen 的鐵證。
9. **旁證**：logcat＝houdini `Fatal error 0x0180021e` ＋ AndHook `mmap failed errno=22` ×14（transient houdini worker，bridge 髒但非致命）；**libAK_arm64.so ×3 + libAKx64.so ×3 在 maps**（runtime dlopen 成功——舊假說③的檔存在且載入）；libnb itf **version 3**（libload_x64 → itf+0x70 分支）；libhelper **不在 game process**（client 側在 bot）；child process（"Thread-17" fork、1 thread、收 parent SIGCONT/0.5s）继承 maps ×7 + listener fd（COW），accept 在主 process。
10. **Verdict**：非④非⑤——**「setup 跑了，走 AF_UNIX @lmv3eng 分支」**：tagged config＝SSO 字串（len 7 < 0x6c）选中 unix 路徑；**TCP/6444 分支從未被選、且 port slot=0**（6444 從未由 config/handshake/VM 填入；libload 不傳參——libload_analysis §4.1）→ 6444 無 listener 是**vestigial 路徑**（libhelper 的 6444 dial 邏輯、bot 另一 thread 的 **27042 dial→ECONNREFUSED** 皆 dead-end；live transport＝unix @lmv3eng 1Hz JSON）。bot 的快照流程一直走 @lmv3eng。

---

## 1. 方法與環境

| 項 | 值 |
|---|---|
| device | emulator-5556（LDPlayer9 x86_64；houdini v3；`libnb` "Found /system/lib64/libhoudini.so version 3"） |
| strace | `/system/bin/strace`（busybox 備援存在）；`-f -tt -e trace=socket,bind,listen,accept4,clone,exit_group` |
| memory probe | `busybox dd if=/proc/PID/mem bs=1 skip=... | od`（base=0x0c3b0000＝第一條 libplugin64 map、file off 0 ↔ vaddr 0） |
| 取樣 | `/proc/PID/task/*/{comm,stat}` 每 2s ×30（stat state=field 3、starttime=field 22，`cut -d')' -f2` 避 comm 含空格） |
| 进程生态 | game＝u0_a60（main + "Thread-17" child）；bot＝com.lineagem.botv3 u0_a62（pid 25574 全程存活） |

**capture 限制（三個疊加的 race）**：
1. **PTRACE_SEIZE EPERM window**：process 出生後 ~2-10s 不定attach 被拒（"Operation not permitted"；非純時間函數——12129 在 +0.3s 即成功、7425 到 +9.2s、12886 到 +10.0s）→ 需 retry loop。
2. **bot +14~16s kill**：force-stop 後第一個 instance 被管理循環 SIGKILL（第二個存活）；strace 掛 boot 期 → 拖慢啟動 → plugin 載入（+8~11.5s）被推到 kill 之後（12129/9699/7425 因此**没跑到 plugin load**）。
3. **zygote-trace 更慢**：`strace -f -p 1360`（zygote）讓 game 從出生就被 trace → 50s 內 5 個 instance（9699/9798/9823/9924/9997）全部 +14s 被 kill、**全部沒載入 plugin**（0 bind/listen）——排除法有價值，但抓不到 setup。

## 2. Instance 時間線（本輪）

| pid | 生命 | 關鍵事件 |
|---|---|---|
| 25895 | 原有 | steady strace 25s：0 socket/bind/listen/clone/exit_group；accept4×70 全在 unix fd 61（inode 339678） |
| 29318 | +0~16s | force-stop 後第一 instance；attach 成功（+0.8s、13 threads）；+16s SIGKILL（clone burst 後） |
| 29438 | 存活 ~3min | **memory probe：[+0x378]=0x7638754AAF40 非空**；child 29675（1 thread）同 maps ×7、同 struct（COW 继承） |
| 30586 | 存活 ~5.5min | fd 51=@lmv3eng(411244)；accept thread 30792 **birth +7.82s**；12s strace：accept4(51)=57 @1.05s；60s 取樣 106 threads 平穩 |
| 7425 | +0~14s | attach +9.2s（第6次retry）；fd 56 已在 accept（+9.28s）；+14s SIGKILL；window 內 0 bind/listen（setup 在 attach 前完成） |
| 7892 | 存活 ~3min | fd 56=@lmv3eng(522108)；accept 8047；logcat：houdini fatal 0x0180021e + AndHook mmap errno=22 ×14（thread 8018，transient）；globals 同 29438 |
| 9699…9997 | 各 ~14-17s／9997 存活 | zygote-trace 5 連發（全 +14s kill、無 plugin）；**9997（無 strace boot）：accept thread 10179 birth +11.32s**；struct 解碼（首見 "lmv3eng" SSO tag 0x0E + fd） |
| 12129 | +0~14s | 快速 attach（+0.3s 成功）→ strace 拖慢 → kill 前沒載入 plugin（0 bind/listen/accept4） |
| 12886 | +0~14s+ | **延遲 7s attach（第11次retry，+10.0s 成功）**：accept4(61) 已在跑（13107，+9.75s 起 1Hz）；仍 0 bind/listen（setup ~+9-9.7s 略早於 attach）；clone burst 13194-13226（+10.2-11.2s） |
| 13321 | 存活 | **struct 完整复现**：port=0、backlog=10、tag 0x0E+"lmv3eng"、fd=55；5 個 plugin-window threads（+8.01/+9.31/+9.31/+9.36/+9.37s）；struct 字串："lmv3eng"、"D_TEXT"、"TextBMFont"×2、"DEBUFF_L"、"_POLYM" 碎片 |

## 3. Steady-state strace（plugin TCP 路徑 dormant）

25895、25s、96,706 行（含 futex）：

| syscall | count | 备注 |
|---|---|---|
| socket | **0** | 无任何新 socket |
| bind / listen | **0 / 0** | 无 |
| clone | **0** | 无新 thread |
| exit_group | **0** | 无 thread 死亡 |
| accept4 | 139 行（70 calls） | **全部 fd 61**（unix inode 339678），ret fd 36 复用，~1.05s 一輪 |

30586 重試（12s）：accept4(51)=57 @ 00:28:39→50（~1.05s 週期）＝@lmv3eng heartbeat。**結論：steady state 下 plugin 只跑 unix accept 迴圈；TCP setup 不在 steady state 发生。**

## 4. Inject-window captures（setup 時序）

| capture | attach 時機 | 結果 |
|---|---|---|
| 7425（直接 attach，6次retry） | +9.2s | fd 56 已 accept（setup ≤ +9.2s）；0 bind/listen in window；+14s kill |
| 12129（即時 attach） | +0.3s | strace 拖慢 boot → +14s kill 前**未載入 plugin**；0 bind/listen/accept4 |
| 12886（延遲7s attach，11次retry） | +10.0s | accept4(61) 已跑（13107 @1Hz）；0 bind/listen（setup ~+9-9.7s）；clone burst +10.2-11.2s；13225 exit_group(-1) |
| zygote 1360（5 instances） | 出生即 trace | 全部 +14s kill、無 plugin load、0 bind/listen |

**解讀**：setup（socket+bind+listen）發生於 **+8~11.5s**、早於最早可用 attach ~0.5-1s → bind() 本體未被直接捕捉；但 **struct[+0x38] 的 live fd + /proc/net/unix 具名 listener + accept wrapper 簽名吻合** 三者互證 setup 完整跑完。另：7425 window 內 7808 `exit_group(-1)`＝一個 fork child 即退（status 255）；7779（main 的 clone，+9.3s）silent→随 process SIGKILL；7678/7735 的 clone bursts＝Java thread pools（非 plugin）。

## 5. Thread 取樣（60s，30586，2s×30）

- rounds：108 → **106 平穩**（30/30 rounds）；distinct tids 108。
- **died**：30758、30843（皆 "AsyncTask"，boot 期 transient）；**born**：0。
- state：全部 S（ sleeping；state 行內 comm 含空格造成的 parse 噪声不影響判讀）。
- **無 plugin thread 死亡**；plugin-window threads（30792 等）全程存活 → ⑤ 的「thread 早夭」不成立。

## 6. Memory probe（決定性證據）

**Global object @ base+0x654000**（全部 instance 一致）：

| offset | 值 | 解讀 |
|---|---|---|
| +0x360 | 0 | state word＝0（setter 的 `str w8(2),[x24,#0x360]` 之 x24 **非**此全域物件——state 在別的物件或 handoff 後轉態；見 §9 caveat） |
| +0x370 | 0 | slotA 空 |
| **+0x378** | **heap ptr（6/6 instance 非空）** | **server struct 已注册**（setter 家族 Path B 跑過） |
| +0x380 | 0x0C961278（常數） | code ptr（vtable/rodata） |
| +0x388 | heap ptr | runtime |
| +0x390 | 0xAC9AD607（常數） | — |
| +0x4b0/+0x4c0 | 0x0CA044B8 | self-ref（list head） |
| gates | 0x6580e0=0、0x6580e8=0、**0x654c00=1、0x654da4=1** | init[4]/[5] arch gate＝0（非 exynos，预期）；init[8] once＝1、init[9] armcap＝1 → **init_array 跑過** |

**Server struct（[+0x378] 指向；9997 與 13321 完整解碼）**：

```
struct+0x00: 00 00 00 00        ← port (u32) = 0        ★ 6444 從未填入
struct+0x04: 0a 00 00 00        ← backlog = 10          ✓ ([obj+4])
struct+0x20: 0e                 ← SSO tag = 7<<1        ★ tagged config gate 输入
struct+0x21: 6c 6d 76 33 65 6e 67 00  ← "lmv3eng"      ★ path 字串（len 7 < 0x6c → AF_UNIX 分支）
struct+0x38: 3d/37 00 00 00 00  ← listen fd = 61/55    ✓ = /proc/net/unix @lmv3eng inode（live）
struct+0x78: heap ptr           （13321）
struct+0xB8: "D_TEXT\0"         ← VM/section tag
（struct 字串：lmv3eng、D_TEXT、RIAL_POL/EN_POLYM/me_POLYM、DEBUFF_L、TextBMFont×2、name、me_GLOBA → VM+UI overlay 物件）
```

**gate 判定**（libload_analysis §5.5 / plugin_init_analysis §4.2）：0x2ea3e8 `ldrb w9,[x24,#0x20]`＝0x0E（SSO short，len 7）＜ 0x6c → **AF_UNIX 路徑**（family=1、path="lmv3eng"、bind→[obj+0x38]）。TCP 路徑（port←[obj+0]）即使被走到，port=0 也只会 bind ephemeral——但**完全没有 AF_INET listener 出现**（tcp+tcp6 全 session、所有 instance）→ TCP 分支從未被選。

## 7. Client 側（bot 25574）

- **thread 25829**（~1.05s 週期）：`socket(AF_UNIX,SOCK_STREAM,0)=37; connect(37,{AF_UNIX, sun_path=@"lmv3eng"},10)=0` → 115B 請求（"k1nV3B9neV…" 前綴，加密/base64 形态）→ 95B 回應（"U2rfjhiwr49…"）→ close。**＝plugin server 的 heartbeat/指令轮询。**
- **thread 25774**（~1s 週期）：`connect(37,{AF_INET, htons(27042), 127.0.0.1}) = ECONNREFUSED` ＋ fwmarkd unix connect。**bot 的 TCP dial 目標是 27042（不是 6444）且被拒** → libhelper 的 6444/27042 TCP 邏輯＝vestigial。
- bot 持 6889/6890 listeners（uid 10062）+ 9129 連線（fd 45→337627）；無 unix listener（client 端 transient connect）。

## 8. maps / logcat / child

- **maps（7892/9997/13321）**：`libload_x64.so ×3`、`libplugin64.so ×7 (deleted)`、`libAK_arm64.so ×3`、`libAKx64.so ×3`、`libhoudini ×5`、`libnb ×5`、`libnativebridge ×3`；**libhelper 不在 game**（client 側 library 在 bot）→ 舊假說③（libAK_arm64 dlopen 失敗）**排除**（檔在、×3 mapped）。
- **logcat**：`houdini [8018] Fatal error (ID:0x0180021e)` ×10+ ＋ `AndHook : mmap failed with errno = 22` ×14（00:31:41，7892 的 transient worker 8018，其後消失）＝ bridge 髒状态存在但**非致命**（server 照常服务）→ 舊假說②降級。libnb `version 3` → libload_x64 走 itf+0x70 分支。
- **child process**（29675/30867/8122/10269）：comm="Thread-17"、1 thread、收 parent SIGCONT/0.5s、**maps ×7 + listener fd 继承（COW）**；accept 迴圈在主 process（30792/8047/10179/13107）。fork 時序＝plugin 載入後（继承 evidence）。

## 9. Verdict 與 refined ranking

**裁决：④ 與 ⑤ 皆駁斥；答案＝「setup 跑了——走 AF_UNIX @lmv3eng 分支，TCP/6444 分支從未被選」。**

| # | refined hypothesis | 状态 | 證據 |
|---|---|---|---|
| R1 | **tagged-config gate → AF_UNIX @lmv3eng**（server 的真正 transport） | **confirmed** | struct tag 0x0E + "lmv3eng" SSO @+0x21；live unix listener（6 instance 各有 inode/fd）；accept wrapper 簽名吻合；bot 1Hz connect；**0 個 AF_INET bind 贯穿所有 capture** |
| R2 | **port slot [struct+0]=0**：6444 從未由 config/handshake/VM 填入（libload 不傳參；port＝「service setup 鏈/VM 資料驱动執行期值」——VM 只餵了 path 沒餵 port） | **confirmed** | struct[+0]=0（9997/13321 兩次独立解碼）；tcp/tcp6 全 session 無 192C |
| R3 | **[0x654378] 注册有效**（setter 家族跑了）→ ④「teardown 置 null 未重建」不成立 | **confirmed（④ 駁斥）** | 6/6 instance [0x654378] 非空、struct 持 live fd；無殘留 null |
| R4 | **service thread + connectors 生於 inject window 且存活** → ⑤「setup 沒跑/thread 早夭」不成立 | **confirmed（⑤ 駁斥）** | births +7.82/+8.01/+9.31×2/+9.36×2/+11.32s；60s 取樣 0 plugin-thread 死亡；25s strace exit_group=0；once=1/armcap=1 |
| R5 | **6444＝vestigial TCP 路徑**：libhelper 的 6444 dial、bot 的 27042 dial（ECONNREFUSED）皆 dead-end；live data path＝unix @lmv3eng | confirmed | §7 bot strace；§3 steady strace 0 TCP |
| R6 | houdini 髒状态（fatal 0x0180021e、AndHook mmap errno=22 ×14）存在但**非致命**（舊假說②降級） | downgraded | logcat；server 照常服务 |
| R7 | runtime dlopen libAK_arm64.so 成功（舊假說③排除） |排除 | maps ×3 |

**Caveats**：
1. **state byte 位置未定**：global+0x360=0 且 struct+0x360=0，但 slots 已注册 → setter 的 `str w8(2),[x24,#0x360]` 之 x24 與 x0（全域 0x654000 物件）可能**非同一物件**（per-session state object），或 state 在 handoff 後轉態（0/1/3 分支）。不影響裁决（slot 是持久產物）。
2. **bind() syscall 未被直接捕捉**（EPERM window + setup 早於 attach ~0.5-1s）；以 struct fd + 具名 socket + accept 迴圈三證補足。
3. state/struct 解碼依赖 base=0x0c3b0000（6/6 instance 相同，ASLR 巧合或固定載入位址）。

## 10. 重現足跡（tmp/）

| 檔案 | 内容 |
|---|---|
| `tmp/strace_now.txt` | 25895 steady 25s（96,706 行；futex 版） |
| `tmp/strace_fresh.txt` | 29318（+0.8s attach；+16s kill） |
| `tmp/strace_fresh2.txt` | 7425 inject window（+9.2s attach；4.7s 生命） |
| `tmp/strace_retry.txt` | 30586 12s（accept4(51) @1.05s） |
| `tmp/strace_client.txt` | 30586 5s connect/socket trace（空＝client 不在 game 侧） |
| `tmp/strace_zygote.txt` | zygote 1360 50s（5 instances；全 +14s kill、無 plugin） |
| `tmp/strace_bind.txt` / `strace_bind2.txt` | 12129（即時 attach）／12886（延遲7s attach；accept4(61) @1Hz） |
| `tmp/gate_probe.sh`、`gate_probe2.sh`、`probe3-10.sh`、`fresh_exp*.sh` | memory probe／birth time／struct 解碼腳本 |

> 一句話：**6444 沒有 listener 不是 failure——server 從未走 TCP 分支；tagged config 装了 "lmv3eng"（SSO，len 7 < 0x6c），gate 選了 AF_UNIX，port slot 從頭就是 0。@lmv3eng 上 1Hz JSON 服务全程在線，bot 一直靠它。**