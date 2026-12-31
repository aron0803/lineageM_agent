# plugin_analysis.md — 天堂M助手+ 插件層分析（RC4 密鑰／容器格式／6444 協定）

- **日期**：2026-12-15（唯讀分析；本報告為唯一寫入檔）
- **範圍**：`native/`、`decrypted/`、`jadx-out/sources/`（com.lineagem.botv3 + p0xx 混淆套件）、`tools/_native_scan.py`、執行期日誌 `v2_log.txt`
- **方法**：Python RC4 重現＋全檔位元組比對、ELF 標頭/區段解析、字串普查、jadx 反編譯追碼

---

## 1. RC4 密鑰與層數

### 1.1 兩個 64-byte 密鑰（皆為 ASCII 字面值）

| 記號 | 值（64 bytes） | 出處（证据） | 用途 |
|---|---|---|---|
| **K1**（資產層萬能鑰） | `tE6QRmkHv7y7qt!fsWm.xLXcmM2D*ex7sbqeij_vM7GR.fQ2uqQNYtEv*qL_8PV6` | `jadx-out/sources/p015/C0882.java` **m4593() 第 38216 行**（StringFog XOR .pair，經 `p067.C1497.m6528` → `p068.C1500.m6530`＝兩段 base64 逐位元互算）；另見 `decoded_strings.txt:601`、`天堂M助手+1209-報告.md:39` | 解密 5 個注入器/libload 資產（`assets/ingame/*.bin`） |
| **K2**（插件專用鑰） | `92G8ndJBurUaujnoMyMkD@72D4ncR@ps3k3dJyfnmco8e-tkK@Rn6iFmd-VWvFB3` | `decrypted/libload_x64.so` **.rodata @0x79900**，緊鄰路徑字串 `/data/local/tmp/libplugin64.bin`（@0x798E0）；libload 程式碼內使用 | 解密 `assets/libplugin64.bin`（唯一用這把鑰的資產） |

K2 字元集僅 `A-Za-z0-9@-`（自製 base64 風格 alphabet），與 K1 完全不同；libAK/libplugin 內不含 K1/K2 明文（金鑰只在 libload 與 dex）。

### 1.2 RC4 實作（Java 層）

- `p099.C2061`＝標準 RC4：.constructor 做 KSA（key 1–256 bytes，否則丟 `"key must be between 1 and 256 bytes"`），`m7439/m7440`＝PRGA。
- 入口：`p099.C2072.m7459(data, key)` = `new C2061(key).m7440(data)`。
- 呼叫點：`C0882.m4593()`（啟動流程）對 5 個資產先 `p032.C1159.m5491(stream, len)` 讀整檔再 `m7459(bytes, K1)` 解密寫出；**`libplugin64.bin` 不走 m7459**，改用 `p007.AbstractC0849.m4404`（纯 raw copy）原樣拷到 `/data/local/tmp/libplugin64.bin`。
- 另一流程 `C0882.m4516()`（toast `msg_plugin_loading`）：`setenforce 0` → `chmod -R 777 /data/local/tmp` → 把 `assets/ingame/*` 與 `libplugin64.bin` **原樣**（不解密）拷到 `/data/local/tmp/` → 再 chmod → sleep 1500ms。

### 1.3 全檔驗證（Python RC4 重現）

```
assets_inject64.bin   → rc4(K1) == decrypted/inject64        (全檔相等, 14,136 B, ELF x86-64)
assets_inject12.bin   → rc4(K1) == decrypted/inject12        (全檔相等, 215,640 B, ELF x86-64)
assets_inject12a.bin  → rc4(K1) == decrypted/inject12a       (全檔相等, 494,800 B, ELF ARM64)
assets_libload_x64.bin→ rc4(K1) == decrypted/libload_x64     (全檔相等, 793,272 B, ELF x86-64)
assets_libload_arm64.bin→rc4(K1)== decrypted/libload_arm64   (全檔相等, 969,496 B, ELF ARM64)
assets_libplugin64.bin→ rc4(K1) == decrypted/libplugin64     (全檔相等, 7,472,064 B — 但不是 ELF!)
```

5 個 ELF 資產的密檔前 16 bytes 全部相同：`60 cb f5 cd 45 db 00 be 83 f9 26 5c 45 b7 1f 6e`＝RC4(K1, `7f 45 4c 46 02 01 01 00 …`)——同鑰＋相同 ELF 前導＝相同密文前導，這是「單一 K1 層」的直接證據。

