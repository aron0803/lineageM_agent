# plugin_init_analysis.md — libplugin64.so（天堂M助手+ 插件本體）init / server-start 逆向

- **日期**：2026-12-15（唯讀分析；本檔 + `decrypted/libplugin64*` + `tools/pinit_*.py` + `pinit_*_out.txt` 為寫入產物）
- **目標**：`assets/ingame/libplugin64.bin`（= `native/assets_libplugin64.bin` = `jadx-out/resources/assets/libplugin64.bin`，三者 md5 相同 `46bea899…`）以 **K2** 重解 → ARM64 ELF 真身；ELF 結構、字串加密Scheme、6444 server-start 路徑、以及「.so 已 mapped 但 6444 無 listener」的失效 gates。
- **工具**：python（capstone 5.0.7、struct、re、pickle）；ELF/dynsym/reloc 手動解析；PLT/call-site/adrp 交叉引用；init_array 子表 decryptor 還原。腳本見 §7。
- **交叉檔案**：`v2_log.txt`、`native_analysis.md`、`plugin_analysis.md`、`天堂M助手+1209-報告.md`（§4.1–4.3）。

---

## 0. 10-line summary（lead 索取）

1. **K2 重解驗證**：`rc4(K2)(assets_libplugin64.bin)` → 7,472,064 B、magic `7f454c46` OK、ELF64 **AArch64(e_machine=183) ET_DYN**、整檔 entropy **6.5723**（前 64K 3.05）；md5 `74665eea2536f354deb8ee08b3942e5d`。舊 `decrypted/libplugin64`（K1∘K2 噪聲，entropy 8.0）已改名 `libplugin64_rc4k1.bin`，`decrypted/libplugin64`+`libplugin64.so` 現在都是 K2 真身。
2. **ELF 結構**：section headers 僅 4 條（NULL/`.dynamic`/`.dynstr`/`.shstrtab`）＝**stripped**；12 program headers＝**7 PT_LOAD**（+PHDR/DYNAMIC/RELRO/EH_FRAME/STACK）→ 正好解釋 `/proc/PID/maps` 的 **×7 entries**（7 個 PT_LOAD 全 mapped，dlopen 成功）。
3. **dynsym**：`.hash` nchain=**220**（9 defined + 210 undefined imports + null）。defined＝`_binary_libAK_arm_so_start/end/size`（內嵌 libAK_arm，173,288 B @file 0x61c8ca）+ 6 個 `__ndk1::function` typeinfo。undefined＝完整 libc/pthread/dl/**TCP server 堆疊**（socket/bind/listen/accept/connect/send/recv/poll/setsockopt/fcntl/shutdown…）。plugin_analysis 的「224」為略高估；實測 220。
4. **字串加密 scheme = splitmix64 per-byte XOR**（不是 RC4、不是單字節 XOR）。init_array[0–3] 四個 decryptor 函式，對 4 條字串表**逐位元組 in-place 解密**：`plain[i] = enc[i] ^ (splitmix64fin(seed + i·0x9E3779B97F4A7C15) & 0xFF)`，mixer 常數 `0xBF58476D1CE4E5B9`/`0x94D049BB133111EB`。共 **299 條子表**（init0=285、init1=11、init2=2、init3=1），**還原 256+ 條 NUL 字串**。
5. **字串內容**（執行期才解開，檔內無明文）：base64/hex alphabet、AES 錯誤訊息、**libhelper SHA-256**（`75a9a4d8…`/`19c9c7d6…`，印證 native_analysis §3.2）、cocos2d-x/spine/Lineage C++ typeinfo（hook 目標）、`AKHookFunction`/`AKPatchMemory`/`/data/local/tmp/libAK_arm64.so`/`liblineage_sharedcpp.so`/`/proc/self/maps`、JSON 協定鍵（cmd/timestamp/sign/status/message/**success**/**failed**/activated/isReady/timeout/errorID + "connection closed"/"Signature failed."/"thread locked"/"unknown command"）、簽章驗證（salt `!242vLyzwu-8qog-tofh*bkNJrCQcteJ`/secret/timestamp/`lmv3eng`）、**全部 C2017 快照欄位 + C1791 設定欄位**（與 plugin_analysis §3.2/3.3 逐字吻合）、UI overlay 控件名（Btn_Target_HP_Bar/Text_Coordinate/SceneTypeMain…）。`127.0.0.1` 是字串 @0x62731a；**`6444` 不是字串**（數值，來自 config）。
6. **server-start 路徑**：`init_array[6]`(0x285518) → **pthread_create**(thread=0x285604) → `b 0x65c000`（**segment[9]**，64KB stack frame）→ 0x6ef4a4 → 0x6ef7d0（hot dispatch）。Listener  setup 在 segment[2] server 區（0x2ea34c）：`socket(AF_INET,SOCK_STREAM,IPPROTO_TCP)` + `setsockopt(SO_REUSEADDR)` + `bind(fd, {AF_INET, htons(port), inet_aton(ip)}, 16)` + `listen(fd, backlog)`；listen fd → `[struct+0x38]`，struct ptr → 全域 **[0x654378]**。Accept wrapper 0x2eabf8（`accept([struct+0x38])`→malloc 0x20 conn record）；accept-loop driver 0x29cddc 讀 [0x654378] 迴圈 accept（與 seg[9] 0x6de164 ping-pong）。
7. **port 6444 來源**：config struct `[x23]`（`rev`+`lsr#16` = htons）；IP 來自 tagged config 欄位 `[struct+0x20/0x28]`（inet_aton）；backlog `[struct+4]`。PLT 208 stubs @0x5abfb0+（`adrp x16/ldr x17,[x16,#lo]/add/br x17`）。
8. **gates（dlopen 時）**：init[4] `getauxval(AT_HWCAP)`bit8 + `__system_property_get("ro.arch")` strncmp **"exynos9810"** → flag@0x6580e0（SoC/arch 偵測）；init[5] property+getauxval → flag@0x6580e8；init[8] atomic once-flag@0x654c00；init[9] `getenv("OPENSSL_armcap")`(null→getauxval) → flag@0x654da4（BoringSSL ARM feature gate）；server 內 tagged-config `cbz` gate（null→alternative bind path）；全域 0x654bc0/bc4/bd0/bd4 = Obfuscator-LLVM 控制流扁平化 predicate（非真 gate）。
9. **失效模式排名**（.so mapped ×7 但無 6444 listener）：①**service thread 沒起來/ thread 上限**（cgroup "No space left on device"→pthread_create 失敗）②**houdini/ARM-bridge 髒状态**（seg[9] arm64 入口 crash 或 ro.arch/OPENSSL_armcap 偵測錯→gate 走錯）③**runtime dlopen libAK_arm64.so 失敗**（/data/local/tmp cleanup race→hook engine 缺→server thread 在 bind 前 abort）④**[0x654378] listener ptr 被 teardown 置 null 後未重建**⑤config/handshake gate（port≠6444 或 config null）⑥lazy-first-connection（弱）⑦一般 /data/local/tmp race（併入③）。Patch#26（heartbeat exit→nop）前後皆無 6444 → **非 auth/re-inject 觸發**，與 ①②③ 一致。
10. **本體指紋**：內嵌 **libAK_arm.so**（AndHook 引擎，ARM 版）+ BoringSSL 4.1.0 + curl 7.51.0 + jsoncpp + 完整 TCP server；插件＝遊戲內 6444 JSON server + libAK hook（cocos2d/spine/Lineage）+ 遊戲內 UI overlay 繪製 + 簽章驗證。x86_64 機上經 native_bridge/houdini 跑 ARM。

