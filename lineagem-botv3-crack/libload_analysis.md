# libload_analysis.md — 天堂M助手+ 載入器層（`libload_x64` / `libload_arm64`）逆向

- **日期**：2026-12-15（唯讀分析；本檔 + `tools/dbg_ll*.py` + `dbg_ll*_out.txt` 為寫入產物）
- **目標**：`decrypted/libload_x64`（793,272 B，x86-64）與 `decrypted/libload_arm64`（969,496 B，AArch64）——APK 內兩個注入載入器。回答四題：① x64 entry/init 流程與「handshake」內涵、6444/config 值落點；② plugin 全域 **[0x654378]** 由誰寫入、何時留 null；③ libAK 內嵌與 AKRegisterNative/AKLoadMemoryDex 載入期用法；④ 6444-down 失效假說排名。
- **工具**：python（capstone 5.0.7、struct、re、pickle）；ELF/reloc/dynsym 手動解析；rip-relative/adrp 交叉引用；复用 `pinit_cache.pkl`（plugin 1,001,815 指令反組快取）+ `pinit_plt.json`。腳本見 §9。
- **交叉檔案**：`plugin_init_analysis.md`、`plugin_analysis.md`、`native_analysis.md`、`ollvm_unflatten.md`、`v2_log.txt`、`FINDINGS.md`。

---

## 0. 10-line summary（lead 索取）