### 1.4 為什麼 decrypted/libplugin64 「看起來還是密文」——答案：用錯鑰（K1 而非 K2）

`assets_libplugin64.bin` 的真實層結構是 **單層 RC4(K2)**，不是 K1：

```
rc4(K2)(assets_libplugin64.bin)  = 7f 45 4c 46 …  → 7,472,064 B 的 ARM64 ELF（e_machine=183, ET_DYN, stripped）
rc4(K1)(assets_libplugin64.bin)  = 06 99 d2 ac …  → 旧 decrypted/libplugin64（entropy 8.0、無 ELF/ZIP/gzip magic）
rc4(K1)∘rc4(K2)(ELF) 兩層疊加後仍是高熵串流，且其前 16 bytes 恰好等於 60 cb f5 cd…（K1 密文頭）——舊檢查誤判為「雙層加密」的原因
```

即：**decrypted/libplugin64 = rc4(K1)∘rc4(K2)(libplugin64.so)**——外層 K1 是舊分析「對所有資產一致套 K1」多加上去的一層；剝掉它（直接對 native 檔套 K2）就得見本體 ELF。層數結論：

- 資產層：5 檔＝RC4(K1) 單層；libplugin64.bin＝RC4(K2) 單層（helper 執行期**原樣拷貝**，由 libload 在遊戲程序內用 K2 解開）。
- 插件本體（rc4(K2) 解出）：**不再是容器，就是一個 arm64 共享庫** `libplugin64.so`（見 §2）。
- 執行期證據：`v2_log.txt` 17:11:48 `libnb: native_bridge2_loadLibrary /data/local/tmp/libplugin64.so`（x86_64 LDPlayer 經 native bridge 載入 ARM64 插件）；SELinux avc denied `create name="libplugin64.so"` 顯示 libload 先寫檔再載入。

### 1.5 執行期注入鏈（m4593 實測流程）

```
setenforce 0; chmod -R 777 /data/local/tmp
RC4(K1) 解密 5 資產 → /data/local/tmp/{inject12, inject12a, inject64, libload_x64.so, libload_arm64.so}
原樣拷貝        → /data/local/tmp/libplugin64.bin        （K2 密文，留給 libload）
chmod; 解析目標 pid（m4398 → p086.C1743.m7107）
  Android 12+ (C1741.m7100)：arm64 → "inject12a -pkg zygote64 -lib /data/local/tmp/libload_arm64.so"
                              其他 → "inject12 -i <pid> -l /data/local/tmp/libload_x64.so"
  否則：                 "inject64 <pid> /data/local/tmp/libload_x64.so"
```

libload（遊戲程序內）：讀 `/data/local/tmp/libplugin64.bin` → RC4(K2) 解開 → 寫 `/data/local/tmp/libplugin64.so` 與 `/data/local/tmp/libAKx64.so`（內嵌 `_binary_libAK_so_*` 展開）→ 經 `NativeBridgeLoadLibrary`/`libnb`/`libhoudini` 載入 ARM64 插件 → 插件開 **TCP 6444**。

---

## 2. Plugin 容器格式與內嵌字串

### 2.1 格式結論

| 檔 | 格式 | 說明 |
|---|---|---|
| `decrypted/inject64` / `inject12` / `inject12a` | **ELF 可執行檔**（x86-64 / x86-64 / ARM64） | LIBINJECT ptrace 注入器（Chainfire & evilsocket, 2015） |
| `decrypted/libload_x64` / `libload_arm64` | **ELF 共享庫**（x86-64 / ARM64） | 載入器：內嵌 libAK.so（`_binary_libAK_so_start/end/size` 符號，x64 版 465,758 B，Obfuscator-LLVM clang 5.0.2/6.0.0 編譯） |
| `decrypted/libplugin64`（舊檔） | **非容器**：rc4(K1)∘rc4(K2) 雙層密文 | entropy 8.000、無 magic、12,318 條 ≥6 字元「字串」全是隨機雜湊風格（`[ Y1Zbs`、`70"SxN`…）——這本身就是「鑰匙用錯」的診斷特徵 |
| **rc4(K2)(native)（真身）** | **arm64 stripped ELF 共享庫 `libplugin64.so`**（7,472,064 B；e_type=3, e_machine=183；僅 4 個 section：NULL/.dynamic/.dynstr/.shstrtab，無 symtab） | 插件本體＝游戏內 TCP server＋hook 執行庫 |