---

## 1. K2 重解與驗證

| 項 | 值 |
|---|---|
| K2（64 B，libload_x64 `.rodata` @0x79900，緊鄰 `/data/local/tmp/libplugin64.bin`@0x798E0） | `92G8ndJBurUaujnoMyMkD@72D4ncR@ps3k3dJyfnmco8e-tkK@Rn6iFmd-VWvFB3` |
| 輸入 | `native/assets_libplugin64.bin` 7,472,064 B，md5 `46bea8998738ad6ef7ac0c3869947249` |
| `rc4(K2)(input)` | 7,472,064 B，md5 `74665eea2536f354deb8ee08b3942e5d` |
| head 16 B | `7f 45 4c 46 02 01 01 00 00 00 00 00 00 00 00 00` → **ELF magic OK** |
| ELF | class=2(64) data=1(LE) **type=3(ET_DYN)** **machine=183(AArch64)** entry=0x0 flags=0 |
| entropy | 整檔 **6.5723**；前 64K **3.0488**（對照：舊 K1∘K2 噪聲 entropy 8.0） |

**層數結論**（印證 plugin_analysis §1.4）：資產 `libplugin64.bin` = **單層 RC4(K2)**。舊 `decrypted/libplugin64` 是「對 native 檔多套一層 K1」的產物（rc4(K1)∘rc4(K2)(ELF)，entropy 8.0、無 magic）。本次：
- `decrypted/libplugin64` ← **覆寫為 K2 真身 ELF**
- `decrypted/libplugin64.so` ← K2 真身（同 md5，方便參照）
- `decrypted/libplugin64_rc4k1.bin` ← 舊 K1∘K2 噪聲（保留參考）

`decrypted/libload_x64` 回驗：K2 字面值存在 @file off **0x79900**，上下文 `…/data/local/tmp/libplugin64.bin\0<K2>\0/data/local/tmp/libplugin64.so\0w\0/data/local/tmp/libAKx64.so\0AK…`（libload 用 K2 解 bin、寫 .so、展開 libAK）。

---

## 2. ELF 結構

### 2.1 Section headers（stripped）

僅 **4 條**（shnum=4, shstrndx=3）：

| # | name | type | flags | addr | off | size |
|---|---|---|---|---|---|---|
| 0 | (null) | 0 | 0 | 0 | 0 | 0 |
| 1 | `.dynamic` | 6 | RW | 0x6216f0 | 0x6196f0 | 448 |
| 2 | `.dynstr` | 3 | R | 0x20f4 | 0x20f4 | 2,649 |
| 3 | `.shstrtab` | 3 | R | 0 | 0x7202a0 | 28 |

無 `.symtab`/`.text`/`.rodata`/`.data` section header（全被剝）；靠 **12 個 program headers** 定位。`.dynstr` 2,649 B = 219 個符號名。

### 2.2 Program headers（12 條 = 7 PT_LOAD）

| # | type | flags | off | vaddr | filesz | memsz | 内容判讀 |
|---|---|---|---|---|---|---|---|
| 0 | PT_PHDR(6) | R | 0x720000 | 0x720000 | 672 | 672 | phdr 表自身 |
| 1 | PT_LOAD | R | 0x0 | 0x0 | 2,601,204 | 2,601,204 | hdr+dynsym+dynstr+**rela**+明文庫字串(.rodata) |
| 2 | PT_LOAD | **RX** | 0x27b100 | 0x27f100 | 3,333,040 | 3,333,040 | **主 .text** + .rodata + .eh_frame + **PLT@0x5abfb0+** |
| 3 | PT_LOAD | RW | 0x5a8cb0 | 0x5b0cb0 | 467,432 | 467,792 | .data/.got/.bss（+GNU_RELRO） |
| 4 | PT_LOAD | RW | 0x61aea0 | 0x626ea0 | 183,272 | 203,408 | .data + **內嵌 libAK_arm** + **字串表 0x626ee0/0x6288xx** |
| 5 | PT_DYNAMIC | RW | 0x6196f0 | 0x6216f0 | 448 | 448 | .dynamic |
| 6 | PT_GNU_RELRO | R | 0x5a8cb0 | 0x5b0cb0 | 467,432 | 467,792 | relro |
| 7 | PT_GNU_EH_FRAME | R | 0x1cc480 | 0x1cc480 | 110,468 | 110,468 | eh_frame |
| 8 | PT_GNU_STACK | RW | 0 | 0 | 0 | 0 | |
| 9 | PT_LOAD | **RX** | 0x64c000 | 0x65c000 | 776,560 | 776,560 | **segment[9]：service/accept-loop 熱區**（thread body 0x65c000、dispatch 0x6ef4a4/0x6ef7d0、accept-loop 0x6de164） |
| 10 | PT_LOAD | RX | 0x70c000 | 0x71c000 | 1,960 | 1,960 | 小型 RX（trampoline/veneer） |
| 11 | PT_LOAD | RW | 0x720000 | 0x720000 | 672 | 8,192 | phdr 頁 + .bss 延伸 |

