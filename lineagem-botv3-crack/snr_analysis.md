# snr_analysis.md — SocketUtils.nativeSendRequest 全鏈：JNI fn → wrapper → thunk → VM prog5（0x780d90）；27042/6444/@lmv3eng 三transport真起源

> 任務：lead 委派（天堂M助手 APK，libhelper.so x86_64）。
> 目標檔：`native\lib_x86_64_libhelper.so`（9,159,616 B，stripped，VVMPIBT3 VM：31 programs @TBL 0x8b8000，interpreter 0x438000）。
> 工具：capstone 5.0.7 + 自写 x86-64 模拟器（`tools\emu17x86.py`）+ `tools\programs_decoded.json`（31 程序）。
> 腳本：`dbg_snr1.py`（TBL/Y-block/wrapper-E9 掃描/全程序立即數掃描）、`dbg_snr2.py`（prog2 全 69 rec + PLT census）、`dbg_snr3.py`（PLT 251 symbol map + per-program PLT census + 0x2c19 context）、`dbg_snr4.py`（模拟器跑 prog2/5/29/0 + wrapper-qword 掃描）、`dbg_snr5.py`（plan table + prog5 全 3235 rec dump + nested-call graph）、`dbg_snr6.py`（prog5 EXIT/JNI/fopen block + helper 反汇编）、`dbg_snr7.py`（prog29 post-connect + file parsing）、`dbg_snr8.py`（name/sig string check + patch offsets）。
> 配套輸出：`dbg_snr1_out.txt` … `dbg_snr8_out.txt`、`dbg_snr5_prog5_allrecs.txt`（prog5 全記錄）。
> 交叉：`native_auth_analysis.md`、`gate_hunt.md`、`plugin_init_analysis.md`、`c0755_feed.md`、`native_analysis.md`、`botloop_analysis.md`、`README.md`。

---

## 0. 10-line summary（lead 索取）