### 2.2 inject64 字串（全部 114 條 ≥6 字元，完整收錄）

```
/system/bin/linker64            __libc_init               __cxa_atexit
__stack_chk_guard               sprintf                   __android_log_print
strstr                          strtoul                   fclose
__stack_chk_fail                getpid                    __errno
ptrace                          snprintf                  clock_gettime
waitpid                         usleep                    malloc
opendir                         readdir                   strcmp
closedir                        access                    calloc
dlopen                          dlerror                   dlclose
_edata  __bss_start             libdl.so  liblog.so  libstdc++.so  libm.so  libc.so
[]A\A]A^  AWAVAUATA  d$X[]A\A]A^A_  AUATUSH  *D$ HiD$  d$8[]A\A]   （x86-64 編譯殘片）
Android                         /proc/%d/maps             fopen error
PTRACE_PEEKTEXT  PTRACE_PEEKDATA  PTRACE_POKETEXT  PTRACE_POKEDATA
PTRACE_CONT      PTRACE_KILL      PTRACE_SINGLESTEP
PTRACE_GETREGS   PTRACE_SETREGS   PTRACE_GETFPREGS  PTRACE_SETFPREGS
PTRACE_ATTACH    PTRACE_DETACH    PTRACE_SYSCALL     PTRACE_SETOPTIONS
PTRACE_GETEVENTMSG  PTRACE_GETSIGINFO  PTRACE_SETSIGINFO
PTRACE_GETREGSET PTRACE_SETREGSET
ptrace [%s] error [%s] on request [%s]     ptrace remote_stop/retry
remote_stop  /remote_stop  backup  return  call  params  waitpid  restore  continue
/proc  /proc/%d/cmdline
/bionic/lib64/libc.so  /system/lib64/libc.so
/bionic/lib64/libdl.so /system/lib64/libdl.so
/bionic/bin/linker64   /system/bin/linker64
attach  calloc:%p free:%p dlopen:%p dlerror:%p  string  dlerror
dlopen failed: %s       detach      Failed to attach to process %d      dlopen
LIBINJECT               inject - Copyright (C) 2015 - Chainfire, evilsocket
-fail                   ;*3$"
GCC: (GNU) 4.9 20140827 (prerelease)   gold 1.11
.shstrtab .interp .dynsym .dynstr .hash .rela.dyn .rela.plt .text
.note.android.ident .rodata .eh_frame .eh_frame_hdr .fini_array .init_array
.preinit_array .dynamic .got .got.plt .data .bss .comment .note.gnu.gold-version
```

→ 功能判讀：ptrace attach 目標程序、scan `/proc/<pid>/maps` 找 libc linker、poke 指令讓目標 `dlopen(libload_*.so)`；`remote_stop/backup/return/call/params/restore` 是 inline-hook trampoline 機制字串。無 skill/waypoint/screenshot 字串（純注入器）。

### 2.3 libplugin64.so（真身）內嵌結構與字串

**.dynstr 224 個動態符號**（全錄）＝ libc/pthread 基礎＋**完整 TCP server 堆疊**：

```
socket bind listen accept connect send recv sendto recvfrom sendmmsg recvmmsg poll
fcntl setsockopt getsockopt shutdown getsockname getpeername getnameinfo
inet_addr inet_aton inet_ntop inet_pton? getaddrinfo freeaddrinfo gethostbyname
_binary_libAK_arm_so_start  _binary_libAK_arm_so_end  _binary_libAK_arm_so_size   ← 內嵌 libAK（ARM 版）
dlopen dlsym dlclose dlerror mprotect mmap memfd_create madvise munmap mlock
pthread_*（create/detach/join/cond/mutex/rwlock/key/once…）  sigaction signal
fopen fclose fread fwrite fseek ftell feof  strtoll strstr strtok fgets  qsort
__system_property_get getauxval getenv  android_set_abort_message openlog syslog
libm.so libdl.so libc.so liblog.so LIBC
```

**內嵌函式庫指紋**（字串證據）：