**7 個 PT_LOAD = `/proc/PID/maps` 的 ×7 entries**（每个 load segment 一條 map）。→ 「.so IS mapped ×7」= **dlopen 成功、7 段全載入**；失效发生在 mapped 之後（thread/gate/dlopen），非載入失敗。

> 注意 **雙 RX text 區段**：segment[2]（3.3MB，setup + 靜態庫 BoringSSL/curl/jsoncpp/libAK + PLT）與 segment[9]（776KB，service/accept 熱迴圈）。init[6] thread body 與 accept-loop body 都在 **segment[9]**（arm64，經 houdini）；setup/accept wrapper 在 segment[2]；兩者以 `b`/`blr` ping-pong（0x29cddc→`b 0x6de164`；0x285604→`b 0x65c000`）。

### 2.3 dynsym（220 = 9 defined + 210 undefined + null）

`.hash` nbucket=220 **nchain=220**；SYMTAB @0x308、STRTAB @0x20f4(2649B)、SYMENT=24。

**Defined（9）**：
- `_binary_libAK_arm_so_start` = 0x6288ca、`_binary_libAK_arm_so_end` = 0x652d32、`_binary_libAK_arm_so_size` = **0x2a468 (173,288 B)** → 內嵌 **libAK_arm.so**（AndHook 引擎 ARM 版）。ELF magic 實測在 **file off 0x61c8ca**（type=3 machine=183）。
- 6 個 `_ZTIN/_ZTSNSt6__ndk110__function6__baseIF…E`（`__ndk1::function<void>/void(int)/void(void*,std::string&)` 的 typeinfo/typeinfo-name，shndx 17/10）。

**Undefined imports（210）**：完整 **TCP server 堆疊** + libc/pthread/dl：
`socket bind listen accept connect send recv sendto recvfrom sendmmsg recvmmsg poll shutdown setsockopt getsockopt fcntl ioctl getsockname getpeername getnameinfo inet_addr inet_aton inet_ntop freeaddrinfo getaddrinfo gai_strerror` · `pthread_create join detach attr_* cond_* mutex_* rwlock_* key_* once self exit equal` · `dlopen dlsym dlclose dlerror dl_iterate_phdr` · `mmap mprotect munmap madvise memfd_create mlock posix_memalign` · `open read write close fstat stat opendir readdir closedir fopen fclose fread fwrite fseek ftell feof fileno remove` · `getauxval getenv __system_property_get syscall sysconf getentropy clock_gettime gettimeofday nanosleep usleep time` · `sigaction signal abort exit android_set_abort_message openlog syslog closelog` · 大量 libc（string/wchar/locale/ctype/math）。

> 對照 plugin_analysis §2.3「224 個動態符號」：實測 **220**（nchain）。219 個具名（9 def + 210 undef）。

### 2.4 PLT（208 stubs @0x5abfb0+）

`.rela.plt`(JMPREL @0xa5cc0, 208 條, R_AARCH64_JUMP_SLOT=**1026**)。PLT stub 格式（关键：adrp 與 ldr/br **暫存器不同**）：
```
adrp x16, #0x622000        ; GOT page
ldr  x17, [x16, #lo]       ; 函式指標 -> x17
add  x16, x16, #lo         ; GOT slot addr
br   x17                   ; tail jump
```
首 stub @0x5abfb0 = `__cxa_finalize`（GOT 0x622818）。208 stub 全部映射成功（call-site 交叉引用見 §4）。`.rela.dyn`：RELATIVE(1027)×27,818（ASLR self-reloc）、ABS64(257)×9、GLOB_DAT(1025)×7。

---

## 3. 字串加密 Scheme = splitmix64 per-byte XOR

### 3.1 發現過程

- 全檔 plaintext 掃描：`127.0.0.1`/`6444`/`plugin`/`heartbeat`/`activated`/`isReady` **0 命中**；`listen`/`accept`/`socket`/`timestamp`/`sign`/`status`/`message` 僅存在於 **明文庫字串區**（0xA0000–0xE8000：BoringSSL `../openssl-4.1.0/crypto/…`、curl、jsoncpp）與 `.dynstr`。→ 插件自身字串是**執行期解密**。
- 單字節 XOR sweep（256 keys，全檔 printable-run 計數）：最佳 key 0x7b 僅 157,724 runs，**無突出 key** → 排除單字節 XOR。
- **init_array**（DT_INIT_ARRAY=0x6216a0，10 條，经 R_AARCH64_RELATIVE addend 還原；檔內 slot 全 0）：
  - `[0] 0x2cdd28`、`[1] 0x2e79f0`、`[2] 0x2eae70`、`[3] 0x2ebe10` = **四個 splitmix64 字串 decryptor**
  - `[4] 0x5a7274`、`[5] 0x5a75dc`、`[9] 0x398c6c` = arch/property/env gate（§4.4）
  - `[6] 0x285518` = **pthread_create（service thread）**
  - `[7] 0x2d6038` = strlen(0x626fb8)+setup；`[8] 0x305844` = atomic once-flag(0x654c00)

### 3.2 演算法