1. **nativeSendRequest = prog5**：plan table @PH01 0x2f88（`{dest, 8, value}` 三元組填充計劃）決定性給出 `[0x3c67f0] = 0x12b2e0`（SocketUtils arr3 的 fn slot）→ wrapper 0x12b2e0 = `jmp 0x59c2f0`（thunk）→ interpreter 0x438000，**pool=0x780d90、nrec=3235、TBL idx 5、K1=0xC8 K2=0x09、t1=0x891910、t2=0x8920b8、kw=0x77fc88、wrapper region size 0x860**。
2. **prog5 = 純 AF_UNIX one-shot client**：`socket(1,1,0)`（rec983-986，AF_UNIX+SOCK_STREAM）→ sockaddr `[addr+0]=1`（w=2 store，rec1009）+ **7 個 runtime-decoded bytes（rec995-1008，offsets 0x5e/0x52/0x42/0x32/0x22/0x12/0x2）= "lmv3eng"** → **`connect(fd, addr, 10)`**（rec1016-1019，addrlen 10 = 2+8 = `@`+7+NUL，與 gate_hunt strace `connect(37,{AF_UNIX,@"lmv3eng"},10)` 逐字吻合）→ `send(fd, req, strlen(req), 0)`（rec1074/1079）→ `recv(fd, buf, 256, 0)`（rec1093/1097）+ 重組迴圈（rec1132-1192，helper 0x358a40 = tagged-string substring/clamp）→ `close`（rec1264）。**prog5 全 3235 rec 沒有任何 port 常數、沒有 AF_INET、沒有 htons** —— 6444 不是它的。
3. **115B/95B framing**：wire 無長度前綴；request 長度 = strlen(序列化請求字串)（observed 115B = 115-char encrypted payload，c0755_feed §2 "k1nV3B9neV…"）；response 單次 recv ≤256B（observed 95B = single chunk，95<256 → 一次收完）；重組迴圈以內部長度帳（r14/r15 vs expected r12，rec1133 有 +6 framing 調整）處理多 chunk；connect 失敗 → close → 回 null（**無 retry、無 TCP fallback**——1Hz 重複來自 Java 呼叫端 m4626/C0786，非 native retry）。
4. **27042 真起源 = prog29（pool 0x866ac8，694 rec）**：rec540/557 packed immediate **`0xa2690002` = {sin_family=2=AF_INET, sin_port=htons(27042)=0xA269}**（**27042=0x69A2——先前掃描找 0x6982 是換算錯誤，故漏掉**）+ addrlen 16 + `socket(2,1,0)`×2 + `inet_pton`×2 + close×2 + open/read + fopen/fgets + strstr×12 + time/getpid×6 + hash 常數（0xa5a5c3c396691e37/0x1234567689abcdef/0xdaba0b6edaba0b6f/0x2545f4912545f490）。**被 prog1(launch)/prog3(heartbeat)/prog4(initialize) 的 rec11 呼叫** → C0786 TimerTask `timer.schedule(...,0,1000L)`（FloatingViewService.java:2956）→ **thread 25774 的 ~1Hz `connect(27042)→ECONNREFUSED` = heartbeat 探针**（fwmarkd connect = Android netd 對 AF_INET socket 的 marking）。
5. **6444 全 libhelper 不存在**：u32 0x192c = 0 hits；packed sockaddr（htons(6444)=0x2c19 → 0x2c190002）= 0 hits；字串 = 0 hits；檔內 5 個 "2c 19" byte-pair = 4 個 jump/call displacement + 1 個 pair-table 巧合（0xb3a8d，0x2c19b8 的一部分）。6444 只活在 **DEX**（m4273(6444,…) 的 const，classes.dex 7 hits）且被 `m4273(int,Object)` 丢弃（SocketUtils.java:12-14）→ **純 Java 装饰**。**native_analysis §3.3A「6444 = libhelper native 立即數」= 錯，修正**。
6. **三 transport 並存、零共享 config**：prog5 = live AF_UNIX @lmv3eng（nativeSendRequest，C0755 getter/m4626 轮询走这条）；prog29 = vestigial TCP 27042 探针（heartbeat/launch/initialize，ECONNREFUSED 被容忍）；6444 = vestigial Java 参数。**不是 config-driven（libhelper 侧）、不是 one-program-two-sockets**——是兩個不同程序、兩條死路＋一條活路。Config-driven 只在 plugin 侧（SSO string "lmv3eng" → gate 0x2ea3e8 → AF_UNIX；port slot=0 → TCP 分支從未選，gate_hunt §4/§9）。
7. **修正 native_auth_analysis 三處**：§5 candidate 0x72a7e8（prog2，69 rec）**不是** nativeSendRequest——prog2 = 内部 helper（syscall(102=getuid)、syscall(262=newfstatat)、snprintf×2、dladdr、strstr×2，**無任何 socket PLT call**；模拟器實跑驗證）；§6 heartbeat candidate 0x85de18（prog26）→ 實際 **FVS.heartbeat = prog3（0x72b808，2469 rec，fn=0x123e10）**、**FVS.initialize = prog4（0x74d528，3764 rec，fn=0x126a00）**、**MainActivity.launch = prog1（0x7019e8，2985 rec，fn=0x1206f0）**；§1.4 pool 列表漏 0x72a7e8/0x7ad240/0x7b8168 三 pool。
8. **12 natives 全映射（plan table 0x2f88..0x32b8）**：arr1 launch→prog1(0x1206f0)；arr2 heartbeat→prog3(0x123e10)、initialize→prog4(0x126a00)；**arr3 nativeSendRequest→prog5(0x12b2e0)**；arr4 AuthService×6→prog6(0x12e540)/0x12f0c0/prog7(0x12f170)/0x130450/0x130510/0x1305c0（4 個小 x86 fn = cached getter）；arr5 Verify×2→0x130650/0x131190。sig 三-way 共享 0x3f4f3f = `(Landroid/content/Context;)Z`（launch/heartbeat/initialize 同 signature ✓）；arr3 name/sig block 间距 18B = len("nativeSendRequest")+1 ✓。
9. **Fix options（對實際 freeze 皆非必須——transport 已活，95B 有問有答；freeze = content gate，c0755_feed §9）**：(a) libhelper byte patch——prog29 rec540/557 的 27042→6444 = **4 bytes：fileoff 0x85e0f6 (0x60→0x10)、0x85e0f7 (0x38→0xb6)、0x85e4ae (0x28→0x58)、0x85e4af (0x70→0xfe)**（XOR keystream K1=0xFB/K2=0x91 已算）；但 plugin 也不 listen 6444 → 単改 a 仍 ECONNREFUSED（cosmetic）。prog5 的 "AF_UNIX-first" = **無需 patch（已經是 pure AF_UNIX）**。(b) Java fallback = **不可能**（m4273 丢 port；native signature (String)→String 無 port/path 参数；transport 全在 encoded records）。(c) plugin 侧 dual-listen = 需改 libplugin64（port slot 填入 + gate 0x2ea3e8 繞開/延伸；ARM/K2 重包）——或 **讓 plugin listen 27042**（零 libhelper patch 即消 ECONNREFUSED）。最便宜＝(a3) nop 掉 prog1/3/4 rec11 的探针 CALL。
10. **Verdict**：nativeSendRequest = **prog5 / pool 0x780d90 / 3235 rec**，live transport = **AF_UNIX @"lmv3eng" one-shot（connect→send(strlen)→recv(256)→close，115B/95B single-chunk）**；27042 = prog29 heartbeat 探针（packed 0xa2690002，1Hz ECONNREFUSED，tolerated）；6444 = Java-only 装饰（libhelper 零足跡）。gate_hunt R5「libhelper 的 6444 dial」措辭再修正：libhelper 唯一的 TCP dial = prog29 的 27042；6444 dial 從未存在過。

---

## 1. 識別鏈：SocketUtils.nativeSendRequest → 哪个 VM program（任務 #1）

### 1.1 Java 侧（已知，重述錨點）

- `SocketUtils.java:9`：`public static native String nativeSendRequest(String str)` —— **唯一的 socket native**。
- `SocketUtils.java:12-14`：`m4273(int i, Object obj) { return nativeSendRequest(C1742.m7106(obj)); }` —— **port 参数 i 被丢弃**；obj → `m7106` 序列化（C1742 = gson-like serializer，c0755_feed §2）。
- C0755.java 95 個 getter 全部 `m4273(6444, req)` → 6444 是 call-site 装饰。

### 1.2 prog0 RegisterNatives：SocketUtils = 第 3 個 class（n=1）

- native_auth_analysis §3.2（p239 模拟器實跑）：RegisterNatives 顺序 = MainActivity(arr=0x3c6790, n=1) → FloatingViewService(0x3c67b0, n=2) → **SocketUtils(0x3c67e0, n=1)** → AuthService(0x3c6800, n=6) → Verify(0x3c6890, n=2)。
- 但 prog0 records 裡**找不到 fn pointer 的立即數**（全 763 rec 掃描 0 hits；RW1/RW2 也無 wrapper qword）→ fn 来自別處。