| 函式庫 | 證據字串 | 位置 |
|---|---|---|
| **BoringSSL 4.1.0**（含 QUIC/TLS） | `../openssl-4.1.0/crypto/…`、`EVP_PKEY_*`、`X509v3 …`、`md5WithRSAEncryption`、`ca md too weak`、`quic network error`、`ssl session id callback`、`no suitable key share`、`Vector Permutation AES for ARMv8`、`GHASH/ChaCha20/Poly1305 for ARMv8, CRYPTOGAMS`、`RC4`/`PBE-SHA1-RC4-*`/`RC4-HMAC-MD5`（cipher 名對照表） | 0xA0000–0xE8000、0x1B0000 |
| **curl** | `file_open_stream`、`Netscape Renewal Url`、`contentType`、`localhost/`、`Bad TLS client version` | 0xC0000–0xDE000 |
| **jsoncpp** | `Json::Value::duplicateAndPrefixStringValue()`、`assert json failed`、`allowComments`、`rejectDupKeys`、`%s verify_message_final:%s` | 0xDD7F3 附近 |
| **libAK_arm.so**（hook/DEX runtime，內嵌於插件） | `AKGetInvokeInterface`、`AKInitializeOnce`、`AKLastBuildDate`、`AKRegisterLibrary`、`AKHookFunction(Ex/V)`、`AKJavaHookMethod(V)`、`AKWrapFunction`、`AKRestoreMethod`、`AKShadowCopyMethod`、`AKLoadClass`、`AKLoadFileDex`、`AKLoadPathDex`、`AKLoadMemoryDex`、`AKLoadImage`、`AKGetClassLoader`、`AKFindSymbol`、`AKPatchMemory`、`AKProtectMemory`、`AKSuspendAllThreads`、`.datadiv_decode2717729211682108193` | ~0x610000 區段 |
| JNI | `JNI_OnLoad`、`JNI_OnUnLoad`、`Fx(Ljava/nio/ByteBuffer;Ljava/lang/ClassLoader;)V`（signature 殘片） | .dynstr/0x203FC |

**插件自身字串（JSON key、cmd 名、skill 名、waypoint）在檔內不是明文**——0xF0000–0x430000 與 0x470000–0x610000 為低字元密度區（代碼＋混淆資料），`timestamp`/`sign`/`cmd`/`skillID`/`6444` 等協定字樣無明文命中（`timestampsign` 相連出現一次 @0xB19BC，疑為插件自帶字串表的殘片）。對照 `RC4` 字樣 x8、`rc4` x11 與 libload 的 K2：插件執行期自帶解密/還原字串表的能力，**插件字串表是執行期才解開的**（與 libhelper 的 StringFog 同philosophy）。因此「插件做什麼」由符號與內嵌庫判定：

- **遊戲 hook**：libAK（AKHookFunction/AKJavaHookMethod/AKPatchMemory）→ 直接 hook ARM 遊戲函式、改記憶體（非純模擬點擊）。
- **資料供給**：完整 server socket API＋jsoncpp＋BoringSSL（TLS/QUIC 備用通道）＋curl（HTTP：heartbeat/驗證類外聯）。
- **輸入注入**：插件侧無 sendevent/uinput 字串；世界內移動/攻擊/技能經 6444 命令由 hook 執行（§3），UI 層點擊另走 core 程序（libengine TouchComponent）。
- **圖形標記**：報告書所稱 SELF/AUTO 標記、腳本光標＝插件在遊戲內繪製（字串混淆，無法直接列出）。

### 2.4 libload_x64.so 關鍵字串（載入器＝K2 的保存者）

```
_binary_libAK_so_end / _binary_libAK_so_start / _binary_libAK_so_size    ← 內嵌 libAK.so
/data/local/tmp/libplugin64.bin      ← 輸入（K2 密文）
92G8ndJBurUaujnoMyMkD@72D4ncR@ps3k3dJyfnmco8e-tkK@Rn6iFmd-VWvFB3   ← K2 密鑰 @0x79900
/data/local/tmp/libplugin64.so       ← 輸出（解開的插件 ELF）
/data/local/tmp/libAKx64.so          ← 展開的 libAK
AKHookFunction
/system/lib64/libnb.so / libhoudini.so / libnativebridge.so
NativeBridgeItf  _ZN7android23NativeBridgeLoadLibraryEPKci
/proc/%d/cmdline  /proc/self/cmdline  com.gamania.lineagem
/liblineage_sharedcpp.so             ← 共享 C++ runtime（插件與宿主共用量符號）
libAK.so / JNI_OnLoad / AKEnableFastDexLoad / AKLoadClass / AKLoadFileDex /
AKLoadPathDex / AKGetClassLoader / AKGetContextClassLoader /
AKGetSystemClassLoader / AKLoadImage / AKLoadMemoryDex
```