每個 decryptor 函式對其字串表反復執行同一迴圈（以 init[0] 第一個子表為例，0x2cdd28）：
```
x15 = 0x9E3779B97F4A7C15   ; golden-ratio（函式入口設定一次，全函式共用）
x14 = 0xBF58476D1CE4E5B9   ; splitmix64 mixer-1
x13 = 0x94D049BB133111EB   ; splitmix64 mixer-2
w9  = 0                    ; i
x12 = <table va>           ; adrp+add（每子表不同）
loop:
  w11 = byte[x12 + i]
  x8  = seed + i*x15                        ; madd x8, w10(=i), x15, x8(seed)
  x8 ^= x8 >> 30 ; x8 *= x14 ; x8 ^= x8>>27 ; x8 *= x13 ; x8 ^= x8>>31   ; splitmix64 finalizer
  byte[x12 + i] = w11 ^ (x8 & 0xFF)         ; eor w8, w11, w8 ; strb
  i++ ; if i < LEN goto loop                 ; subs w8,w9,#LEN ; b.lo
```
即 **`plain[i] = enc[i] ^ (splitmix64fin(seed + i·GOLDEN) & 0xFF)`**，每子表自帶 `(table_va, seed, LEN)`，**in-place 解密**（表在 RW segment[4]，dlopen 時还原）。`seed` 由 `mov x8,#lo; movk x8,#16; movk x8,#32; movk x8,#48` 組成。

### 3.3 子表統計與還原結果

| decryptor | fn addr | table reg | 子表數 | 範例 |
|---|---|---|---|---|
| init[0] | 0x2cdd28 | x12 | **285** | base64 alphabet@0x626ee0(len65)、JSON keys、cocos typeinfo、… |
| init[1] | 0x2e79f0 | x12 | 11 | `0123456789ABCDEF`(hex)@0x628870 |
| init[2] | 0x2eae70 | x13 | 2 | `basic_string`@0x6288b5 |
| init[3] | 0x2ebe10 | x13 | 1 | (binary/short)@0x6288c2 |

**共 299 子表，還原 256+ 條 NUL 字串**（`tools/pinit_substr.py` → `pinit_substr_out.txt`）。表區：0x626ee0–0x627xxx（主表，init[0]）+ 0x6288xx（init[1-3]，緊鄰內嵌 libAK @0x61c8ca）。

### 3.4 字串內容分類（證據）

| 類別 | 範例（@vaddr） |
|---|---|
| alphabet / 編碼 | `ABC…xyz0123456789+/`(0x626ee0)、`0123456789ABCDEF`(0x628870)、`%02x` |
| AES 錯誤 | `AES key must decode to 16, 24, or 32 bytes`(0x626f21)、`IV must decode to 16 bytes`、`Invalid AES-CBC ciphertext length`、`Cannot create AES context` |
| **libhelper 完整性雜湊** | `75a9a4d8182e8cdc8285709cb540f812c62bba5c5b3c0d4ffe1274881524fdf0`(0x626fb8)、`19c9c7d6f2224ed3a443b35b72f2a81f6c3805f94148fae2200cbd9b1e915e0c`(0x626ff9) → **印證 native_analysis §3.2**（arm64/x86_64 libhelper SHA-256） |
| hook 目標 typeinfo | `N5spine17SkeletonAnimationE`、`N7cocos2d5SceneE`/`4NodeE`/`6SpriteE`/`18ParticleSystemQuadE`/`13ProgressTimerE`、`N7cocos2d2ui*`(6Layout/4Text/10TextBMFont/6Button/8CheckBox/9ImageView/8ListView/10LoadingBar/10ScrollView/8PageView/10TabControl)、`N7Lineage13QuickItemSlotE`、`N7Lineage14QuickSpellSlotE` |
| libAK / 載入 | `AKHookFunction`、`AKPatchMemory`、`/data/local/tmp/libAK_arm64.so`(0x627280)、`liblineage_sharedcpp.so`(0x627268)、`/proc/self/maps`、`JNI_OnLoad`/`JNI_OnUnLoad`(libAK 區) |
| JSON 協定鍵 | `cmd`/`cmd=`、`timestamp`/`;timestamp=`、`sign`/`;salt=`/`;secret=`、`status`、`message`、`**success**`/`**failed**`、`activated`、`isReady`、`timeout`、`errorID`、`data`、`type`/`name`/`index`、`pointer`/`mode`/`action`/`toggle` |
| 協定錯誤/狀態字串 | `connection closed`、`Signature failed.`、`thread locked`、`unknown command`、`request too large`、`too many items`、`unknown map`、`map loading`、`system not exist`/`manager not exist`/`buff card system not found`/`trial tower system not found`/`spell manager not found`/`shop not found` |
| 簽章驗證 | salt `!242vLyzwu-8qog-tofh*bkNJrCQcteJ`、`lmv3eng`（+ secret/timestamp）→ Java 側「sign 欄位從不赋值」的 native 補完 |
| **C2017 快照欄位** | maxHP/curHP/maxMP/curMP、`x`/`y`、zoneID/worldID/serverID、mapName、level、exp、targetID/targetType、`self`/`auto`、duel、fishingStage、equipSet、appellationID、earthObjectID、leaf、selectID/selectType、masterGroupID(2/3)、party*(partyInviter/partyInviterServerID/partyTargetKey)、zone、recvTimer → **與 plugin_analysis §3.2 C2017 逐字吻合** |
| **C1791 設定欄位** | monsterAttackList/monsterFilterList/monsterIgnoreList/monsterPriorityList/monsterAutoList、itemFilterList、hideSpellSprite/hideParticles/hideParticlesOption/hideMagicDoll/hideAppellation/hideGuardian、disablePickItemInGuildRaid、useAutoPotionType/Ex、useTargetHPBar/useHPEffect、optimizeFishCatching/fishingAutoPull/fishingSize/fishingPull/fishingPullSize、lockDaylight、isLiveMode、urgentBlacklist、worldBossItemFilterList、itemName/reserveAmount、partyMode/partyPickItem/partyCounterattack、selectTarget、magicShieldMode、disableAttack/Spell/EffectAnimation → **與 plugin_analysis §3.2/3.3 吻合** |
| UI overlay 控件 | `Btn_Target_1/2/3`、`Btn_Target_Lock_1/2/3`、`Btn_Target_Guild`、`Btn_Teleport_Home`、`Chk_Auto_Hold`、`Bg_Target_HP_Bar`/`Pb_Target_HP_Bar`/`Text_Target_HP_Bar`/`Text_Target_HP_Delta`、`Text_Spell_Effect_Name`/`Text_Spell_Effect_Timer`、`Text_Coordinate`、`SceneTypeMain`/`SceneTypeQuickSlot`、`Scene`/`Layout`/`TextBMFont`/`Label`/`Button`/`CheckBox`、`00:00:00.000`、` / ` → **SELF/AUTO 標記 + 腳本光標 + 頭條/HP bar 繪製** |
| 遊戲資料回應 | itemKey/itemID/count/itemGrade/enchant/isBroken/isEquipped/isLocked/cooldown/gradeColor、buff/buffID/buffName/amount、shopID/shopSet/purchased/maxAmount、questID/categoryID/slotID、spotID/teamID/deckID/buffCardIDs/buffs/restTime/startTime/reward/second/remainHP、goalID/rerollCount/remainCount/isCompleted/isRewarded/hardMode/tryCount/skillName/castGroup/advanceID、objectKey/playerID/clanName/hostile/ownerKey/attackID/attackMe/attackSkillID/skillID/targetKey、distributionMode/buffHP/buffRecover/floor/speedMode/teleportID/routineID/groupID/itemKeys/itemSet、page/pos、landID/timer、isLeader/isMe |
| jsoncpp/std | `basic_string`、`vector`、`indentation`、`enableYAMLCompatibility`、`--end--`（core 程序協定分隔符！）、`Json::Value::…`(明文區) |