1. **兩個載入器同一流程、不同觸發事件**：`libload_x64` 與 `libload_arm64` 都（a）把內嵌 libAK blob 寫到 `/data/local/tmp/libAKx64.so` → dlopen → dlsym **`AKHookFunction`** → 存全域指標；（b）用 AKHookFunction **hook 遊戲的函式庫載入入口**；（c）触发時 RC4-K2 解 `libplugin64.bin`（7,472,064 B）→ 寫 `/data/local/tmp/libplugin64.so` → dlopen → remove。**x64 hook = NativeBridgeItf 的 loadLibrary（itf+0x10/itf+0x70 版本分流）；arm64 hook = libc `unlink`**（[0xd1ca8] = GLOB_DAT sym#193 = `unlink`）——觸發事件不同、效果相同。
2. **Handshake 內涵（Q1 核心）＝ hook 本身 + 檔案副作用，無任何 argv/env/共用 struct**：載入器不把參數交給 plugin；plugin 的 init（字串解密、service thread、server setup）全在 dlopen 後自行完成。x64 替身函式 0x18C80/0x18D60：`strstr(path,"com.gamania.lineagem") && strstr(path,"/liblineage_sharedcpp.so")` 雙匹配 → RC4 寫檔 → 經 bridge 載入 → remove → tail-call 原函式（原指標存 [0xC2350]/[0xC2358]）。**v2_log 17:11:48.872→.955 四行（avc create libplugin64.so → nb loadLibrary libplugin64.so → avc unlink → nb loadLibraryExt liblineage_sharedcpp.so）與此流程逐字吻合**——plugin 載入由遊戲自己載入 liblineage_sharedcpp.so 触发。arm64 替身 0x1959c 多了 **once-flag byte [0xfc4d8]**（只載入一次）且**直接 dlopen**（不经 bridge）。
3. **6444 與 config 值全部不在載入器靜態映像**：libload_x64/arm64 無 "6444" 字串、無 u32 0x192C、u16 命中全為編碼碎片；plugin 亦無（0 u32、31 個 u16 碎片、無字串）。**6444 落在 `libhelper.so`**（client 端）：htons(6444) = BE `19 2c` ×24/ABI 於資料段 + connect 邏輯；Java `SocketUtils.m4273(6444,req)` 的 port 參數被丢弃 → `nativeSendRequest` 自管 6444 連線（native_analysis §A）。**plugin listen port = [server-obj+0] 執行期值**（service setup 鏈填入，無靜態模板）；IP = `"127.0.0.1"`（plugin 字串 @0x62731a，檔內加密）→ tagged config → `inet_aton` → sin_addr；backlog = [server-obj+4]；listen fd = [server-obj+0x38]。
4. **[0x654378] 由誰寫入（Q2）**：＝plugin 全域物件 @0x654000（seg[3] .bss）的 **+0x378 欄位**，存 **server struct 指標**；accept-loop driver 0x29cf64（`adrp x8,#0x654000; ldr x0,[x8,#0x378]; bl 0x2eabf8`）讀它。**無任何直接 `str [reg,#0x378]` 非 null 寫入**（adrp+add、computed add、stp、mov-imm、reloc 全掃為零，僅 teardown 的 xzr）。**寫入者＝plugin 自身 setter 家族 @0x4695e4..0x469710**：`str w8(2),[x24,#0x360]`（state=2）→ `add x2,x0,#0x378`（對稱路徑 `add x2,x0,#0x370`）→ `bl 0x46a58c`（通用 slot registrar，callback 經 [sp]=0x46a530/0x46a554）。**teardown 0x469714 為鏡像**（讀 state、經 0x46af84 置 null +0x370/+0x378）。**libload 永不觸碰 [0x654378]**（其全域為 0xC2350/0xC2358/0xC2370；arm64 0xfc4c0/0xfc4d0/0xfc4d8）。
5. **[0x654378] 何時留 null**：(a) service thread（init[6]→pthread_create(0x285604)→`b 0x65c000`）未完成 server setup——cgroup "No space left on device" thread 上限使 pthread_create 失敗、或 houdini 髒狀態使 thread 早夭；(b) server-open 鏈（0x2ea34c：socket(AF_INET,SOCK_STREAM,IPPROTO_TCP)→setsockopt(SO_REUSEADDR)→bind{AF_INET,htons([obj+0]),inet_aton("127.0.0.1")}→listen(fd,[obj+4])）先失敗（bind 失敗→fd=-1→struct 未注册）；(c) teardown 已跑（session 結束/重注入）。
6. **libAK 三份內嵌blob（Q3）**：libload_x64 嵌 **x86-64 libAK 176,848 B（0x2b2d0）machine=62 md5 `df1743d7…`**（file off 0x96060，AndHook，build "Jul 19 2018"，49 個 AK*/JNI  exports）；libload_arm64 嵌 **AArch64 libAK 173,160 B（0x2a468）machine=183 md5 `eb19ce68…`**；plugin 嵌 **libAK_arm 173,160 B machine=183 md5 `60420333…`**（`_binary_libAK_arm_so_start/end/size`＝plugin 僅有 9 個 defined sym 之一組）。**arm64 載入器 blob ≠ plugin blob（同size、異md5）＝兩個不同 build**。載入期**只有 `AKHookFunction` 被 dlsym**（載入器 rodata 唯一 AK* 字串）；**AKRegisterNative/AKLoadMemoryDex 是 libAK 的 export、僅被 libAK 內部引用**（blob .dynstr @0x11bc/0x120d + .rodata registry @0x203fc），載入器與 plugin 都不呼叫。plugin 執行期 dlsym **AKHookFunction + AKPatchMemory**（字串 @0x6272a1/0x6272b0），经 **dlopen(NULL,RTLD_LAZY)+dlsym**（全域 handle，0x3a0bcc）或 list-walk dlsym（0x3a083c）解析。
7. **x64 DT_INIT（0x18880）完整鏈**：canary → `call 0x18a60`（libAK 寫檔/dlopen/dlsym/remove，AKHookFunction→**[0xC2370]**）→ nb dance（dlopen libnb.so(2)→fallback libhoudini.so(2)→dlsym "NativeBridgeItf"→itf；`cmp dword[itf],2` 版本分流：**≤2→itf+0x10、>2→itf+0x70**；fallback 0x19500=libhoudini、0x19450=libnativebridge `_ZN7android23NativeBridgeLoadLibraryEPKci`）→ hook 注册（0x18a18 state machine：`AKHookFunction(*(itf+0x10),0x18D60,0xC2350)` 或 `AKHookFunction(*(itf+0x70),0x18C80,0xC2358)`）。AKHookFunction 本體（libAK blob 0x1a6d0）＝slot table（320×0x40）+ trampoline mmap + `*orig_out`=trampoline。
8. **arm64 DT_INIT（0x1940c）**：`bl 0x1943c`（inline libAK 流程：fopen "w"→fwrite(blob [0xd1f88]=[GLOB_DAT `_binary_libAK_so_start`],1,[0xd1f50]−[0xd1f88]=0x2a468,f)→fclose→dlopen(2)→dlsym "AKHookFunction"→**str x0,[x27,#0x4d0]＝[0xfc4d0]**→remove）→ tail `br x3` ＝ **AKHookFunction([0xd1ca8]=unlink, 0x1959c, 0xfc4c0)**。替身 0x1959c：雙 strstr → once-flag [0xfc4d8] → `bl 0x196e0`（RC4，K2@0x99130 len 0x40）→ **dlopen(libplugin64.so,2) 直接載入** → remove → tail-call [0xfc4c0](path)。
9. **6444-down 失效排名（Q4）**：①service thread 沒起來/thread 上限（cgroup→pthread_create 失敗或 houdini 髒狀態早夭）→[0x654378] 留 null；②trigger 事件未 firing（hook 装設晚於遊戲載入 sharedcpp、或路徑不匹配 strstr）；③bind/listen 失敗（port 被佔/[obj+0]=0 config 未達→fd=-1→struct 注册了但 accept 回 -1）；④itf 版本錯配（x64 `cmp dword[itf],2` 走錯 itf+0x10/+0x70 分支→hook 錯函式）；⑤dlopen(libplugin64.so) 失敗（avc denied + **AndHook mmap failed errno=22 ×14**，maps ×7＝已 mapped、失敗在 map 後）；⑥teardown 置 null 未重建；⑦tagged-config null gate→listener 走 AF_UNIX 路徑（family=1、path、len<0x6c）而非 TCP。
10. **舊文件 corrections**：libAK size——x64 blob **176,848 B**（0x2b2d0）、arm64/plugin blob **173,160 B**（0x2a468）；plugin_analysis 的「465,758 B」與 plugin_init_analysis 的「173,288」皆誤。**0x2ea0b8＝幾何/距離 helper**（sqrt(dx²+dy²)/100.0 + "vector" log），**非** server-creation wrapper（corrects plugin_init_analysis 的 "caller chain → 0x2ea0b8" 歸屬）；真正 server-open＝0x2ea34c（經 dispatch table 间呼叫、無直接 bl）。**arm64 hook target＝libc `unlink`**（非 bridge loadLibrary）。

---

## 1. 檔案與 ELF 概覽

| 項 | libload_x64 | libload_arm64 |
|---|---|---|
| 大小 | 793,272 B | 969,496 B |
| machine | 62（x86-64） | 183（AArch64） |
| 編譯器 | Obfuscator-LLVM clang 6.0.0 + GCC 4.9（native_analysis §1.4） | 同（OLLVM 扁平化） |
| `.text` | 0x18120..0x70b00 | 0x18f30..0x98f30 |
| `.rodata` | 0x798a0 | 0x99110..0x9c8e8 |
| `.data`（內嵌 libAK） | 0x97000..0xC2370 | —（blob @0xd2038） |
| init_array | [0]=0x18130（libc++ TLS）；DT_INIT=0x18880、DT_FINI=0x18120 | **1 個 NULL slot（no-op）**；DT_INIT=0x1940c |
| NEEDED | liblog/libm/libstdc++/libdl | liblog/libm/libstdc++/libdl |
| 內嵌 libAK blob | **0x96060、176,848 B（0x2b2d0）、machine 62、md5 `df1743d7…`** | **0xc2038、173,160 B（0x2a468）、machine 183、md5 `eb19ce68…`** |
| 內嵌 plugin 密文 | `libplugin64.bin` 7,472,064 B（RC4-K2） | 同 |

**載入器字串（x64 @0x798e0–0x79a56 / arm64 @0x99110–0x9c8e8，兩邊同集合）**：`/data/local/tmp/libplugin64.bin`、**K2 @0x79900/0x99130**（`92G8ndJBurUaujnoMyMkD@72D4ncR@ps3k3dJyfnmco8e-tkK@Rn6iFmd-VWvFB3`，64 B）、`/data/local/tmp/libplugin64.so`、`"w"` @0x79960、`/data/local/tmp/libAKx64.so` @0x79962、**`AKHookFunction` @0x7997e**（載入器唯一 AK* 字串）、libnb.so/libhoudini.so/`NativeBridgeItf`/libnativebridge.so/`_ZN7android23NativeBridgeLoadLibraryEPKci`、`/proc/%d/cmdline`（x64 無 xref）、`/proc/self/cmdline`（arm64 @0x1a468 有 xref）、`com.gamania.lineagem`、`/liblineage_sharedcpp.so`。其餘＝靜態 libc++/gabi++。**無 getenv/setenv、無 socket imports、無 pthread_create、無 __system_property_get**（載入器本身不開 server）。

**6444（0x192C）搜索**：兩載入器皆無 "6444" 字串、無有意義 u32 0x192C（x64 u16 命中＝eh_frame_hdr FDE ptr @0x8d740 + libAK blob `movaps [rip+0x1192c]` 位移 @0xa4360；arm64＝dynsym @0x53768 + eh_frame @0xad398 + gcc_except_table @0xbb17d，全為巧合）。plugin：31 個 u16 命中全在 seg[0]R/seg[1]RX/seg[4]RX 的編碼碎片或資料表、0 個 u32、無字串。**⇒ 6444 無處靜態存在，必來自執行期。**

---

## 2. libload_x64 entry/init 流程（完整解碼）

### 2.1 init_array[0] = 0x18130（libc++ TLS init）
`pthread_key_create` + `pthread_mutex_init` + `__cxa_atexit`；相鄰 0x181c2/0x18310 做 62× `sub_62780`/`sub_5e1b0`（.bss 目標）＝libc++ 靜態初始化。與業務邏輯無關。

### 2.2 DT_INIT = 0x18880
canary → **`call 0x18a60`**（libAK 流程，§2.3）→ 內联 nb dance（§2.4）→ hook 注册 state machine @0x18a18（§2.5）。

### 2.3 0x18a60 ＝ libAK 寫檔流程
```
fopen("/data/local/tmp/libAKx64.so", "w"@0x79960)
fwrite(_binary_libAK blob [0x96060..0xC1330), 1, size=0x2b2d0, f)   ; ptrs via GOT [0x96538] 區
fclose
dlopen("/data/local/tmp/libAKx64.so", RTLD_LAZY=2)
dlsym(handle, "AKHookFunction"@0x7997e)
store fn ptr -> global [0xC2370]   (.bss)
remove("/data/local/tmp/libAKx64.so")
```
blob＝x86-64 AndHook 引擎（build "Jul 19 2018"），49 個 AK*/JNI exports（AKHookFunction/AKHookFunctionEx/V、AKRegisterNative、AKLoadMemoryDex、AKLoadClass/FileDex/PathDex/Image、AKJavaHookMethod、AKPatchMemory、JNI_OnLoad）。**AKHookFunction 本體（blob 0x1a6d0）**：`rbx=arg3(orig_out)`、`rsi=arg2(replacement)`、`lock xadd [global_count],1` 取 slot（上限 0x140=320）、slot table 320×0x40-byte entries、`call 0x1a790`（mmap 0x1000 trampoline page）、`*orig_out = trampoline`。⇒ 经典 AndHook native hook：replacement 经 *orig_out 呼叫原函式。

### 2.4 nb dance（取得 NativeBridgeItf）
```
dlopen("/system/lib64/libnb.so", 2)  -> handle
  fallback: dlopen("/system/lib64/libhoudini.so", 2)
dlsym(handle, "NativeBridgeItf"@0x799c0) -> itf   (rbx)
cmp dword [itf], 2        ; itf->version
version <= 2  -> itf+0x10 = loadLibrary(path,1) fn
version >  2  -> itf+0x70 = loadLibrary(path,1,ns) fn
```
fallback 函式：0x19500＝dlopen libhoudini→dlsym NativeBridgeItf→`call [itf+0x10](rbx,1)`；0x19450＝dlopen libnativebridge.so→dlsym `_ZN7android23NativeBridgeLoadLibraryEPKci`→`call(rbx,1)`。（重复出现於 0x18b90/0x19500/0x19450＝OLLVM  dup。）

### 2.5 hook 注册（DT_INIT state machine @0x18a18）
```
load [0xC2370]=AKHookFunction -> [rsp+8]
version<=2:  AKHookFunction( *(itf+0x10), replacement=0x18D60, orig_slot=0xC2350 )
version>2 :  AKHookFunction( *(itf+0x70), replacement=0x18C80, orig_slot=0xC2358 )
```
⇒ **libload hook 住 native-bridge 的 loadLibrary，装兩組替身（新/舊 itf 版面配置），原函式指標存 [0xC2350]/[0xC2358]。**

### 2.6 替身函式 0x18C80 與 0x18D60（同一邏輯、兩入口）
```
strstr(path, "com.gamania.lineagem")      ; @0x18c94/0x18d71
strstr(path, "/liblineage_sharedcpp.so")  ; @0x18ca9/0x18d94
both match:
   call 0x18e30                            ; RC4-K2 解密寫檔（§2.7）
   call 0x195a0("/data/local/tmp/libplugin64.so", flag)
        ; 0x18D60 传 esi=0；0x18C80 传 arg3
   remove("/data/local/tmp/libplugin64.so")
   tail-call original: [0xC2350]/[0xC2358](path, flags, ...)
strstr#1 fails -> 直接 call original
```
**⇒ plugin 載入由遊戲自己的 native-bridge loadLibrary(liblineage_sharedcpp.so) 触发**（每 process 一次、由 strstr 匹配守护；x64 無显式 once-flag——重 hook 語義 TBD；arm64 有 once-flag byte）。**v2_log 17:11:48.872→.955 四行完全吻合**：avc denied create libplugin64.so（.872，RC4 寫檔）→ `native_bridge2_loadLibrary /data/local/tmp/libplugin64.so`（.887）→ avc denied unlink libplugin64.so（.949，remove）→ `native_bridge3_loadLibraryExt …/liblineage_sharedcpp.so, 2, 0x4`（.955，tail-call 原函式）。替身在 tail-call 原函式**之前**做完 RC4+dlopen+remove，故 log 順序如此。

### 2.7 0x18e30 ＝ RC4-K2 解密寫檔函式
C++ iostream（0x21320 ifstream；0x1cc90/0x1cde0 open w/ edx=0xc；0x19180 seek、0x19270 tell、0x19320 read 全 7,472,064 B 进 `_Znam` buffer）→ **RC4 with K2**（0x1905b：`lea rsi,[K2]; lea rdi,[rsp+8]; mov edx,0x40`(len 64)`; call 0x1e1a0` key-sched；0x1e2f0 apply）→ `fopen("/data/local/tmp/libplugin64.so","w"@0x79960)`（0x19081/0x1908f）→ `fwrite(buf,1,size,f)`（0x190b2）→ fclose（0x190ba）→ free。

### 2.8 0x195a0 ＝ bridge-load plugin 函式
```
dlopen("/system/lib64/libnb.so",2) -> [rsp+0x20]
  fallback dlopen("/system/lib64/libhoudini.so",2) -> rbx
dlsym(handle, "NativeBridgeItf"@0x799c0) -> rbp=itf ; [rsp]=itf
state machine (0x692d4fab -> ...):
  *[itf+0x70](path, 1, 3)        ; @0x196b0（[rsp+0x10]=*[itf+0x70]）
  [itf+0x10](path, 1)            ; @0x19749
  *[itf+0x70](path, 1, arg2)     ; @0x19795（[rsp+8]=itf+0x70、rdx=[rsp+0x18]=saved arg2）
```
⇒ 经 native bridge 載入 libplugin64.so；itf+0x10 vs itf+0x70 ＝ 兩種 NativeBridgeItf 版面（與 §2.4 版本檢查一致）。

### 2.9 cmdline 函式 0x197e0 / 0x198b0（無直接呼叫者）
0x197e0(pid=edi, buf=rsi)：`sprintf(buf,"/proc/%d/cmdline",pid)`→fopen(mode @0x79a2c="r")→fgets(buf,8,f)→fclose。0x198b0：calloc(0x400)+同流程+pid==-1 檢查（ebx）→ 可能走 /proc/self 路徑。**两者無直接 call 呼叫者**（indirect/dead——x64 缺 /proc/self/cmdline xref，arm64 有 @0x1a468）。屬早期載入器邏輯殘留或经 dispatcher 间呼叫。

### 2.10 PLT map（x64）
0x173a0=dlopen、0x173b0=dlsym、0x173d0=fopen、0x173e0=remove、0x173f0=fwrite、0x174e0=fread。

---

## 3. libload_arm64 變體

### 3.1 DT_INIT = 0x1940c
```
str x30,[sp,#-0x10]! ; bl 0x1943c            ; libAK 流程（§3.2）
x3=[0xfc4d0]; x0=[0xd1ca8]; x1=0x1959c; x2=0xfc4c0
ldr x30,[sp],#0x10 ; br x3                   ; = AKHookFunction( 0xd1ca8, 0x1959c, 0xfc4c0 )
```
init_array＝**1 個 NULL slot（no-op）**——所有工作都在 DT_INIT。

### 3.2 0x1943c ＝ inline libAK 寫檔流程
```
fopen("/data/local/tmp/libAKx64.so", mode@0x9c135="w")          ; 0x1947c
fwrite(x21=[0xd1f88]=[GLOB_DAT _binary_libAK_so_start], 1,
       [0xd1f50]-[0xd1f88] = 0x2a468 = 173,160, f)              ; 0x1953c
fclose
dlopen("/data/local/tmp/libAKx64.so", 2) -> handle[sp+8]        ; 0x19550
dlsym(handle, "AKHookFunction"@0x991ac)                         ; 0x19514
str x0, [x27,#0x4d0]  -> [0xfc4d0] = AKHookFunction             ; 0x1951c
remove("/data/local/tmp/libAKx64.so")                           ; 0x1956c
```
（GLOB_DAT relocs：0xd1ca8→sym#193=`unlink`、0xd1f50→`_binary_libAK_so_end`、0xd1f88→`_binary_libAK_so_start`、0xd1f80→codecvt typeinfo（無關、恰好相邻）。）

### 3.3 hook target [0xd1ca8] ＝ libc `unlink`（與 x64 不同！）
arm64 替身 0x1959c 挂在 **libc unlink** 上：遊戲 process 每次 unlink(path) 都进替身；path 须同时含 "com.gamania.lineagem" + "/liblineage_sharedcpp.so" 才做事。**⇒ arm64 trigger＝遊戲 unlink 一個含 game+sharedcpp 的路徑**（如 houdini/native-bridge 抽取副本清理、或遊戲自身 temp 抽取），与 x64 的 loadLibrary trigger 是**不同事件、相同效果**（game init 時 firing 一次）。arm64 流程為純靜態解碼（v2_log 為 x64/LDPlayer9 run；arm64 跑於 arm64 硬體）。

### 3.4 替身 0x1959c（完整解碼）
```
x19 = arg0(path)
strstr(path,"com.gamania.lineagem")            ; 0x195cc -> [sp+8]
  null -> tail-call original
strstr(path,"/liblineage_sharedcpp.so")        ; 0x1966c (x21=0x99282)
  null -> original
else once-flag byte [0xfc4d8]:
  if 0 -> set 1
          bl 0x196e0                            ; RC4 fn（§3.5）
          dlopen("/data/local/tmp/libplugin64.so"@0x99171, 2)   ; 0x1969c  直接載入、無 bridge
          remove("/data/local/tmp/libplugin64.so")              ; 0x196a4
          tail-call [0xfc4c0](path)             ; 0x196dc  br x1, x1=[0xfc4c0]
  if !=0 -> original directly
```
⇒ **arm64：plugin 恰好載入一次、直接 dlopen**（arm64 game process 本身原生、plugin 亦 ARM64，不需 bridge）；once-flag＝.bss byte [0xfc4d8]；orig slot [0xfc4c0]；AKHookFunction [0xfc4d0]。

### 3.5 0x196e0 ＝ RC4 函式（同 x64 0x18e30）
stream open libplugin64.bin@0x99110（edx=0xc mode；0x1e20c/0x1e358）、seek/tell/read（0x19a14/0x19b04/0x19bc0）、`_Znam` buffer、**RC4 key K2@0x99130 w2=0x40（len 64）** via 0x1fc0c（key-sched）+ 0x1fd68（apply）、fopen(libplugin64.so@0x99171, mode@0x9c135)（0x1992c）、fwrite（0x19948）、fclose（0x19950）、`_ZdaPv` free。

### 3.6 arm64 額外參考
/proc/self/cmdline xref @0x1a468（x64 缺）、libnativebridge.so @0x19e60、libhoudini.so @0x19f50/0x1a0e0、cmdline fmt @0x1a2c0/0x1a4bc。PLT stubs（经 stub disasm 建表）：0x185c0=dlopen、0x18660=fclose、0x186f0=strstr、0x18860=fwrite、0x18ce0=dlsym、0x18d50=fopen、0x18340=remove、0x18a80=`_ZdaPv`。

---

## 4. Handshake 答案（Q1 核心）

### 4.1 沒有 argv/env/共用 struct/dlsym-set globals 的 handshake
載入器**不把任何參數交給 plugin**。"Handshake" ＝
1. **hook 遊戲的函式庫載入入口**（x64：NativeBridgeItf loadLibrary；arm64：libc unlink），用 libAK 的 AKHookFunction；
2. **触发事件時**（遊戲載入/unlink liblineage_sharedcpp.so）：RC4 解 libplugin64.bin → 寫 /data/local/tmp/libplugin64.so → dlopen（x64 经 bridge、arm64 直接）→ remove → pass-through 原函式；
3. plugin 自己的 init_array + DT_INIT 之後做全部剩下的事（字串 splitmix64 解密、service thread、server setup）——**全 plugin 內部、無 libload 涉入**。

### 4.2 6444（0x192C）落點
- **不在 libload_x64/arm64**（無字串/u32/有意義 u16）。
- **不在 libplugin64.so 靜態映像**（0 u32、31 個 u16 編碼碎片、無 "6444" 字串）。
- **在 `libhelper.so`**（client 端，兩 ABI 皆有）：`htons(6444)`＝BE `19 2c` **×24/ABI 於資料段**（arm64 群聚 @0x9e094..0x9e0cb 等；x86-64 @0x9669f/0x98d34…）+ connect 邏輯；`SocketUtils.m4273(6444,req)` 的 Java port 參數被丢弃 → `nativeSendRequest(json)` 自管 6444 連線（native_analysis §A：「6444 是 libhelper native 內的立即數」）。
- **plugin listen port＝[server-obj+0] 執行期值**：server-open 函式 0x2ea34c 读 `ldr w20,[x24]`（port，host order）→ `rev w19,w20` + `lsr w9,w19,#0x10`＝htons → `strh w9,[x21,#2]`＝sin_port；`strh w11(2),[x21]`＝sin_family=AF_INET；`inet_aton(ip,&sin_addr)`（0x2ea750/0x2ea78c）；`socket(2,1,6)`→`str w0,[x24,#0x38]`；`setsockopt(fd,1,2,…,4)`＝SO_REUSEADDR；`bind(fd,sockaddr,0x10)`；`listen(fd,[x24+4])`＝backlog。**port 值無靜態模板——由 service setup 鏈執行期填入**（值源在 plugin 靜態映像外：libhelper 的 6444 template / 遊戲 config / service VM 資料驱动指令程式）。

### 4.3 config 值落點
| 值 | 落點 |
|---|---|
| IP `"127.0.0.1"` | plugin 字串 @0x62731a（seed `0xc1015bd6840c8f5a`，檔內加密）→ tagged config → inet_aton → sin_addr |
| port（6444） | [server-obj+0]（u32 host order）→ rev/lsr#16 → sin_port；**無靜態值** |
| backlog | [server-obj+4] |
| listen fd | [server-obj+0x38] |
| server struct ptr | 全域 **[0x654378]**（§5） |
| tagged config | [server-obj+0x20] tag byte + [server-obj+0x28] value（std::string SSO 形态：bit0→heap ptr、else >>1＝size/len） |

---

## 5. [0x654378] 寫入者分析（Q2）

### 5.1 它是什么
全域 [0x654378] ＝ plugin 全域物件 **@0x654000**（seg[3] .bss、zero-init、無 RELATIVE reloc）的 **+0x378 欄位**，存 **server struct 指標**。accept-loop driver 0x29cf64 读它：
```
0x29cf60: adrp x8, #0x654000
0x29cf64: ldr  x0, [x8, #0x378]      ; server struct ptr
0x29cf68: bl   0x2eabf8              ; accept wrapper: accept([x0+0x38]) -> malloc(0x20) conn record
```
driver 本體 0x29cddc＝prologue + `b 0x6de164`（seg[9] thunk-VM accept-loop，ping-pong）。

### 5.2 全扫描：無直接非 null 寫入
穷举扫描（adrp#0x654000+#0x378、adrp+add #0x378、computed `add xA,xB,#0x378`→str/ldr [xA]、`stp/ldp #0x370/#0x378`、mov-immediate、.rela.dyn relocs、qword/u32 資料）——**非 xzr 寫入為零**。全 plugin 僅 4 條 `[#0x378]` 指令：driver ldr（0x29cf64）、teardown ldr+**str xzr**（0x4697e0/0x4697fc）、無關 ldr（0x540e20，page 0x622000→[0x622378]）。

### 5.3 寫入者＝setter 家族 @0x4695e4..0x469710
```
0x469660 区段（x0=全域物件、x19..x23=參數）:
  bl 0x46adb4 ; cmp w0,#1                       ; 前置檢查
  str w8(=2), [x24, #0x360]                     ; state = 2（注册態）
  ; 路徑 A（x5!=0 && x1!=0）:
  add x1, x0, #0x390 ; add x2, x0, #0x370       ; &obj+0x390 / &obj+0x370
  [sp] = 0x46a554 ; bl 0x46a58c                 ; 通用 registrar
  ; 路徑 B（x1==0）:
  add x1, x0, #0x3a0 ; add x2, x0, #0x378       ; &obj+0x3a0 / &obj+0x378   <-- 写 [0x654378]
  [sp] = 0x46a530 ; bl 0x46a58c
```
**0x46a58c＝通用 slot registrar**（收 x0=obj、x1=&fieldA、x2=&fieldB、x3..x5=值、[sp]=callback；store 在其內部经 `str x?,[x2]` 完成——所以代碼裡看不到直接 `str [reg,#0x378]`）。field-address accessor（0x37dce0/0x3ff8b0：`adrp x0,#0x5b5000; add x0,x0,#0x378; ret` 回傳 slot 位址給 VM/dispatcher；0x4362d4：`add x8,x8,#0x378; str x8,[x20]` 存 slot 位址本身）供应位址。**teardown 0x469714 為鏡像**：讀 [x19+0x360] state（0/1/3 分支）、經 0x46af84 置 null [x19+0x370] 與 [x19+0x378]。

### 5.4 何時留 null
(a) service thread（init[6] 0x285518→pthread_create(0x285604)→`b 0x65c000`）未完成 server setup——cgroup "No space left on device" thread 上限使 pthread_create 失敗、或 houdini 髒狀態使 thread 早夭；(b) server-open 鏈（0x2ea34c）先失敗（bind 失敗→fd=-1→struct 未注册進 +0x378）；(c) teardown 已跑（session 結束/重注入）置 null 未重建。**libload 永不觸碰 [0x654378]**（x64 全域＝0xC2350/0xC2358/0xC2370；arm64＝0xfc4c0/0xfc4d0/0xfc4d8）。

### 5.5 server-open 函式 0x2ea34c 補充
0x2ea34c **無直接 bl 呼叫者**（经 dispatch table 间呼叫；qword 参考表見 dbg_ll8 §e）。兩條路徑由 tagged-config gate（0x2ea3e8：`ldrb w9,[x24,#0x20]; ldr x12,[x24,#0x28]; csel x10`）選擇：
- **TCP 路徑**：port←[x24+0]、htons、`strh #2`＝AF_INET、inet_aton(ip)、socket(2,1,6)、setsockopt(SO_REUSEADDR)、bind(…,0x10)、listen(fd,[x24+4])→fd 存 [x24+0x38]。
- **AF_UNIX 路徑**（tagged value < 0x6c）：`strh #1`＝family 1、path string 拷貝進 buffer、bind(fd, buf, len+3)→[x24+0x38]。tagged value ≥ 0x6c → close + [x24+0x38]=-1（失敗）。
accept wrapper 0x2eabf8 同样用 tagged gate（[x20+0x20/0x28]）選「捕获 peer sockaddr」与否，再 `accept([x20+0x38])`→malloc(0x20) conn record {fd,0,0,0}。

---

## 6. libAK 內嵌與 AK API 用法（Q3）

### 6.1 三份內嵌 blob
| blob | 所在 | 大小 | machine | md5 |
|---|---|---|---|---|
| libAK x86-64 | libload_x64 `.data` @0x96060 | **176,848 B（0x2b2d0）** | 62 | `df1743d71253979a629f0e81a1b3f88b` |
| libAK AArch64 | libload_arm64 @0xc2038 | **173,160 B（0x2a468）** | 183 | `eb19ce6826ca517809392464dd79f277` |
| libAK_arm | libplugin64.so @0x61c8ca（`_binary_libAK_arm_so_*` vaddr 0x6288ca/0x652d32/0x2a468） | **173,160 B（0x2a468）** | 183 | `604203332d806eeb2e8a6bdb3ef40f98` |

**libload_arm64 blob ≠ plugin blob（同 size、異 md5）＝兩個不同 libAK build**。x64 blob 含 "AndHook" @blob+0x203d0、build "Jul 19 2018"、49 個 AK*/JNI exports。

### 6.2 載入期只用 AKHookFunction
兩載入器 rodata 的**唯一 AK* 字串＝`AKHookFunction`**（x64 @0x7997e、arm64 @0x991ac）——只有它被 dlsym。**AKRegisterNative / AKLoadMemoryDex 是 libAK 的 export、僅被 libAK 內部引用**（x64 blob .dynstr @0x11bc/0x120d + .rodata registry @0x203fc；"AKLoadMemoryDex" 在 blob 出現兩次＝export 名 + registry），**載入器與 plugin 都不 dlsym/呼叫它们**。載入期 libAK 的 JNI_OnLoad/JNI_OnUnLoad 随 dlopen 跑（遊戲 process 有 ART），但 AKRegisterNative/AKLoadMemoryDex 属 libAK 自身的 dex/native 注册 machinery，非載入器显式使用。

### 6.3 plugin 執行期的 AK 用法
plugin 字串表（執行期解密）有 **`AKHookFunction` @0x6272a1 + `AKPatchMemory` @0x6272b0** + `/data/local/tmp/libAK_arm64.so` @0x627280 + `liblineage_sharedcpp.so` @0x627268。解析途徑：
- **dlopen(NULL, RTLD_LAZY) + dlsym**（全域 handle，0x3a0bcc：`mov x0,xzr; mov w1,#1; bl dlopen; bl dlsym; bl dlclose`）——跨所有已載入庫找符號；
- list-walk dlsym（0x3a083c：迭代 library list、逐个 dlsym）；
- runtime dlopen 函式 0x3a05a4（path 来自 vcall 0x3a025c 的多态返回、flags＝2 或 0x102；**無直接 bl 呼叫者**，经 dispatch table qword @0xa47b8 间呼叫）；第二 dlopen 0x3a0be4（path 組建：`strb w8(0x2f='/')`）。
plugin 自身**不调 AKRegisterNative/AKLoadMemoryDex**（字串表無；僅 embed blob 的 name table 有）。

### 6.4 AndHook 執行期证据（v2_log）
`17:11:52.302 thread 21096 E AndHook : mmap failed with errno = 22` **×14** + 1 条 `mmap at expected address 0x76385dde8000 successfully, size 0x1000`＝libAK 的 trampoline mmap 在 houdini 下大量失敗（errno=EINVAL）、僅 1 個成功——libAK 活跃但受 houdini 髒狀態影響（與失效假說 ⑤ 呼应）。

---

## 7. 6444-down 失效假說排名（Q4）

| # | 假說 | 证据／机制 |
|---|---|---|
| ① | **service thread 沒起來 / thread 上限** | cgroup "No space left on device"→pthread_create(0x285604) 失敗、或 houdini 髒狀態使 seg[9] 入口早夭 → [0x654378] 留 null → driver 读 0 → 無 listener。（plugin_init_analysis ①；cgroup 证据最强） |
| ② | **trigger 事件未 firing** | hook 装設晚於遊戲載入 sharedcpp、或路徑不匹配 strstr（x64 非 bridge 載入；arm64 unlink 路徑缺两子串之一）→ plugin  never 寫檔/dlopen。（v2_log 顯示 17:11:48 有 firing → 属 cold-start-only 失效） |
| ③ | **bind/listen 失敗** | port 被佔（SO_REUSEADDR 仍失敗）、或 [obj+0]=0（config 未達）→ fd=-1 → struct 注册了但 accept 回 -1 → driver 空转無 listener。 |
| ④ | **itf 版本錯配（x64）** | `cmp dword[itf],2` 選 itf+0x10（v≤2）vs itf+0x70（v>2）——走錯分支→hook 錯函式→trigger 不 firing。（LDPlayer9/Android 9 libnb 版本靜態未知） |
| ⑤ | **dlopen(libplugin64.so) 失敗** | avc denied create+unlink、**AndHook mmap failed errno=22 ×14**；maps ×7＝plugin 已 mapped（7 PT_LOAD 全中）、失敗在 map 後（init_array/service thread 未跑）。 |
| ⑥ | **teardown 置 null 未重建** | 0x469714 `str xzr,[x19,#0x378]` 於 prior session/重注入 → driver 读 null → 無 listener 直到重注册。 |
| ⑦ | **tagged-config null gate** | [obj+0x20/0x28] null → listener 走 AF_UNIX 路徑（family=1、path、len<0x6c）而非 TCP → 6444 永不 bind。（0x2ea3e8/0x2eac5c gate） |

Patch#26（heartbeat exit→nop）前後皆無 6444 → 非 auth/re-inject 觸發，與 ①②③ 一致。

---

## 8. 對舊文件的 corrections

1. **libAK size**：x64 blob＝**176,848 B（0x2b2d0）**、arm64/plugin blob＝**173,160 B（0x2a468）**。plugin_analysis.md 的「465,758 B」與 plugin_init_analysis.md 的「173,288」皆誤（0x2a468＝173,160）。
2. **libload_arm64 blob ≠ plugin libAK_arm**（同 173,160 B、異 md5 `eb19ce68…` vs `60420333…`）＝兩個不同 build。
3. **0x2ea0b8＝幾何/距離 helper**（`fsub/fmul/fsqrt/fdiv`＝sqrt(dx²+dy²)/100.0（0x4059000000000000＝100.0）+ "vector" @0x6288ae log），**非** server-creation wrapper——corrects plugin_init_analysis §4.2 的 "server-creation caller chain（0x2e4c08/0x2e9b24/0x30237c/0x302404 → 0x2ea0b8）" 归屬（那四處只是传物件給幾何 helper + 0x2def18/0x2df008 清理）。真正 server-open＝**0x2ea34c**（无直接 bl、经 dispatch table）。
4. **[0x654378] 寫入者＝0x4695e4 setter 家族**（`add x2,x0,#0x378` + 通用 registrar 0x46a58c），非直接 str、亦非 "server-creation caller chain 内的 paired store"——corrects plugin_init_analysis §4.2 的推測。
5. **arm64 hook target＝libc `unlink`**（[0xd1ca8]＝GLOB_DAT sym#193），非 bridge loadLibrary——x64/arm64 触发於不同事件。
6. **plugin 的 maps reader**：0x2e1730/0x2e18d8 fopen **`/proc/self/maps`**（@0x628881，seed `0xcb4f3211c1da01e8`）+ malloc(0x100)＝讀自身 maps（server 區utility）；0x3ed210 fopen **`/dev/tty`**（@0xaa677 明文）+ flag [0x655138]=1。
7. **getenv("OPENSSL_armcap")**（plugin 唯一 getenv @0x398ca0，名 @0xb611a）+ strtoul → flag [0x654da4]＝BoringSSL ARM feature gate（印證 plugin_init_analysis init[9]）。__system_property_get ×2（0x5a72b0/0x5a7608，property @0xb5cd1、buf 0x10）+ getauxval ×11＝SoC/arch 偵測（init[4]/[5]，flag [0x6580e0]/[0x6580e8]），非 port 来源。

---

## 9. 腳本與產物

| 腳本 | 產物 | 內容 |
|---|---|---|
| `tools/dbg_ll1.py` | `dbg_ll1_out.txt`（5,521 行） | 兩載入器結構扫描：ELF sections/strings/內嵌 blob md5+machine、6444 搜索 |
| `tools/dbg_ll2.py` | `dbg_ll2_out.txt` | x64 字串 xref（rip-relative） |
| `tools/dbg_ll3.py` | `dbg_ll3_out.txt` | x64 PLT map + call sites + dumps |
| `tools/dbg_ll4.py` | `dbg_ll4_out.txt`（1,049 行） | arm64 stub map（经 stub disasm）+ DT_INIT 鏈 + x64 殘留 dumps |
| `tools/dbg_ll5.py` | `dbg_ll5_out.txt`（834 行） | plugin：PT_LOAD 表、init[6]/pthread_create、0x2ea0b8 caller 鏈、listener 區、service hot path、dlopen 區、0x192C 区段映射、getenv/fopen 呼叫點 |
| `tools/dbg_ll6.py` | `dbg_ll6_out.txt`（812 行） | plugin PLT call-site census（socket/bind/listen/accept/getenv/fopen/open/dlopen/dlsym/dlclose…）、[0x654378] 扫描、listener 续、path-string tracers、ELF-validator callers |
| `tools/dbg_ll7.py` | `dbg_ll7_out.txt`（456 行） | 穷举 [0x654378] 扫描、sockaddr_in 構築區（0x2ea660..）、path 選択 cluster、getenv 名、dlsym 符號、fopen/open 檔名、service entry 0x65c000 |
| `tools/dbg_ll8.py` | `dbg_ll8_out.txt`（663 行） | teardown 0x469714 + driver 0x29cddc context、0x2ea0b8 wrapper、0x2e4a40 caller fn、path 選択、加密字串復原、qword refs、bl counters |
| `tools/dbg_ll9.py` | `dbg_ll9_out.txt`（283 行） | computed-store 扫描（add #0x378/#0x370）、.rela.dyn relocs、driver 续、accept wrapper、maps-reader fn、qword refs |
| （inline） | — | stp #0x370 扫描、setter 0x4696xx dump、accessor 0x37dce0、libhelper 6444 immediates（movz/movk/BE）、plugin "127.0.0.1"、property_get context |

**关键交叉引用**：K2 @x64 0x79900 / arm64 0x99130（64 B）；AKHookFunction @x64 0x7997e / arm64 0x991ac；libplugin64.bin @x64 0x798e0 / arm64 0x99110；libplugin64.so @x64 0x79942 區 / arm64 0x99171；libAKx64.so @x64 0x79962 / arm64 0x99190；com.gamania.lineagem @x64 0x79xxx / arm64 0x9926d；/liblineage_sharedcpp.so @arm64 0x99282。