---

## 3. 6444 協定（helper ↔ 插件）

### 3.1 傳輸與序列化

- **Java 端**：`com.lineagem.botv3.util.SocketUtils.m4273(int port, Object obj)` → `nativeSendRequest(p086.C1742.m7106(obj))`。
  - `C1742.m7106/m7105` = **Gson**（重打包於 `p105.C2181`；欄位名注解 `@p106.InterfaceC2210`＝@SerializedName，含 `alternate()`）。
  - **port 參數在 Java 端未被使用**——全部 ~95 個呼叫點都傳 6444，實際 TCP 連接受理由 libhelper.so 的 JNI `nativeSendRequest(String)` 在 native 層 handling（連線目標＝遊戲程序內插件監聽的 127.0.0.1:6444）。
  - 對照組：core 程序（gamebot `CoreService`+libengine，截圖/點擊/色彩）走另一條 `AbstractC0849.m4397/m4399` SocketChannel 協定（`--end--` 分隔、5s timeout、埠來自 `C0539.m2595()`）——**6444 是遊戲資料 API，不是 UI 點擊通道**。
- **方向**：插件（游戏程序內、arm64）＝server/listener；helper＝client。每則請求一次 round-trip，response 為單一 JSON 字串。
- **推送（plugin→helper，非 request/response）**：`C0882.mo4201(String)` 監聽未請求訊息，本體 `p040.C1200{type}`：
  - type 101 `C1198{name}` → 名稱比對監視清單 `f4316.f5488`（設定頁載入的逗號分隔字串，C1244:2323）→ `f4307=true`（目擊事件）。
  - type 102 `C1201{index}` → `FloatingViewService.mo4181(index)` → UI 選取列（m4173）。
  - type 103 `C1201{index}` → `mo4256(index)` → AsyncTask 查詢 `C0744` 填入第 index 個 `EditTextEx`（設定輸入框建議/自動 completion）。
  - type 104 → `f4307=true`。
  - type 105（FloatingViewService:4269）→ 角色/地图事件：呼叫 `C0755.m3928()`（cmd 101 角色清單）＋ `p048.C1301.m6005(list, name)` 比對。

### 3.2 訊息框架

**請求**（`p090.*`，基類 `C1801`）：
```json
{ "timestamp": <epoch 秒, ctor 自動填>, "sign": <欄位存在但 Java 從不赋值 — native/預留>, "cmd": <int>, ...型別參數 }
```
35 個參數子類（C1775–C1809）欄位名（@SerializedName 實錄）：`C1775/C1803{itemKey, amount}`、`C1776{itemSet}`、`C1777{partyMode, partyCounterattack, partyPickItem}`、`C1778{name, serverID}`、`C1779{toggle}`、`C1780{groupID}`、`C1782(⊂C1803){targetKey}`、`C1783{itemKeys}`、`C1784{spotID, teamID, deckID, buffCardIDs, buffHP, buffRecover}`、`C1785{appellationID}`、`C1786{skillID, targetKey}`、`C1787{categoryID}`、`C1788(⊂C1779){disableSpellAnimation, disableEffectAnimation, disableAttackAnimation, magicShieldMode, hideGuardian, selectTarget[]}`、`C1789{buffCardID}`、`C1790{slotID}`、`C1791(⊂C1801){monsterAttackList, hideSpellSprite, itemFilterList, fishingPullSize, useAutoPotionType, worldBossItemFilterList, monsterIgnoreList, fishingPull, hideParticles, fishingSize, monsterPriorityList, hideMagicDoll, monsterFilterList, useTargetHPBar, useHPEffect, hideAppellation, disablePickItemInGuildRaid, lockDaylight, status, urgentBlacklist, optimizeFishCatching, useAutoPotionEx, hideParticlesOption, fishingAutoPull, monsterAutoList, isLiveMode}`、`C1792{itemID, amount}`、`C1793{hardMode}`、`C1794{action}`、`C1795{questID}`、`C1796{page, pos}`、`C1797{buffCardID}`、`C1798{routineID}`、`C1799{skillID}`、`C1800{pointer}`、`C1802{teleportID}`、`C1804{floor, buff, speedMode, hardMode}`、`C1805{distributionMode}`、`C1806{spotID}`、`C1807{mode}`、`C1808{zoneID}`、`C1809{deckID}`。