> **`127.0.0.1` @0x62731a**（server bind/connect 用）。**`6444` 無字串** → port 是數值（config struct，§4.2）。`timestampsign` @0xB19BC（plugin_analysis 懷疑的殘片）實為 BoringSSL 區 `/%s\0timestamp\0sign\0` 相鄰，非插件表。

---

## 4. Server-start 路徑（socket/bind/listen/accept + thread + gate）

### 4.1 init_array（dlopen 時，10 條）

| idx | fn | 作用 |
|---|---|---|
| 0–3 | 0x2cdd28 / 0x2e79f0 / 0x2eae70 / 0x2ebe10 | splitmix64 字串表解密（§3） |
| 4 | 0x5a7274 | `getauxval(AT_HWCAP=0x10)`；bit8 clear→flag@0x6580e0=0；else `__system_property_get("ro.arch",buf)` + `strncmp(buf,"exynos9810",10)` → flag@0x6580e0。**SoC/arch 偵測 gate** |
| 5 | 0x5a75dc | flag@0x6580e8 已設→ret；else property + `getauxval(0x10,0x1a)` + `orr #0x4000000000000000` → feature setup |
| 6 | 0x285518 | **pthread_create**(handle=sp, attr=NULL, **thread=0x285604**, arg=NULL) → service thread（§4.2） |
| 7 | 0x2d6038 | `strlen`(0x626fb8=libhelper hash) + 0x5abfd0(strlen stub)×2 + setup |
| 8 | 0x305844 | atomic `ldarb`/`tbz` once-flag@0x654c00 → 初始化 member ptr（[0x621a08]/[0x621a10] GOT data） |
| 9 | 0x398c6c | flag@0x654da4；`getenv("OPENSSL_armcap")`（null→`getauxval(0x10)`）→ flag@0x654da4。**BoringSSL ARM feature gate** |

### 4.2 Service thread 與 listener setup

**Thread chain**：`init[6]`(0x285518) → `pthread_create`(0x2855b4, thread fn **0x285604**) → 0x285604 = `b 0x65c000` → **segment[9]** 0x65c000：
```
sub sp,sp,#0x1000 ; str xzr,[sp]   ×16        ; 64KB stack frame（stack probe/guard）
stp x0..x30 / q0..q31 / nzcv …             ; 全暫存器保存（巨大 frame）
mov x0, sp ; adr x1,#0x6fbfa0 ; adrp x2,#0x6fc000; ldr x2,[x2,#0x810]; mov x3,#0
bl  #0x6ef4a4                                ; -> 0x6ef4a4（dispatch）
b   #0x65d8b0
```
0x6ef4a4：save args(x0→x19,x1→x20,x2→x21,x3→x23)、`adr x22,#0x719598`+`ldr x8,[0x719598]`+`sub x0,x22,x8`（PIC offset）→ `bl #0x6ef7d0`（**hot dispatch**，x1276 hits）+ 0x420-byte stack buffer 清零。**segment[9] = service/accept 熱區**（arm64 via houdini）。

**Listener setup（segment[2] server 區 0x2ea34c）**：
```
socket(2,1,6)            ; AF_INET, SOCK_STREAM, IPPROTO_TCP  @0x2ea820/0x2ea840
str  w0,[x24,#0x38]      ; listen fd -> struct+0x38
setsockopt(fd,1,2,&1,4)  ; SOL_SOCKET, SO_REUSEADDR            @0x2ea898/0x2ea8b8
; sockaddr_in 組建 @0x2ea720-0x2ea794:
;   mov w11,#2 ; strh w11,[x21]        -> sin_family = AF_INET
;   ldr w20,[x23] ; rev w19,w20 ; lsr w9,w19,#0x10 ; strh w9,[x21,#2]  -> sin_port = htons(port@config[x23])
;   inet_aton(ip)                      -> sin_addr（tagged: [x23+0x18] ptr 或 [x23+9] inline）@0x2ea750/0x2ea78c
;   str q0,[x26]                       -> copy sockaddr -> bind arg
bind(fd, x26, 0x10)      ; @0x2ea8f8/0x2ea908
listen(fd, [x24,#4])     ; backlog = struct+4                  @0x2ea944/0x2ea950
```
- **port 6444** 来自 config struct `[x23]`（`rev`+`lsr#16` = htons；6444=0x192C→htons 0x2C19）。**非字串、非 mov 立即數**（全 disasm 無 `#0x192c`/`#0x2c19` 命中）→ 由 caller/libload handshake 填入 config。
- **listener struct ptr 存至全域 [0x654378]**（全域 server-state 區 base 0x654000：predicate globals 0x654bc0/bc4/bd0/bd4、once-flag 0x654c00、getenv-flag 0x654da4 同區；`.bss` 初值 0、無 reloc → runtime 写入）。該 struct 即 server setup 的 arg（x0→x24；listen fd 存 `[struct+0x38]`、config 讀 `[struct+0x20/0x28]`/`[struct+4]`）——accept driver 讀同一 [0x654378] 指回它。**非空写入未定位為直接 `str [x,#0x378]`**（全檔唯一 `str [..,#0x378]` 是 teardown 的 `str xzr`）→ 應為 server-creation caller 鏈（0x2e4c08/0x2e9b24/0x30237c/0x302404 → 0x2ea0b8）的 pair/computed store。**teardown fn 0x469714**（caller 0x469948）@0x4697dc/0x4697fc `str xzr,[x19,#0x370]`/`[x19,#0x378]` 置 null（x19=arg object）。