### 1.3 決定性發現：plan table @ PH01 0x2f88（`{dest, width=8, value}` 三元組）

PH01（R 段）0x2f80 起有一張**執行期填充計劃表**：每 24 bytes = `{dest, 8, value}` → runtime 做 `[dest] = value`（8-byte store）。這正是 JNINativeMethod 数组（RW1 0x3c6790..，檔內全零）的填充来源——**模拟器 p239 看到 arr 全零，因為填充发生在這张表被 walk 的時候（prog0 records 之外的机制）**。完整 12 natives（name/sig 為 encoded blocks，RW2；fn 為 wrapper 位址）：

| arr | class.method（Java 顺序） | name ptr | sig ptr | **fn (wrapper)** | → prog (pool) |
|---|---|---|---|---|---|
| 0x3c6790 | MainActivity.launch | 0x3f4f38 | 0x3f4f3f | **0x1206f0** | prog1 = 0x7019e8 (2985 rec) |
| 0x3c67b0 | FVS.heartbeat | 0x3f55ec | 0x3f4f3f | **0x123e10** | prog3 = 0x72b808 (2469 rec) |
| 0x3c67c8 | FVS.initialize | 0x3f55f6 | 0x3f4f3f | **0x126a00** | prog4 = 0x74d528 (3764 rec) |
| **0x3c67e0** | **SocketUtils.nativeSendRequest** | **0x3f5711** | **0x3f5723** | **0x12b2e0** | **prog5 = 0x780d90 (3235 rec)** |
| 0x3c6800 | AuthService[0] | 0x3f57f9 | 0x3f5806 | 0x12e540 | prog6 = 0x7ad240 (796 rec) |
| 0x3c6818 | AuthService[1] | 0x3f5840 | 0x3f584e | 0x12f0c0 | 小 x86 fn（cached getter） |
| 0x3c6830 | AuthService[2] | 0x3f5852 | 0x3f5025 | 0x12f170 | prog7 = 0x7b8168 (1275 rec) |
| 0x3c6848 | AuthService[3] | 0x3f5860 | 0x3f5386 | 0x130450 | 小 x86 fn |
| 0x3c6860 | AuthService[4] | 0x3f586e | 0x3f5875 | 0x130510 | 小 x86 fn |
| 0x3c6878 | AuthService[5] | 0x3f5879 | 0x3f5386 | 0x1305c0 | 小 x86 fn |
| 0x3c6890 | Verify[0] | 0x3f5897 | 0x3f58a2 | 0x130650 | 小 x86 fn |
| 0x3c68a8 | Verify[1] | 0x3f58ed | 0x3f58f7 | 0x131190 | 小 x86 fn |

一致性檢查：① sig 0x3f4f3f **三-way 共享**（launch/heartbeat/initialize）= `(Landroid/content/Context;)Z`（三支 Java 源碼全部 `boolean f(Context)` ✓）；② arr4[3]/arr4[5] 共享 sig 0x3f5386（兩個同 signature 的 AuthService 方法）；③ **arr3 name block 0x3f5711 → sig 0x3f5723 间距 = 18B = len("nativeSendRequest")+1** ✓；④ 表延伸到 0x3c68c8+ 還有第二組 entries（0x163ad0/0x163930/0x6dbf0×3/0x141660/0x19xxxx 族…）= 内部 callback/方法表，不屬 12 natives。

### 1.4 wrapper → thunk → prog 鏈（prog5）

```
SocketUtils.nativeSendRequest
  → JNINativeMethod.fn = 0x12b2e0        (RX2 段, wrapper region size 0x860)
  → 0x12b2e0: jmp 0x59c2f0               (E9 scan 驗證, dbg_snr1 Part B/C)
  → thunk 0x59c2f0                        (RX/VM 段: 0x1E000 栈探测 + frame 保存 + rdi=frame rsi=pool edx=nrec ecx=0 r8=t1 r9=t2)
  → call 0x438000 (interpreter)
       pool   = 0x780d90   (fileoff 0x770d90)
       nrec   = 3235       (K1=0xC8, K2=0x09; enc[p]=plain[p]^((K2*(i*56+p)+K1)&0xff))
       kw     = 0x77fc88   (= pool-0x108, 256-byte opcode window)
       t1     = 0x891910   (CALL-slot continuation addrs)
       t2     = 0x8920b8   (dense offset graph)
       TBL idx = 5         (VVMPIBT3 entry #5, 0-based; Y=0x8b8c90)
```

wrapper region（0x12b2e0..0x12b2e0+0x860）= entry jmp + 全部 continuation stubs（同 prog2 的結構，0x860B 規模 ↔ 169 個 CALL slots）。EXIT record 的 return address = wrapper+size（prog2 驗證過：EXIT A=ptr 0x123df3 = 0x123cce+0x125 ✓）。

### 1.5 修正 native_auth_analysis 的候選（§5/§6）