**回應**（`p095.*`）：基類 `C2012{message, status}`，`m7256()` 檢查 `status == "success"`（解碼自 XOR pair）；`C2010<T>{data}` 加載荷。具型回應：
- `C2014{activated}`（cmd 0）、`C2011{isReady, recvTimer, scheduleUpdateTimer}`（cmd 3＝插件就緒/心跳）
- `C2006{landID, timer}`、`C2007{x, y}`（座標）、`C2015{count}`
- `C2008{event[], level, spotID, restTime, exist, startTime, remainHP, second, action, reward}`（buff 卡事件）
- `C2013 ⊂ C2010<C0976> + {useInventorySlot, maxInventorySlot}`（背包）
- `C2016 ⊂ C2010<List<Integer>> + {curFloor, tryCount}`（塔的層數/嘗試次數）
- `C2018{teamID, event[], buffCardID, spotID, restTime, buffCardIDs, buffs, startTime}`（隊伍/spot 狀態）
- **`C2017`＝全量狀態快照**（cmd 201）：`maxHP/curHP/maxMP/curMP, x/y, zoneID/worldID/serverID, mapName, level, exp(float), targetID/targetType, self, auto, duel, fishingStage, equipSet, appellationID, earthObjectID, leaf, selectID/selectType, masterGroupID, party*(partyInviter, partyInviterServerID, partyTargetKey), zone, recvTimer, …`——bot 決策的主資料源。

### 3.3 命令表（C0755 accessor → cmd；★＝C0882 呼叫頻率高）

| cmd | 請求類別/欄位 | 回應 | C0755 方法 | 語意（由欄位與呼叫點推判） |
|---|---|---|---|---|
| 0 | C1801 | C2014{activated} | m3908 ★ | 插件/注入是否 activated（bot 等待迴圈轮询；false → m4620 重新啟動注入） |
| 1 | C1807{mode} | C2012 | m3957 ★ | 設定 mode |
| 2,6,8,10,11,403,415 | C1779{toggle} | C2012 | m3869★ m3902 m3918 m3938★ m3871 m3930★ m3929 | 各布林開關（自動補藥/防衛/釣魚…依設定欄位） |
| 3 | C1801 | C2011{isReady,…} | m3932 ★ | 插件就緒/heartbeat 查詢 |
| 5 | C1788{…animation/hide…} | C2012 | m3886 | 動畫/圖形抑制設定 |
| 7 | C1777{partyMode, partyCounterattack, partyPickItem} | C2012 | m3950 ★ | 組隊設定 |
| **9** | C1794{action} | C2012 | **m3907 ★424** | 狀態機動作派發（畫面/page 動作 id；bot 主迴圈核心） |
| 101 | C1801 | C2010<List\<C0729\>> | m3928 | 角色清單（type-105 推送後查詢） |
| 102,104 | C1800{pointer} | C2012 | m3911★ m3926 | pointer 操作 |
| 201 | C1801 | **C2017 全量快照** | m3955 | 角色/目標/地图全狀態 |
| 202,224 | C1801 | C2013（背包+slot 數） | m3901 m3891 | 背包查詢 |
| 203 | C1801 | C2010\<C0981\> | m3909 | 狀態查詢 |
| 205–209,211,217,218,220,221,223,225–227 | C1801 | 各 List/物件（C0740/C0746/C0976/C0751/C0731/C0749/C0980/String/C0741/C0748/C0979/C0730/Integer） | m3924★ m3948 m3889 m3873 m3893 m3898 m3941 m3897 m3917 m3870 m3877 m3949 m3922 m3881 | 遊戲資料查詢（怪物/物品/buff/任務/航點…model 類別 C0729–C0751） |
| 210,222 | C1799{skillID} | C2010\<Boolean\> | m3890★ m3951★ | 技能（是否)可用查詢 |
| 212 | C1801 | C2006{landID,timer} | m3882 | land/timer |
| 213 | C1801 | C2007{x,y} | m3887 | 自己座標 |
| 214 | C1789{buffCardID} | C2008（事件+HP+reward） | m3921 | buff 卡狀態 |
| 215 | C1806{spotID} | C2018（team/buff/spot） | m3925（FloatingViewService ★） | spot/巡邏點狀態（UI 顯示） |
| 216 | C1809{deckID} | C2015{count} | m3936 | deck 計數 |
| 219 | C1793{hardMode} | C2016{curFloor,tryCount}+List | m3905 | 塔/副本層數 |
| **402,410** | C1781{x,y} | C2012 | m3879★ m3935★（m3919/m3931 相對於目前座標換算後呼叫） | **移動到 (x,y)**——世界內行走 |
| **409,431** | C1786{skillID, targetKey} | C2012 | m3920★ m3946★（m3910/m3940/m3872 包装；targetKey=0 → 自身/現目標） | **對目標放技能／攻擊** |
| 416,435,436 | C1778{name, serverID} | C2012 | m3914 m3884 m3868 | 依名字+serverID 選取/攻擊目標 |
| 404,405,406,418,419 | C1803/C1792{itemKey/itemID, amount} | C2012 | m3937★ m3934 m3956★ m3944★ m3892 | **物品使用/拾取/補給**（key 或 id+數量） |
| 444 | C1783{itemKeys[]} | C2012 | m3954 | 批次物品 |
| 414 | C1796{page, pos} | C2012 | m3900 | 背包頁/格子操作 |
| 421,422 | C1784{spotID, teamID, deckID, buffCardIDs, buffHP, buffRecover, varargs} | C2012 | m3913 m3939 | spot/隊伍/buff 卡組合操作 |
| 445 | C1780{groupID} | C2012 | m3899 | 隊伍 group |
| 401,411,412,413,425,426,432,437,438,439,440,441,443 | 各 int 參數類（zoneID/buffCardID/slotID/teleportID/routineID/questID/distributionMode/categoryID/appellationID…） | C2012 | m3904 m3960 m3874 m3947 m3888 m3876 m3906 m3878 m3875 m3880 m3896 m3945 m3912 | 單值動作（传送/任務/稱號/分類…） |
| 407,408,417,420,423,424,427–430,433,434,442 | 混合（long pair/bool） | C2012/Boolean | m3956 m3883 m3915 m3903 m3943 m3927 m3942 m3923 m3959★ m3866 m3916 m3894 | 複合動作 |
| **-1** | C1791（26 欄 full config） | C2012 | **m3933**（status=false）/ **m3895**（status=true+全設定） | **bot 啟動/停止＋設定同步**：m3895 把 C1244 設定模型（怪物過濾/優先/忽略/自動清單、物品過濾、釣魚、動畫隐藏、自動補藥、isLiveMode…）一次推給插件（C0882:41790）；m3933 停止 |