**Accept**：wrapper **0x2eabf8**（`accept([x20+0x38], NULL, NULL)` @0x2eaca8 → `malloc(0x20)` conn record → 初始化 fd/0xc/4/0x18）。accept-loop **driver 0x29cddc**（segment[2]）：`adrp x8,#0x654000; ldr x0,[x8,#0x378]; bl 0x2eabf8`（**無 null check** → listener 必須先 setup）→ 检查結果[-1] retry；driver 前段 `b #0x6de164`（**segment[9]**）→ accept-loop body 在 seg[9]，與 seg[2] ping-pong。

**Client connector threads**（ outbound）：0x2a654c→pthread_create(thread=**0x2a6c94**)、0x2a70f0→pthread_create(thread=**0x2a7838**)（两者 socket+connect+inet_addr，被 0x2a7d78/0x2a7f80/0x2a8188/0x2a8390/0x2a8518 呼叫）；另 0x3eab08 區→pthread_create(thread=0x3eabc8)。

**Runtime dlopen**：@0x3a05f0 `dlopen(x19, RTLD_NOW[|RTLD_GLOBAL])`，x19 来自 0x3a025c 的**虛擬方法呼叫**（`ldr x8,[x0]; ldr x8,[x8,#0x28]; blr x8` → 物件多態返回 library path）；path 字串候選 = `/data/local/tmp/libAK_arm64.so`(0x627280) 或 `liblineage_sharedcpp.so`。→ **runtime 檔案依赖**（cleanup race 可影响）。

### 4.3 Cross-refs（PLT call-site 實測，`tools/pinit_plt3.py`→`pinit_plt.json`）

| import | PLT stub | call sites |
|---|---|---|
| socket | 0x5ac1e0 | 0x2a6f44, 0x2a70b8, 0x2a7a50, 0x2a7b5c, 0x2ea434, 0x2ea448, 0x2ea820, 0x2ea840, 0x31f370 |
| bind | 0x5ac260 | 0x2ea5b4, 0x2ea5e0, 0x2ea8f8, 0x2ea908, 0x31f6d8 |
| listen | 0x5ac290 | 0x2ea944, 0x2ea950, 0x2eaa20, 0x2eaa2c, 0x31fa64 |
| accept | 0x5ac2a0 | 0x2eaca8, 0x2eacd4, 0x2ead14, 0x2ead34, 0x31fb20 |
| connect | 0x5ac1b0 | 0x2a6ec4, 0x2a6f18, 0x2a7aa8, 0x2a7c30, 0x31f590 |
| pthread_create | 0x5ac010 | 0x2855b4(init6), 0x2a6a64, 0x2a7608, 0x3eab68 |
| inet_addr | 0x5ac1a0 | 0x2a6ea4, 0x2a6ef8, 0x2a7a88, 0x2a7c10 |
| poll | 0x5ac2e0 | 0x2ebb74, 0x2ebb8c, 0x2ebd78, 0x2ebd90, 0x31e474, 0x31e4bc |
| setsockopt | 0x5ac280 | 0x2ea898, 0x2ea8b8, 0x31e23c, 0x31f450, …(18) |
| dlopen | 0x5ac060 | 0x3a05f0, 0x3a0be4 |
| getauxval | 0x5ac4d0 | 0x398cc0…, 0x3be70c, 0x5a7284, 0x5a7630 |
| getenv | 0x5ac4b0 | 0x398ca0 |
| __system_property_get | 0x5acc90 | 0x5a72b0, 0x5a7608 |

> 0x2ea34c（listener setup）**無 bl/b/adrp-add 靜態 caller**、無 8-byte/RELATIVE pointer ref → 经 server 區 helper（0x2ea0b8 等，caller 0x2e4c08/0x2e9b24/0x30237c/0x302404，全 segment[2]）間接驱动；server 區 helper 再被 service-thread 鏈呼叫。控制流经 Obfuscator-LLVM 扁平化 + seg[2]↔seg[9] `b`/`blr` ping-pong，靜態完全展开困難。

### 4.4 Gates 總結（bind 之前 / 之後可能挡住 listener 的條件）

| gate | 位置 | 機制 | 失效影響 |
|---|---|---|---|
| **service thread spawn** | init[6] 0x285518 | pthread_create→0x285604→seg[9] | thread 上限/crash → 無 listener |
| **arch/SoC 偵測** | init[4] 0x5a7274 | getauxval(AT_HWCAP)bit8 + `ro.arch`=="exynos9810" → flag@0x6580e0 |houdini/x86 下偵測錯 → 下游 gate 走錯 |
| **feature setup** | init[5] 0x5a75dc | property + getauxval(0x10,0x1a) → flag@0x6580e8 | 同上 |
| **BoringSSL armcap** | init[9] 0x398c6c | `getenv("OPENSSL_armcap")`(null→auxval) → flag@0x654da4 | SSL feature 錯 → BoringSSL/server 路徑異常 |
| **once-flag** | init[8] 0x305844 | atomic flag@0x654c00 | re-init 被挡 → listener 不重建 |
| **config tagged field** | server 0x2ea420 `cbz x10` | `[struct+0x20/0x28]` null→alternative bind path(0x2ea540) | handshake/config 缺 → bind 错位址/port |
| **predicate globals** | 0x654bc0/bc4/bd0/bd4 | madd/and/cmp/cneg/ccmp/cset 扁平化 | （Obfuscator state，非真 gate） |
| **runtime dlopen** | 0x3a05f0 | dlopen(libAK_arm64.so/liblineage_sharedcpp.so, RTLD_NOW) | /data/local/tmp 缺檔 → hook engine 缺 → thread abort |
| **listener ptr [0x654378]** | accept driver 0x29cf64 | 無 null check；teardown fn 0x469714 置 null | null → accept driver crash/no-op |