- **§5 candidate 0x72a7e8（prog2，69 rec）≠ nativeSendRequest**。模拟器實跑（dbg_snr4，entry 0x123cce）：prog2 的 PLT calls = `syscall(102=getuid)`、`snprintf(buf,192,fmt)`、`syscall(262=newfstatat)`、`dladdr(0x123cc0)`、strstr×2 —— **零 socket/connect/send/recv**。prog2 = 内部 helper（uid/pid/fstat/dladdr 身份构造类）；其 wrapper 0x123cce 不在 plan table，也無任何程序的 t5 直接呼叫點（→ hash-dispatch 间或呼叫，或 vestigial）。x86_64 syscall 号：102=getuid、262=newfstatat、39=getpid（[syscall_64.tbl](https://kernel.googlesource.com/pub/scm/linux/kernel/git/geert/renesas-drivers/+/dca669cde551b153c800aa16cab537a5f427f173/arch/x86/entry/syscalls/syscall_64.tbl)、[brown.edu x64syscalls](https://cs.brown.edu/people/agaidis/x64syscalls.html#1)）。
- **§6 heartbeat candidate 0x85de18（prog26，56 rec mutex-bool）≠ FVS.heartbeat**：plan table 給 heartbeat fn=0x123e10 → **prog3 = 0x72b808（2469 rec）**；initialize fn=0x126a00 → **prog4 = 0x74d528（3764 rec）**；launch fn=0x1206f0 → **prog1 = 0x7019e8（2985 rec）**。prog26（0x85de18，wrapper 0x1cda10）不在 12 natives，也無 t5 直接呼叫點——内部 bool-check helper（可能經 0x142170 hash-dispatch 被呼叫）。
- **§3.3A「6444 = libhelper native 立即數」= 錯**（見 §3.2）：6444 在 libhelper 零足跡；「6444 硬編在 native」需改述為「6444 硬編在 **Java call sites**，native 端被丢弃」。
- §1.4 pool 列表漏了 0x72a7e8/0x7ad240/0x7b8168（31 programs 實為 31，列表只有 28）。

---

## 2. prog5（0x780d90）記錄解剖：connect target 與 framing（任務 #2）

全 3235 rec dump = `tools\dbg_snr5_prog5_allrecs.txt`。關鍵区块：

### 2.1 前導：身份/狀態準備（rec 306-343, 975-982）

- rec306 `CALL 0x85eb60`（**prog27**，190 rec：time×2/getpid×2）；rec336 `CALL 0x8615f8`（**prog28**，383 rec，純 VM 逻辑）；rec337-343：`syscall(102=getuid)`、`syscall(39=getpid)` —— session 身份 stamps。
- rec975 `CALL 0x145130`（x86 helper：gettimeofday-based **flattened 状态机**，讀 globals 0x433148/0x43314c，tag 常數 0x12f219e9/0xbba0e12b/0x6bba7edb —— 同 0x145070 家族）→ rec981 `CMP r1, 0x1389 (5001)` → **相等 = 跳過 dial**（→1045→1574 null 路徑）。5001 = "not ready" sentinel（状态机标签）。

### 2.2 socket 區塊：AF_UNIX only（rec 983-1044）—— 核心證據

```
rec983  r7 = 1                      ┐ socket(AF_UNIX=1, SOCK_STREAM=1, 0)
rec984  r6 = 1                      ┘ (rec986 CALL socket @0x3c1990)
rec987  [r5-0x30] = fd              ; rec990-992: fd==-1 → 1045 (null path)
rec993-1008  7×(0xe9 mov + r0 reload) 寫 decoded bytes 到
            [r0+0x5e, +0x52, +0x42, +0x32, +0x22, +0x12, +0x2]
            = "lmv3eng" 7 字元（檔內無明文 —— runtime decode，同 class-name 机制）
rec1009 [addr+0] = 1   (w=2, 16-bit) = sa_family_t = AF_UNIX
rec1011-1015  [addr+3]=0, [addr+6]=0 （name 区 NUL/padding）
rec1016 r7 = fd; rec1017 r6 = addr; rec1018 r2 = 10   ; addrlen = 10 = 2+8
rec1019 CALL connect @0x3c19a0      → connect(fd, {AF_UNIX, @"lmv3eng"}, 10)
rec1020-1031 connect 失败 → rec1027 close(fd) → 1044 JMP 1571（null return）
                                       ★ 無 retry、無 TCP fallback —— 失敗即回 null
```

與 gate_hunt §7 strace **逐字吻合**：`socket(AF_UNIX,SOCK_STREAM,0)=37`；`connect(37,{AF_UNIX, sun_path=@"lmv3eng"},10)=0`。addrlen=10 精确对应 abstract name `@` + "lmv3eng"(7) + NUL = 8，加 sa_family 2 = 10。

### 2.3 send/recv framing：115B/95B（rec 1062-1264）

```
rec1064 CALL 0x359b50   (helper: tagged-string strlen/size prep; SSO test byte[rdi],1, esi=0x16 default)
rec1074 strlen(request)          → [r5-0x30] = len
rec1079 send(fd, req_chars, strlen(req), 0)   ; rec1088 __errno (error path)
rec1093 r2 = 0x100 (256)         → recv buf size
rec1097 recv(fd, buf, 256, 0)    ; rec1098-1108: n<=0 → retry(1117)/exit(1088 __errno)
rec1109-1135 長度帳：0x36 byte-load、rec1133 r0 = r0 OP 6（framing/header 調整）、r14=0
rec1138 CALL 0x358a40   (helper: tagged-string substring/clamp — SSO-aware, len clamp)
rec1152-1192 重組迴圈：strlen×N、CMP r14,r15 / r15-r14 vs r12(expected)、CJMP→1091 (再 recv)
rec1264 close(fd)
```

- **wire 無長度前綴**：request = `strlen(序列化字串)` bytes（observed **115B** = 115-char encrypted payload）；response 單次 recv ≤256（observed **95B** < 256 → single chunk，一次收完 → 長度帳相符 → 跳多 chunk 迴圈）。
- 95B 小回应 = C2011 ready(91B)/C2010 data=[](30B)/C2012 ack-err(20-47B) 形（c0755_feed §2 尺寸论證）；C2017 滿填快照 488B→base64 652B 需多 chunk（迴圈為它準備）。
- rec1133 的 **+6** = response framing 的 header/offset 調整（6-byte 前導或长度字段），之後 0x358a40 做 substring 抽出 payload。

### 2.4 jstring 转换與返回（rec 121/247, 2007, 2020；EXIT 2057-2063）

- JNI env calls（[r0+off]，r0=env）：**0x548 ×2（rec121/247，早期）= GetStringUTFChars 族**（request jstring→chars）、**0x550（rec2007）= ReleaseStringUTFChars**、**0x538（rec2020，EXIT 前）= NewStringUTF**（response chars→jstring 返回）；另 0x8 ×2（rec1989/1997）、0x10（rec280）= 低 idx 小 calls（version/exception 类）。锚点：RegisterNatives=215=0x6b8（prog0 同表）✓ 标准 JNINativeInterface_ 布局。
- rec2057-2062 = 0x9e register-cleanup ×6；rec2063 = EXITe4。
- rec2097-2320：fopen×2 / fgets×3（buf=**0x400**）/ strchr×2 / fclose×2 / read / close —— **本地檔案讀取區塊**（path 由 per-char hash loop rec2109+ 构造；状态/config 檔解析；不影響 transport 结论）。

### 2.5 prog5 的「沒有」也重要

全 3235 rec：**無 0x192c/0x2c19/0x69a2/0xa269 任何 port 立即數**（dbg_snr1 Part D + packed-sockaddr scan）、**無 AF_INET(2) sockaddr**、**無 inet_pton/inet_ntop**、唯一 connect = rec1019（addrlen 10）。PLT census（dbg_snr3）：socket×1 connect×1 send×1 recv×1 __errno×2 close×3 syscall×2 snprintf×2 strchr×2 read×1 fopen×2 fgets×3 fclose×2 strlen×19 memcpy×8 memchr×2 memcmp×2 time×1 rand×1 __cxa_atexit×2 —— **一個 one-shot unix client，完畢**。

---

## 3. 27042 / 6444 / @lmv3eng：為什麼三种目标並存（任務 #3）

### 3.1 27042 = prog29（pool 0x866ac8）的 packed immediate

```
rec489-492  r7=2, r6=1 → socket(2,1,0) = socket(AF_INET, SOCK_STREAM, 0)   [第一次]
rec514-517  同上                                                              [第二次]
rec538/555  [r0+4] = 0            (sin_addr 先清零)
rec540/557  [r0+0] = 0xa2690002   ★ packed sockaddr_in 前 4 bytes:
                  sin_family = 0x0002 = AF_INET
                  sin_port   = 0xa269 = htons(27042)   (27042 = 0x69A2, byte-swap = 0xA269)
rec543/560  inet_pton(2, "127.0.0.1"-encoded, addr+4)   [IP 由 encoded 字串]
rec546/563  r2 = 0x10 (16) = sizeof(struct sockaddr_in)
rec547/564  connect(fd, addr, 16)  → ECONNREFUSED（無 listener）
rec549/567  close(fd)
rec568-571  失败容忍路徑（r14 = test result; fallback r14=1）
```

prog29 其余 = 檔案/状态解析：open×2+read×2+strstr×2（rec33-98）、time/getpid×2 对（rec163-170，建 /proc/`<pid>` 路徑）、fopen×2+fgets×2+strstr×10+fclose×2（rec223-397，逐行解析）、time×6/getpid×6 总、hash 常數区 rec611-626（0xa5a5c3c396691e37 / 0x1234567689abcdef / 0xdaba0b6edaba0b6f / 0x2545f4912545f490 = 签名/混合）、EXIT rec687-693。

**呼叫者**（nested-call graph，dbg_snr5 Part 3）：prog29 被 **prog1(launch) rec11、prog3(heartbeat) rec11、prog4(initialize) rec11** 呼叫（三支共享同一 CALL 前導，§10 已知现象）。Java 側：`FloatingViewService.java:2956 timer.schedule(new C0786(), 0L, 1000L)`，`C0786.run() { if (heartbeat(ctx)) return; System.exit(0); }`（patch#26 把 exit(0) 改 nop，plugin_init_analysis §5）→ **heartbeat 每秒跑一次 → 每次跑 prog29 → 每次 dial 27042 → ECONNREFUSED** = gate_hunt §7 thread 25774 的 ~1Hz 观测 ✓。fwmarkd unix connect = Android netd 對新建 AF_INET socket 的 fwmark 查询（伴随现象，非 libhelper 逻辑）。

**換算勘误**：27042 = **0x69A2**（不是 0x6982）→ htons = 0xA269 → packed = 0xa2690002。dbg_snr1 最初扫 0x6982/0x8269 故 0 hits；packed scan（dbg_snr5/7）才抓到。**全 libhelper 唯一的 packed sockaddr immediate = prog29 这两个**（31 程序扫描确认）。

### 3.2 6444 = Java-only 装饰（libhelper 零足跡）

- u32 0x192c（6444 host-order）：**0 hits**（全檔）。
- packed {AF_INET, htons(6444)=0x2c19} = 0x2c190002：**0 hits**。
- 字串 "6444"：0 hits（plugin_init_analysis §2 已知「6444 不是字串」——那是 plugin 侧；libhelper 侧连数值都没有）。
- 檔內 5 個 `2c 19` byte-pair（dbg_snr2）：0x1db9c1（`0f 84` je rel32 displacement）、0x2a6cd3（`e8` call rel32）、0x5d697c/0x6d7758（`e9` jmp rel32 = cluster trampoline → interpreter）、0xb3a8d（**pair-table 巧合**：0xb3a88 的 pair (0x622d0, 0x2c19b8) 的第二元素高位组成 `2c 19`）——全部非 port。
- DEX 侧：classes.dex 有 0x192c u32 ×7（m4273(6444,…) call-site const）✓。
- **结论**：native_analysis §3.3A「6444 是 libhelper native 内的立即數」與 §7-4「改 port 需動 libhelper 立即數」**皆錯**——libhelper 沒有 6444 可改；port 在 Java call sites（被丢弃）與 native records（prog5 不用）兩端都不存在。gate_hunt R5「libhelper 的 6444 dial 邏輯」措辭一併修正：**libhelper 唯一的 TCP dial = prog29 的 27042**。

### 3.3 @lmv3eng = prog5 的 live transport（§2.2 已證）

7 個 runtime-decoded bytes + sa_family=1 + addrlen=10 + connect/send/recv/close。名字来源 = plugin 侧同一個 `lmv3eng`（plugin_init_analysis §3.4 簽章字串 / gate_hunt §3 abstract unix socket 名）——**bot 與 game 兩侧各自硬編/解出同一個名字**，不經 config 传递（libload 不傳參，libload_analysis §4.1）。

### 3.4 裁决：two programs, two transports, zero shared config

| 観測 | 程序 | transport | 频率 | 结果 |
|---|---|---|---|---|
| thread 25829：socket→connect(@lmv3eng,10)→115B→95B→close | **prog5**（nativeSendRequest） | AF_UNIX | ~1.05s（m4626 cmd-101 轮询 + C0755 getters） | **成功**（live） |
| thread 25774：socket→connect(127.0.0.1:27042,16)→ECONNREFUSED + fwmarkd | **prog29**（heartbeat/launch/initialize 探针） | TCP 27042 | ~1s（C0786 1000ms timer） | 拒绝（tolerated） |
| Java `m4273(6444, req)` | —（无 native 足跡） | — | ~95 call sites | port 被丢弃 |

- **不是** one-program-two-sockets（prog5 只有 1 個 socket；prog29 的 2 個 socket 是同一探针的两次尝试/两个 IP）。
- **不是** config-driven（libhelper 侧）：prog5 的 family/addrlen/name 与 prog29 的 packed port 全是 records 立即數/解碼 bytes；唯一 config-driven 的閘在 **plugin 侧**（SSO string→AF_UNIX gate 0x2ea3e8、port slot→TCP 分支，gate_hunt §4/§9）。
- 历史解读：6444 = Java 时代 TCP port 残留（装饰）；27042 = engine 探针 port（heartbeat 健康检查，dead-end）；@lmv3eng = 现行 transport。**三者在同一 build 并存，只有 unix  carrying traffic**——與 gate_hunt verdict（R1/R2/R5）一致，且把「libhelper 的 6444 dial」进一步清零。

---

## 4. Fix options（任務 #4，ranked）

前提：**這些 fixes 都不解 title freeze**——gate_hunt/c0755_feed 已证 transport 活著（95B 有問有答）、freeze = content gate（cmd 101 樹空 → m6026 null；cmd 3 isReady；cmd 201 zone==1）。以下按「消滅/修復 dead-end dials」的性價比排序：

### (a) Patch libhelper bytes —— 最便宜，但分三小项

- **a1（27042→6444）**：prog29 rec540/557 的 packed imm `0xa2690002 → 0x2c190002`。Encrypted pool 位置（XOR keystream K1=0xFB、K2=0x91，`enc[p]=plain[p]^((K2*(i*56+p)+K1)&0xff)`）：
  - rec540 A-q3 @ fileoff **0x85e0f4**（enc `e5 78 60 38 2b bc 4d de`）→ diff bytes **0x85e0f6: 0x60→0x10**、**0x85e0f7: 0x38→0xb6**
  - rec557 A-q3 @ fileoff **0x85e4ac**（enc `1d b0 28 70 63 f4 85 16`）→ diff bytes **0x85e4ae: 0x28→0x58**、**0x85e4af: 0x70→0xfe**
  - **但**：plugin 也不 listen 6444（port slot=0，gate_hunt §4）→ 単改 a1 仍 ECONNREFUSED（只是换了个死胡同）。必须与 (c) 配套。
- **a2（AF_UNIX-first / 修 nativeSendRequest）**：**無需 patch**——prog5 已經是 pure AF_UNIX，無 family 分支、無 port、無 fallback 可改。若想要「TCP 優先、unix fallback」之類的新行為，才需要插入分支（新 records = 大改，不建議）。
- **a3（nop 探针，最便宜）**：把 prog1/prog3/prog4 **rec11 的 CALL prog29** 改 nop（或 prog29 entry 直接回 1）→ 消滅 1Hz ECONNREFUSED + fwmarkd 噪声；探针结果只餵 tolerated-fail 路徑（rec568-571），零行为风险。3 处 ×1 record。
- **SHA-256 gate 注意**：改 libhelper 需同步改 C1972 的硬編碼哈希（dex 側，native_analysis §7-3）——a1/a3 都触發。

### (b) Java-side fallback —— 不可能（justify）

- `m4273(int i, Object obj)` 把 i 丢掉（SocketUtils.java:13）；`nativeSendRequest(String)→String` 签名**無 port/path 参数** → Java 無法注入 transport 选择。
- transport 全部在 prog5 的 encoded records：family=1（w=2 store）、addrlen=10、7 個 decoded name bytes、send(strlen)/recv(256) —— Java 唯一杠杆 = **request 字串内容**（cmd id，C0755 已用）與 C0786 的 exit 行为（patch#26 已 nop）。
- 若要「Java 可選 transport」＝改 native 签名（多一个 int/String 参数）→ 動 dex + wrapper + records = 大改；收益仅為装饰性的 6444。**判死**。

### (c) Plugin-side：讓 plugin 也 listen TCP —— 最贵，但唯一真修

- 現状：plugin server struct `[+0]=port slot 0`（6444/27042 從未填入）、`[+0x20]=SSO "lmv3eng"`（len 7 < 0x6c）→ gate 0x2ea3e8 選 AF_UNIX（gate_hunt §4/§9）。port 来自 config struct `[x23]`（htons，plugin_init_analysis §4.2），但 **libload handshake 不傳參**（libload_analysis §4.1）→ slot 永远 0。
- 要让 TCP 分支活：patch libplugin64（ARM64、K2 重包、gate 在 segment[2]）做 (i) 填 port slot（6444 或 27042）+ (ii) 绕開/延伸 gate（dual-listen：unix + TCP）。成本最高。
- **最省的 (c) 变体**：**讓 plugin listen 27042**（與 prog29 硬編对齐）→ **零 libhelper patch** 即消 ECONNREFUSED（heartbeat 探针变 success）。若同时想要 6444 有意義，才做 a1（27042→6444）+ listen 6444。

### 排名总结

1. **a3**（nop 探针）—— 3 records，消噪声，零风险。
2. **c-27042**（plugin listen 27042）—— 无 libhelper patch，探针变活；但 27042 本身也是 vestigial（值不值全看 lead）。
3. **a1 + c-6444**（patch 4 bytes + plugin listen 6444）—— 讓「6444」这个符號真正落地；两处改动 + SHA gate。
4. **a2 / b** —— 无事可做 / 不可能。
5. **全部以上都不解 freeze**——freeze 的最小解凍集在 content 侧（c0755_feed §9：cmd 101 树 + cmd 3 ready + cmd 201 zone==1）。

---

## 5. Cross-refs（任務 #5）

### 5.1 gate_hunt.md（struct dump / strace）

| gate_hunt 観測 | 本報告对应 |
|---|---|
| server struct `[+0]=0`（port slot=0，6444 從未填入） | plugin 侧 config 无 port → TCP 分支未選；libhelper 侧唯一 packed port = prog29 的 0xa2690002（27042）——**两侧都没有 6444** |
| `[+0x20]=0x0E` SSO tag + `[+0x21]="lmv3eng"` → gate 0x2ea3e8 → AF_UNIX | prog5 的 connect target 同名（7 decoded bytes），但 prog5 **无条件** unix（无 gate——gate 只在 plugin 侧） |
| `[+0x38]=live listen fd`、accept4 ~1.05s | server = plugin；client = prog5（thread 25829） |
| thread 25774 `connect(27042)→ECONNREFUSED` + fwmarkd | prog29（packed 0xa2690002）经 C0786 1000ms timer（FloatingViewService.java:2956）；fwmarkd = netd marking |
| thread 25829 `connect(@lmv3eng,10)` 115B→95B→close | prog5 rec983-1264：socket(1,1)/family=1/addrlen=10/send(strlen)/recv(256)/close |
| R5「libhelper 的 6444 dial、bot 的 27042 dial 皆 dead-end」 | 修正：libhelper 的 dial 只有 27042（prog29）；6444 dial 从未存在（Java 装饰） |

### 5.2 plugin_init_analysis.md

- §3.4 簽章字串 `lmv3eng`（+salt/secret/timestamp）＝plugin 侧同一個名字；sign 由 native 算（Java sign 欄位从不赋值）→ 与 prog5 的 unix name 同源不同用（一个是签章、一个是 socket 名）。
- §4.2 port 6444 来自 config struct `[x23]`（htons，非字串非 mov 立即數）＋ libload 不傳參 → port slot=0（gate_hunt 已证）→ 本報告 §4(c) 的 patch 位置。
- §5 patch#26（C0786 heartbeat false→exit(0) 改 nop）＝本報告 §3.1 的 1Hz 探针循环不被 exit 中斷的原因。
- §2「6444 不是字串（數值，來自 config）」＝plugin 侧结论；libhelper 侧更彻底（连数值都没有）。

### 5.3 c0755_feed.md

- §2/§7：115B = 序列化请求（"k1nV3B9neV…"）、95B = 小回应（C2011 91B/C2010 30B/C2012 20-47B）→ prog5 的 send(strlen)/recv(256) single-chunk ✓；C2017 滿填 652B 需多 chunk → rec1132-1192 重組迴圈的存在意义 ✓。
- §9：1Hz traffic = m4626 cmd-101 轮询、同一 transport 同一 native（nativeSendRequest）✓；freeze = content（m6026 null / status≠success / zone≠1），非 socket ✓ —— 与本报告 §4「fixes 不解 freeze」一致。
- §4 表：port 参数 6444「Java 端未使用」✓ 本报告进一步证 native 端也無 6444。

### 5.4 native_auth_analysis.md（修正汇总）

| 原文 | 修正 |
|---|---|
| §1.4 pool 列表（28 项） | 实為 31：漏 0x72a7e8（prog2）、0x7ad240（prog6）、0x7b8168（prog7） |
| §3.3A「6444 是 libhelper native 内的立即數」 | 6444 在 libhelper 零足跡；Java call-site 装饰 |
| §5「nativeSendRequest candidate = 0x72a7e8（69 rec）」 | = **prog5 / 0x780d90（3235 rec）**；0x72a7e8 = 内部 helper（getuid/newfstatat/snprintf/dladdr/strstr，無 socket） |
| §6「heartbeat = 0x85de18（56 rec mutex bool）」 | FVS.heartbeat = **prog3 / 0x72b808（2469 rec）**；0x85de18 = 内部 bool helper（無直接 t5 呼叫點） |
| §7「sendAuthSync/getBackup/postBackup 归属未定」 | AuthService[0] fn=0x12e540→prog6（0x7ad240）；Verify[0/1] fn=0x130650/0x131190（小 x86 fn）；大程序归屬仍需逐一軌跡（本報告未展开） |
| §9 idx 表 | 补：idx 21=snprintf@0x3c1900、22=dladdr@0x3c1910、33=send@0x3c19b0、35=recv@0x3c19d0、36=__errno@0x3c19c0（dbg_snr3 全 251-symbol map） |

### 5.5 其他

- botloop_analysis.md：m4667/m4626/f4266 gate 鏈 —— content 侧 freeze 机制（本報告 §4 前提）。
- native_analysis.md §3.3B「core 程序 socket：port = 随机 6000-9999」：未在本報告验证（屬 libengine/另一层）；注意不要与 27042/6444 混 THREAD。
- 天堂M助手+1209-報告.md §249：「bot thread dial TCP 27042 → ECONNREFUSED ~1s」＝prog29 ✓。

---

## 6. 证据索引

| 檔案 | 内容 |
|---|---|
| `tools\dbg_snr1.py` / `dbg_snr1_out.txt` | TBL 31 entries + Y metadata blocks（wrapper/thunk/t1/t2 per prog）+ E9 wrapper scan（31 wrappers ↔ 31 first-clusters 全配对）+ 全程序立即數掃描（6444/27042/htons 变体 0 hits） |
| `tools\dbg_snr2.py` / `dbg_snr2_out.txt` | prog2（0x72a7e8）全 69 rec + CALL 解析（syscall×3/snprintf×2/dladdr/strstr×2）+ 0x2c19 hits context（4 disp + 1 pair-table） |
| `tools\dbg_snr3.py` / `dbg_snr3_out.txt` | PLT 251-symbol map（JMPREL relocs ↔ stubs）+ per-program PLT census（prog5/prog29 的 socket-family 计数来源） |
| `tools\dbg_snr4.py` / `dbg_snr4_out.txt` | 模拟器跑 prog2（syscall 102/262 + snprintf + dladdr，無 socket）/prog5（早夭 @0xb9）/prog29（open/read/strstr/time/getpid）/prog0 + wrapper-qword 全扫描（t1/t2/TBL-Y 三处，无 plan-table 外洩） |
| `tools\dbg_snr5.py` / `dbg_snr5_out.txt` / `dbg_snr5_prog5_allrecs.txt` | **plan table 0x2f88 全表（12 natives + 第二組 entries）** + prog5 全 3235 rec dump + socket/connect/send/recv context + nested-call graph（prog29 ← prog1/3/4 rec11） |
| `tools\dbg_snr6.py` / `dbg_snr6_out.txt` | prog5 EXIT/JNI env calls/fopen block + helpers 0x145130（gettimeofday 状态机）/0x359b50（tagged-string prep）/0x358a40（substring/clamp）反汇编 |
| `tools\dbg_snr7.py` / `dbg_snr7_out.txt` | prog29 EXIT + post-connect（rec565-640：tolerated-fail + hash 常數区）+ file-parsing call sites（open/read/fopen/fgets/strstr×12） |
| `tools\dbg_snr8.py` / `dbg_snr8_out.txt` | name/sig encoded-block 检查（arr3 间距 18B = len+1 ✓；sig 三-way 共享 ✓）+ **a1 patch offsets（0x85e0f6/f7、0x85e4ae/af）** |
| `jadx-out\...\util\SocketUtils.java` | m4273 丢 port（:12-14）、native 签名（:9） |
| `jadx-out\...\service\FloatingViewService.java` | :2956 `timer.schedule(new C0786(), 0L, 1000L)`；C0786.run = heartbeat→exit(0)（patch#26 nop）；:2357 native heartbeat |
| `jadx-out\...\plugin\C0755.java` | 95 getters → m4273(6444, req)（94-1010 行族） |

> 一句話：**nativeSendRequest = prog5（pool 0x780d90，3235 rec）——純 AF_UNIX @"lmv3eng" one-shot client（connect addrlen=10、send strlen、recv 256、115B/95B single-chunk、無 port 無 TCP）；27042 = prog29 的 packed 0xa2690002 heartbeat 探针（C0786 1Hz，ECONNREFUSED tolerated）；6444 = Java call-site 装饰（libhelper 零足跡）——三目標三程序，只有 @lmv3eng 活著，fix 全在 content 侧之外。**