### 3.4 Bot 動作如何到達遊戲（端到端）

```
C0882 bot 執行緒（m4504/m4508/m4684 三迴圈 + 地图狀態機）
  ├─ 讀狀態：C0755.m3955()(cmd201→C2017 快照)、m3887(座標)、m3924/3941/…(清單)
  ├─ 決策：技能/補給/尋路/釣魚/組隊流程（f4316=C1244 設定、f4313=航點路徑）
  ├─ 下達：m3879/m3935(移動 x,y)、m3920/m3946(技能 skillID+targetKey)、
  │        m3937/m3956(物品)、m3914/m3884(名字選目標)、m3933/m3895(起停+設定)
  ├─ 序列化：C1742.m7106 → Gson JSON {timestamp, sign, cmd, …}
  ├─ 傳輸：SocketUtils.m4273(6444,…) → libhelper JNI nativeSendRequest → TCP 127.0.0.1:6444
  ├─ 插件侧（游戏程序內, arm64, 經 native bridge）：jsoncpp 解 JSON → cmd dispatch
  │        → libAK hook（AKHookFunction/AKJavaHookMethod/AKPatchMemory）直接操作遊戲記憶體/函式
  │        → 繪製 SELF/AUTO 標記、腳本光標；必要時經 curl/BoringSSL 外聯
  └─ 回應：{message, status:"success", data:…} → C1742.m7105 → p095 封套 → bot 續行
UI 層（對話框/選單/設定頁）則走另一條 core 程序通道（libengine 截圖+TouchComponent 點擊，
  `--end--` 協定），與 6444 並存、互不取代。
```

---

## 4. 對補丁的含意