---

## 5. 失效模式排名（.so mapped ×7 但 /proc/net/tcp 無 6444 listener）

**情境**（天堂M助手+1209-報告.md §4.3 + v2_log.txt）：16:52–18:47 plugin server 活著（SELF/AUTO overlay、cmd-201 快照有效）；~19:05（patch-26 install + force-stop 後）libplugin64.so 仍在 game maps（×7）但 6444 無 listener → C0755.m3955() 快照 null → m4667 false → f4266 卡 f7259 → 不掛機（bot 落管理循環「遊戲卡死，正在重啟遊戲」）。Patch#26（C0786 heartbeat false→exit(0) 改 nop）**revert 前后皆無 6444** → 非 auth/re-inject 觸發。伴線索：houdini `Failed to bind-mount /data/local/cfg-ynidy/ as /proc/cpuinfo`、cgroup `No space left on device`（thread 上限，非 disk）。

**排名（by evidence）**：

1. **Service thread 没起來 / thread 上限**（★ strongest）— listener 由 init[6] pthread_create 的 service thread（0x285604→seg[9] 0x65c000）host。cgroup `No space left on device` = **PID/thread cgroup 上限**；force-stop + rapid restart 後 thread 泄漏/累積 → `pthread_create` 回 EAGAIN → service thread 不存在 → **無 bind、無 listener**，但 .so 已 mapped（dlopen+init_array[0-5,7-9] 仍跑完）。與「.so mapped 但 listener down」最吻合。
2. **houdini / ARM-bridge 髒状态**（★ strong）— service body(0x65c000)、accept-loop body(0x6de164)、dispatch(0x6ef4a4/0x6ef7d0) 全在 **segment[9]（arm64，經 native_bridge/houdini）**。`Failed to bind-mount …/proc/cpuinfo` 顯示 bridge setup  degraded → seg[9] arm64 碼入口 crash（translated-code 失敗）或 init[4]/[5]/[9] 的 `ro.arch`/`AT_HWCAP`/`OPENSSL_armcap` 偵測在髒 bridge 下失準 → gate flag 錯 → server 路徑被走偏/跳過。報告的 `ldconsole reboot` 大重置即針對此。
3. **Runtime dlopen libAK_arm64.so 失敗**（medium-strong）— 插件 `dlopen(path, RTLD_NOW)`（path 经虛擬方法取得；候選 `/data/local/tmp/libAK_arm64.so`/`liblineage_sharedcpp.so`）。libload_x64 寫的是 **libAKx64.so**（x64）；arm64 插件要 **libAK_arm64.so**（libload_arm64 寫？或內嵌 `_binary_libAK_arm` fallback）。若 /data/local/tmp cleanup race 刪/未寫 arm64 libAK → dlopen null → hook engine 缺 → service thread 在 bind 前 abort。字串 + dlopen site 實測存在。
4. **Listener ptr [0x654378] 被 teardown 置 null 後未重建**（medium）— accept driver 無 null check 讀 [0x654378]；teardown fn **0x469714**（caller 0x469948）@0x4697dc/0x4697fc `str xzr,[x19,#0x370]`/`[x19,#0x378]` 置 null。force-stop→restart 若走 reset/shutdown 路徑置 null，而 re-init 被 once-flag(0x654c00)/init gate 挡住不重建 → listener down 但 .so mapped。
5. **Config / libload handshake gate**（medium-weak）— port 来自 config `[x23]`、IP 来自 tagged `[struct+0x20/0x28]`、backlog `[struct+4]`。`cbz x10`（config null）走 alternative bind path(0x2ea540)。若 libload handshake 值在 restart 後缺/ stale → bind 到错 port（≠6444）或错 interface → 6444 無 listener。但 6444 先前穩定（16:52–18:47）→ port 本身應不变，除非 handshake 重寫。
6. **Lazy first-connection trigger**（weak）— helper dials 127.0.0.1:6444，故 listener 必須先於連線起来；service thread 於 dlopen spawn，bind 應紧随 → 非「等第一筆連線才 init」。除非 server 等 libload 信號才 bind（handshake 依赖，併入 #5）。
7. **一般 /data/local/tmp cleanup race**（weak，併入 #3）— .so 已 mapped（檔已讀+dlopen 成功），listener 是 runtime 狀態非檔依赖；但 libAK_arm64.so/liblineage_sharedcpp.so 的 runtime dlopen 可受影響（#3）。

**一致性檢查**：Patch#26 無效 → 排除「heartbeat/exit 觸發 re-inject」（auth gate 層，與 ①②③ 一致）。`×7 maps` = 7 PT_LOAD 全 mapped → 排除「載入失敗」。報告 §4.3 已傾向 houdini/thread-limit → 本分析以 **①thread 上限 + ②houdini 髒状态** 為頂，③libAK dlopen 為第三可驗證假设。

---

## 6. 與既有報告交叉印證

| 既有結論 | 本輪證據 |
|---|---|
| plugin_analysis §1.4：libplugin64.bin = 單層 RC4(K2)，真身 arm64 stripped ELF | ✓ K2 重解 magic OK、7,472,064 B、machine=183、ET_DYN；旧 K1 blob 改名保留 |
| plugin_analysis §2.1：rc4(K2) 本體 = arm64 stripped .so，僅 4 section、無 symtab | ✓ shnum=4（NULL/.dynamic/.dynstr/.shstrtab）、無 .symtab |
| plugin_analysis §2.3：224 dynsym、完整 TCP server 堆疊、內嵌 libAK_arm、BoringSSL/curl/jsoncpp | ✓ **220**（nchain；9 def+210 undef，略修正 224）、socket…accept 全在、`_binary_libAK_arm_so_*`(173,288 B @0x61c8ca)、openssl-4.1.0/curl/jsoncpp 明文區 0xA0000–0xE8000 |
| plugin_analysis §2.3：插件自身字串執行期才解開（檔內無明文）；`timestampsign`@0xB19BC 疑殘片 | ✓ splitmix64 表解密（§3）；0xB19BC 實為 BoringSSL 區 `timestamp`/`sign` 相鄰（非插件表） |
| plugin_analysis §3.2/3.3：C2017 快照欄位 + C1791 設定欄位 + cmd 表 | ✓ 字串表逐字含全部 C2017/C1791 欄位（maxHP/curHP/…/self/auto/…；monsterAttackList/…/isLiveMode） |
| plugin_analysis §3.1：Java `sign` 欄位從不赋值（native/預留） | ✓ 插件有簽章驗證字串（salt `!242vLyzwu…`/secret/timestamp/`lmv3eng`/"Signature failed."）→ sign 由 native 側算 |
| native_analysis §3.2：libhelper SHA-256 gate（arm64 `75a9a4d8…`、x86_64 `19c9c7d6…`） | ✓ 插件字串表內嵌同一對 hash（0x626fb8/0x626ff9）→ 插件也識 libhelper 完整性 |
| native_analysis §3.3A：port 6444 = libhelper native 立即數（Java 丢弃） | ✓ 插件侧 6444 非字串/非 mov 立即數 → 来自 config struct（libload/handshake 填入）；helper 侧 6444 硬編在 libhelper |
| 報告 §4.3：houdini bind-mount 失敗 + cgroup thread 上限 + patch#26 無效 | ✓ service thread 由 pthread_create host（#1 thread 上限）、body 在 seg[9] arm64/houdini（#2）、patch#26 排除 auth 觸發 |
| 報告 §4.2：C0755.m3955()(cmd201) 快照 null → m4667 false → 不掛機 | ✓ cmd-201 = C2017 全量快照；字串表含全部快照欄位 + "127.0.0.1" + protocol keys → server 起來才供資料 |

---

## 7. 工具足跡（可重現）

| script | 作用 | 輸出 |
|---|---|---|
| `tools/pinit_decrypt.py` | RC4(K2) 重解 + ELF hdr/shdr/phdr/dynsym 解析 | `pinit_decrypt_out.txt`、`decrypted/libplugin64{,.so,_rc4k1.bin}` |
| `tools/pinit_scan.py` | per-64K region census（entropy/printable）+ 內嵌 ELF magic 掃描 | `pinit_scan_out.txt` |
| `tools/pinit_strings.py` | plaintext 關鍵詞掃描 + 單字節 XOR sweep | `pinit_strings_out.txt` |
| `tools/pinit_ctx.py` | 關鍵詞 context dump + 立即數搜尋 | `pinit_ctx_out.txt` |
| `tools/pinit_reloc.py` | .rela.dyn/.rela.plt 類型 histogram + 208 JUMP_SLOT 符號表 | `pinit_reloc_out.txt` |
| `tools/pinit_xref2.py` | capstone 全 disasm（1,001,815 insns）+ PLT/call-site | `pinit_cache.pkl`、`pinit_xref2_out.txt` |
| `tools/pinit_plt3.py` | PLT stub 映射（adrp x16/ldr x17 正確register）+ server call sites + function dumps | `pinit_plt.json`、`pinit_server_funcs.txt` |
| `tools/pinit_substr.py` | init[0-3] 子表 parser + splitmix64 解密 | `pinit_substr_out.txt`（256+ 字串） |
| `tools/pinit_init2.py` | init_array via RELATIVE reloc + pointer-ref 掃描 | `pinit_init2_out.txt` |
| `tools/pinit_thread{,2,3,4}.py` | thread fn 提取、seg[9] body、listener global、gate strings、dlopen path | `pinit_thread*_out.txt` |
| `tools/pinit_final2.py` | seg[9]→server callers、dlopen context、accept-driver prologue | `pinit_final2_out.txt` |

> disasm 快取 `pinit_cache.pkl`（1,001,815 insns，tuple 形式）可供後續分析免重跑。

---

## 8. 結論

`libplugin64.bin` = **單層 RC4(K2)** 包裹的 **arm64 stripped ET_DYN**（7 PT_LOAD = maps ×7、220 dynsym、內嵌 libAK_arm 173KB + BoringSSL/curl/jsoncpp）。插件自身字串由 **init_array[0-3] 的 splitmix64 per-byte XOR decryptor** 於 dlopen 時 in-place 解開（299 子表、256+ 字串：JSON 協定鍵、C2017/C1791 欄位、cocos2d/spine/Lineage hook typeinfo、libAK API、UI overlay 控件名、簽章 salt、libhelper SHA-256）。

**6444 server** 由 **init[6] pthread_create 的 service thread**（→ segment[9] 0x65c000，64KB stack）host；listener setup（socket AF_INET/SOCK_STREAM/IPPROTO_TCP + SO_REUSEADDR + bind{htons(port@config), inet_aton(ip)} + listen）在 segment[2] server 區，listener ptr 存全域 [0x654378]；accept wrapper 0x2eabf8 + driver 0x29cddc（與 seg[9] 0x6de164 ping-pong）。port 6444 是 config 數值（非字串/立即數），IP `127.0.0.1` 是字串。

「.so mapped ×7 但無 6444 listener」最可能 = **① service thread 没起來（cgroup thread 上限→pthread_create EAGAIN）** 或 **② houdini/ARM-bridge 髒状态（seg[9] arm64 入口 crash 或 ro.arch/OPENSSL_armcap gate 失準）**，第三為 **③ runtime dlopen libAK_arm64.so 失敗（/data/local/tmp race）**；patch#26 無效排除 auth/re-inject 觸發。建議驗證順序：(a) 檢查 game process 的 thread 數 vs cgroup pids.max（`/sys/fs/cgroup/.../pids.current`）；(b) `ldconsole reboot` 後 fresh-boot 看 6444 是否回來了（報告已做，验证中）；(c) strace/logcat 找 pthread_create 返回值 + seg[9] 入口是否 crash；(d) 確認 /data/local/tmp/libAK_arm64.so 是否存在且可 dlopen。