1. **補丁面與插件面完全解耦**：現行破解（19 處 smali，全在 `ॴ/Խ.smali`＝C0882 的 auth gates）只動 Java 驗證門；RC4 資產、注入鏈、libload、libplugin64.so、6444 協定全部原樣。插件**不讀序號/不連驗證伺服**也照常供資料——這解释了「離線 bot 可跑、只有遊戲自身需要 DNS」的實測結果。插件的 `activated`（cmd 0）指注入啟動狀態，與序號 auth 正交。
2. **金鑰暴露位置決定可補丁性**：K1 是 dex 內 StringFog 字面值（Java 層可見可改）；**K2 藏在 libload_x64.so 的 .rodata**（native 層）。若未來要改插件內容（新增命令、改 hook、解混淆字串表），改的必須是 `libplugin64.bin` 本身＋以 **K2 重新 RC4** 寫回 assets；只動 dex 碰不到插件行為。libplugin64 無 arm64/x64 雙版本——單一 ARM64 插件在 x86_64 機上靠 native bridge（houdini/libnb）執行，hook 的是 ARM 遊戲碼；想要 x86 原生插件效能需新增第二條 libload/plugin 變體。
3. **decrypted/libplugin64 的正確解法**：舊檔是 K1 多剝一層的產物（rc4(K1)∘rc4(K2)(ELF)）。重現本體：`rc4(K2, native/assets_libplugin64.bin)` → 7,472,064 B arm64 stripped .so。後續分析（符號、hook 點、字串表）應以這顆真身為準；`decrypted/` 若重產，libplugin64 應改用 K2（或保留雙檔並標註）。
4. **6444 協定是「游戏 API」，擴充成本低**：Gson JSON + 整數 cmd + 具型回應封套（status=="success"/data）。新增一個 bot 动作＝新 p090 子類（@SerializedName 欄位）＋ C0755 一個 static 方法＋插件侧 handler；但插件自身字串表執行期才解開（檔內無明文 cmd 名），插件侧改动需要 rebuild libplugin64.so（libAK/Obfuscator-LLVM 工具鏈）。`sign` 欄位 Java 側從不赋值——若要做请求簽章，預留點已存在。
5. **port 6444 實為 native 常數**：`SocketUtils.m4273` 的 port 參數在 Java 端被丢弃（所有呼叫點都傳 6444，nativeSendRequest 自管連線）。補丁若要換 port/重連策略，改的是 libhelper.so 而非 Java——與「libhelper 不动（SHA-256 門禁）」的現行策略一致，維持原樣即可。
6. **字串雙層混淆的最終圖**：Java UI/邏輯字串＝StringFog（base64⊕base64，key `LMWhatTheDucking2021`，3,274 條已解）；資產＝RC4（K1/K2）；插件自身字串表＝插件內建 RC4 執行期解開（檔內僅見 OpenSSL/curl/jsoncpp/libAK 明文）。三層各自封裝，互不依赖——任何單層補丁都不影響其他層，這是本 APK「改 dex 即萬能」的物理基礎。

---

## 附：证据檔案索引

| 证据 | 位置 |
|---|---|
| K1 字面值＋m4593 解密流程 | `jadx-out/sources/p015/C0882.java` L38208–38281（m4593）、L4224–4275（m4516）、L38216（金鑰 pair） |
| RC4 實作 | `jadx-out/sources/p099/C2061.java`（KSA/PRGA）、`C2072.java`（m7459） |
| raw copy | `jadx-out/sources/p007/AbstractC0849.java` L306–327（m4404） |
| K2＋libload 路徑字串 | `decrypted/libload_x64` .rodata @0x798E0–0x7997E |
| 6444 client | `jadx-out/sources/com/lineagem/botv3/util/SocketUtils.java`、`p086/C1742.java`（Gson）、`p090/C1775–C1809`、`p095/C2006–C2018`、`p040/C1198–C1201`（推送） |
| 命令 accessor | `jadx-out/sources/com/lineagem/botv3/plugin/C0755.java`（95 個 static 方法） |
| 推送处理 | `C0882.java` L38171–38205（mo4201）、`FloatingViewService.java` L4269（type 105）、L3714/L6528（mo4181/mo4256） |
| 執行期載入 | `v2_log.txt` L1156–1168（libplugin64.so via native_bridge）、`botv3_log.txt` |
| 既有報告 | `天堂M助手+1209-報告.md` §1.3–1.4、§5.1；`decoded_strings.txt` L62–71、L601 |