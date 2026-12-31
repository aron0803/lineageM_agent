# inject_analysis.md — 注入層分析（三支注入器／五顆 RC4-K1 ELF／注入時序 × 6444）

- **日期**：2026-12-16（唯讀分析；本檔＋dbg_inj5.py/_out 為本輪寫入）
- **目標**：(1) inject64/12/12a 的 arch、身分、版本標記、匯出表、注入流程、gate；(2) 五顆 RC4-K1 ELF 的 name→size→soname/指紋字串→插件鏈角色表；(3) 注入時序 vs 插件 init 交叉比對——timing race 能否解釋 6444-down 症狀
- **環境**：Android 9 x86_64（LDPlayer9，SDK 28）、APK v261209（dev_base.apk = 天堂M助手+1209_cracked.apk 同資產）
- **方法**：dbg_inj1–4（既有）＋ **dbg_inj5（本輪新增）**：m6528 全字串解碼、APK zip 資產清點＋md5 對驗、BOM-aware logcat 時序差表、_binary_libAK blob 抽出、capstone 5.0.7 呼叫點追蹤
- **先讀**：plugin_analysis.md（RC4/6444 協定）、native_analysis.md（libhelper/auth）、天堂M助手+1209-報告.md §4.3/§5.4（6444-down 事件）、plugin_init_analysis.md §5/§6（server-start 路徑與失效排名）、ollvm_unflatten.md（listener 全解）

---

## 0. TL;DR

1. **三支注入器是三個不同血統**：inject64 = Chainfire/evilsocket **LIBINJECT**（2015，GCC 4.9+gold）；inject12 = **RevenyInjector**（clang/LLD 14.0.1，x86-64，Android 12 世代）；inject12a = **AndKittyInjector/KittyInjector**（NDK r25c，ARM64，emuInject/memfd＋JNI_OnLoad SecretKey handoff）。只有 inject64 是 LIBINJECT（native_analysis §1.4 把三支都歸 LIBINJECT，需修正）。
2. 全部是 **ET_DYN 可執行檔（無 SONAME、無函式匯出）**；Java 側 gate：`C1741.m7100()=SDK≥31` × `SUPPORTED_ABIS[0]=="arm64-v8a"` 選路 → 本機（SDK 28）走 **`inject64 <pid(zygote64)> libload_x64.so`**。
3. **五顆 RC4-K1 ELF 實際在 assets 根目錄**（assets/inject64.bin…libload_arm64.bin）；**assets/ingame/ 是 16 張 HUD PNG**（插件內繪按鈕貼圖，m4516 原樣拷貝）——plugin_analysis §1.3 的 "assets/ingame/*.bin" 說法不精確。
4. libload_x64/arm64 = 載入器：SONAME 各別 libload_x64.so/libload_arm64.so，**內嵌 libAK blob 實測 176,848 B（x86-64）／173,160 B（ARM64）**（_binary_libAK_so_size 為絕對符號，值在 st_value；已抽出驗 ELF ✓）——修正 plugin_analysis 的 465,758 B 與 plugin_init_analysis 的 173,288 B。
5. **注入鏈**：C0882.run() → auth → m4546（四道 gate：ps 找 pid → core cmd-202 查 maps → md5 完整性 → force-stop+restage）→ m4593（setenforce/chmod → RC4(K1) 解 5 資產 → raw-copy libplugin64.bin → 選路注入 → rm 清注入器 → m4546 重查＝遞迴重試）。
6. **時序實測**（v2/p18/p26/t4 四份 logcat）：遊戲程序啟動 → libplugin64.so 建立 **＋4.3–4.6s** → dlopen → unlink（dlopen 後 0.06s 內）→ 依賴 liblineage_sharedcpp；**alive 與 down 時期完全一致**。
7. AndHook `mmap failed errno=22` ＋ houdini `Fatal 0x0180021e`（＝×2 配對）在 **v2/p18/p26/t4 每份 capture 都出現**（非主執行緒、start 後數秒；次數隨 capture 時長而異 16→601）→ 常態背景雜訊，非 6444-down 鑑別因子。
8. **Timing race 結論：不能單獨解釋 6444-down**。down 狀態跨 force-stop、跨重新注入（p18/p26 顯示注入鏈完整跑完而 6444 仍無 listener）、跨 patch-26 revert、跨 ldconsole reboot 持續 → 失敗點在插件自身 init/spawn（init[4]/[5] gate 或 init[6] service thread），不在注入時序；/data/local/tmp 類 race 被證據排除（rm 不刪 libplugin64.bin；libAK 已在 maps ×6；unlink 在 dlopen 後）。
9. 殘存「race 相鄰」候選＝plugin_init_analysis 的 **④ teardown 把 listener 全域 [0x654378] 置 null 後未重建（accept loop 無 null check）** 與 **⑤ config/handshake gate（port 6444 來自 libload 填入的 config struct）**——兩者都是 init 期一次開門，輸了就永久沒有，與報告 ④/⑤ 結論一致。
10. **m4620 不是 re-inject**：它是 cmd -1 全設定推送（C0755.m3895），在 cmd-0 activated==false 時呼叫；重注入靠 m4546（run() 起點）＋ m4593→m4546 遞迴＋60s 計時器 force-stop 重啟循環——修正 plugin_analysis §3.3 cmd-0 列的措辭。

---

## 1. 三支注入器（inject64 / inject12 / inject12a）

### 1.1 總表

| | inject64 | inject12 | inject12a |
|---|---|---|---|
| APK 路徑 | `assets/inject64.bin` | `assets/inject12.bin` | `assets/inject12a.bin` |
| 密檔大小／md5 | 14,136 B／`729f8de3…` | 215,640 B／`22bfec9c…` | 494,800 B／`2dc8870a…` |
| RC4(K1) 後 md5 | `331432c9…` | `8790ca1a…` | `8bfeb3e2…` |
| ELF | 64-bit **x86-64** ET_DYN(PIE)，entry 0xd60 | 64-bit **x86-64** ET_DYN，entry 0x131f0 | 64-bit **ARM64**(183) ET_DYN，entry 0x23290 |
| 工具鏈（.comment/note） | GCC 4.9 20140827(prerelease)＋gold 1.11＋.note.android.ident | clang 14.0.1（r437112b/8671348b）＋LLD 14.0.1；build-id `18e4143a…` | **.comment 被剝**；.note.android.ident＝`r25c`＋build `9519653`（NDK r25c）；build-id `e3e67987…` |
| NEEDED | libdl/liblog/libstdc++/libm/libc | liblog/**libandroid**/libc/libm/libdl | liblog/libc/libm/libdl |
| 身分字串 | `LIBINJECT`、`inject - Copyright (C) 2015 - Chainfire, evilsocket` | `RevenyInjector: [+]…`（~40 條）、`Usage: Injector [options]`、`-i, --pid`、`-l, --library` | `Usage: ./path/to/AndKittyInjector [-h] [-pkg] [-pid] [-lib]`、`KittyInjector/KittyMemoryMgr/KittyMemSys/KittyMemIO`、`emuInject`、`callEntryPoint` |
| 匯出表 | 3 個**資料**符號（_edata/__bss_start/_end），0 函式 | 0 | 0 |
| 匯入數 | 33 | 76 | 126 |
| CLI 形態 | 位置參數 `<pid> <lib>` | getopt_long（`-i/-l`，另有 remap 選項） | getopt 風格（`-h -pkg -pid -lib`＋`-delay`、`-watch`） |
| Java 選路 | **SDK<31**（本機實際路徑）：`inject64 <pid> libload_x64.so` | SDK≥31 且非 arm64-v8a：`inject12 -i <pid> -l libload_x64.so` | SDK≥31 且 arm64-v8a：`inject12a -pkg zygote64 -lib libload_arm64.so` |

三者皆**無 SONAME、無函式匯出**（純可執行檔）；inject64 的 .text 僅 3,795 B（精簡）。全部由 m4593 在每次注入後 `rm` 清掉（L38280），logcat 無任何注入器 stdout（m4363 吞掉）→ 「本機走 inject64」由 Java gate（SDK 28<31）推定，非 log 直證。

### 1.2 inject64＝LIBINJECT（Chainfire/evilsocket，2015）

**指紋字串**（dbg_inj2 §inject64 全錄 126 條）：全套 17 個 `PTRACE_*` 名稱字串（PEEKTEXT/POKETEXT/CONT/KILL/SINGLESTEP/GETREGS/SETREGS/ATTACH/DETACH/SYSCALL/SETOPTIONS/GETEVENTMSG/GETSIGINFO/GETREGSET…）＋`ptrace [%s] error [%s] on request [%s]`＋`ptrace remote_stop/retry`＋trampoline 帳務字串 `remote_stop /remote_stop backup return params waitpid restore continue`＋`/proc/%d/maps`、`/proc/%d/cmdline`＋linker/libc/libdl 雙路徑對（`/bionic/lib64/libc.so` vs `/system/lib64/libc.so`、libdl 同、`/bionic/bin/linker64` vs `/system/bin/linker64`、`.interp` 實字 `/system/bin/linker64`）＋`dlopen failed: %s`、`Failed to attach to process %d`、`attach`/`detach`、`calloc:%p free:%p dlopen:%p dlerror:%p`、`ESRCH`。

**匯入表**（33）＝流程骨架：`ptrace/waitpid/kill/usleep/clock_gettime`（attach/等待/退避）＋`opendir/readdir/strcmp/strtoul/atoi/fgets/fopen/fclose`（maps/cmdline 掃描）＋`dlopen/dlerror/dlsym/dlclose`＋`__android_log_print`＋malloc/calloc/free。

**capstone 呼叫點實測**（dbg_inj5 Part E）：
- `ptrace` **單一跳點 @0xf75**，位於 wrapper 函式 @0xf15（pid→ebx；request 經 `[rip+0x30cb]` 間接表；malloc 槽 `[rax]=0` 初始化errno/status）——與 LIBINJECT 的 ptrace 封裝一致；
- `dlopen(path, RTLD_LAZY=1)` @0x1b5b（`mov rdi,rbx; mov esi,1`）；緊接 `dlsym` ×2 @0x1b6d/0x1b8e（從剛載入的庫取符號）；
- `waitpid` ×2 @0x12ab/0x175e（trampoline 執行＋restore 兩階段）。

→ **注入流程**：ptrace ATTACH 目標 pid → 掃 `/proc/<pid>/maps` 找 linker64/libc/libdl 基址 → 備份暫存器（backup/return/params 字串）→ poke trampoline 讓目標內執行 `dlopen(libload_*.so)` → waitpid → restore → detach/continue（`remote_stop/retry`＝stop-resume 重試）。**無版本 gate 字串**——arch/路徑 gate 全在 Java 側（§3）。

### 1.3 inject12＝RevenyInjector（x86-64，Android 12 世代）

**指紋字串**：`RevenyInjector: [+]/[-]` 前綴 ~40 條（`PID: %d`、`Attach to Process %d failed`、`Library: %s`、`Successfully allocated memory to address %p`、`Found remote address %p in pid %d`、`Finished Injection with result %d`、`Finished Emulator Injection with result %d`、`Failed to Open Path %s`、`Failed to write path %s to address %p`、`xptrace error %s in pid %d from request %ld`…）＋`Usage: Injector [options]`＋`-i, --pid <pid> Set the process id`＋`-l, --library <library> Set the library path`＋remap 路徑（`Remap option selected: Attempting to remap %s`、`Remote Remap: Removing protection/Allocated Space for Library at address %p/Found %d Segments to remap`、`Error while remotely mapping library data`）。

**Gate／分支**（字串證據）：
- `ro.build.version.sdk` 讀取（__system_property_get）；
- **native-bridge 門**：`NativeBridge: loadLibrary/loadLibraryExt/getTrampoline: %p`、`Found libhoudini version: %d`、`libhoudini.so does not exist, using %s instead (Error: %s)`、`No native bridge library found, is arm translation available on this emulator?`、`NativeBridgeItf`、`Got native bridge handle: %p`；
- **模擬器注入切換**：`Detected arm or aarch64 library on Emulator, starting emulator injection...`；
- **ISA 暫存器門**：`no x86_64 float registers`、`unsupported x86_64 register`；
- **remote-call 暫存器門**：`Remote Call Failed because it could not set the original regs`／`…get the regs`／`Could not get regs: %s`；
- 匯入含 `getopt_long/optarg`（選項解析）、`mmap/mprotect/mremap`（remap 功能本體）、`ptrace`、`dlopen`。

**角色**：SDK≥31 且 `SUPPORTED_ABIS[0] != "arm64-v8a"` 時的 `inject12 -i <pid> -l /data/local/tmp/libload_x64.so` 路徑（本機 SDK 28 不走此支）。

### 1.4 inject12a＝AndKittyInjector（ARM64，KittyMemory 家族）

**指紋字串**：`Usage: ./path/to/AndKittyInjector [-h] [-pkg] [-pid] [-lib] [ options ]`＋`Target app package.`／`Target app pid.`（help 文字）＋`KittyInjector:`／`KittyMemoryMgr:`／`KittyMemSys:`／`KittyMemIO:` 錯誤前綴群＋`emuInject:`（`memfd_rand(%d) = %s`、`memfd_create failed, errno = %s`、`Failed to map lib path`、`Using NativeBridge namespace (%d/%p)`、`falling back to legacy dlopen`）＋`callEntryPoint:`（**`JavaVM(%p) | SecretKey(%d) | JNI_OnLoad(%p)`**、`Calling JNI_OnLoad(%p, %d) returned %x`、`getTrampoline is NULL, Won't be able to call JNI_OnLoad!`、`"JNI_OnLoad" not found`）＋`injectLibrary:`（`Searching for NativeBridge implementation...`、`Found NativeBridge "%s" version %d`）＋`inject_lib:`＋`Crc64GenerateTable`＋`libndk_translation.so`（Google 系 ARM translation，與 libhoudini 並列）＋`app_process64`、`/system/bin/linker64`、`/vendor/lib64/egl/`、`/odm/lib64/`、`/system|vendor|odm/lib64/vndk-sp/` 搜尋路徑。

**Gate（三支中最密）**：
- **位元數門**：`Injector is %sbit but target app is %sbit.`
- **ABI 門**：`Injector is %s but target app is %s.`＋`Please use %s version of the injector.`
- **translation-ISA 門**：`x86_64 should emualte arm64 not %s.`／`x86 should emualte arm not %s.`
- **NativeBridge 版本區間門**：`Invalid NativeBridge version. [Min=%d | Max=%d]`
- **NB 初始化時序門**：`NativeBridge is not initialized yet, Maybe add -delay.`（對應 `-delay` 選項）
- **remote syscall 門**：`Failed to initialize remote syscall.`、`remote dlopen not found.`、`Failed to initialize kittyMgr.`、`KittyMemoryMgr: Invalid arg (pid).`
- **watch 門**：`-watch is used but the target process is already alive.`（匯入 inotify_init1/add_watch/rm_watch 佐證）
- 環境讀取：`ro.arch`、`ro.build.version.sdk`；`__system_property_set` 也在匯入表。

**JNI handoff**：`callEntryPoint` 經 NativeBridgeGetTrampoline 呼叫**被注入庫的 JNI_OnLoad(JavaVM, secretKey)** → 這就是 libload 在遊戲程序內的 bootstrap 入口（SecretKey 為 libload/JNI 層的密鑰交換參數）。

**角色**：SDK≥31 且 arm64-v8a 時的 `inject12a -pkg zygote64 -lib /data/local/tmp/libload_arm64.so` 路徑（`-pkg zygote64`＝以程序名 zygote64 為目標，對應 m4398/m7107 的 `ps -A | grep 'zygote64$'`）。

### 1.5 版本標記彙整

| 注入器 | 標記 | 年代解讀 |
|---|---|---|
| inject64 | GCC 4.9 **20140827**(prerelease)、gold **1.11**、copyright **2015** | LIBINJECT 2014–2015 工具鏈；最老的一支（legacy 路徑保留） |
| inject12 | clang/LLD **14.0.1**（android.googlesource r437112b, 8671348b）、libandroid NEEDED | ~2022（Android 12/13 世代 NDK）——「inject**12**」命名由來 |
| inject12a | NDK **r25c**（.note.android.ident `r25c`+`9519653`）、libndk_translation/libhoudini 雙支援 | ~2022–23（NDK r25c）——同為「Android 12+」世代的 ARM64 版 |

---

## 2. 五顆 RC4-K1 ELF：name → size → soname/指紋 → 角色

### 2.1 資產位置更正（APK zip 實測，dbg_inj5 Part B）

- **6 顆 .bin 全部在 assets 根目錄**：`assets/{inject64,inject12,inject12a,libload_x64,libload_arm64,libplugin64}.bin`（dev_base.apk 與 cracked.apk 相同；md5 與 `native/assets_*.bin` 6/6 MATCH）。
- **`assets/ingame/` ＝ 16 張 PNG**（bg_hp_bar、texture_hp_bar、btn_hold、btn_hold_cross、btn_hud_target_{1,2,3,guild,lock}_{normal,pressed}、btn_teleport_home_{normal,pressed}）——m4516 以 `assets.list("ingame")` 逐檔**原樣拷貝**到 /data/local/tmp/，供插件在遊戲內繪製 HUD/overlay 按鈕（與 plugin_strings_full 的 Btn_Target_HP_Bar 等控件名呼應）。
- plugin_analysis.md §1.3/§1.5 寫 "assets/ingame/*.bin" → **不精確**（.bin 在根目錄；ingame/ 只有 PNG）。m4593 的 assets.open 字串實測＝`inject12.bin`/`inject12a.bin`/`inject64.bin`/`libload_x64.bin`/`libload_arm64.bin`/`libplugin64.bin`（無 ingame/ 前綴，dbg_inj5 Part A）。

### 2.2 Identification 表

| 檔 | 大小 B | md5(raw→dec) | arch/type | SONAME | 匯出 | 指紋字串（節錄） | 插件鏈角色 |
|---|---|---|---|---|---|---|---|
| inject64 | 14,136 | 729f8de3→331432c9 | x86-64 ET_DYN | —（可執行檔） | 0 函式（3 資料符號） | LIBINJECT、Copyright 2015 Chainfire/evilsocket、PTRACE_*×17、/proc/%d/maps | SDK<31 注入器（本機實際路徑） |
| inject12 | 215,640 | 22bfec9c→8790ca1a | x86-64 ET_DYN | — | 0 | RevenyInjector、-i/-l、libhoudini version、NativeBridge trampoline | SDK≥31 非arm64 注入器 |
| inject12a | 494,800 | 2dc8870a→8bfeb3e2 | ARM64 ET_DYN | — | 0 | AndKittyInjector、Kitty*、emuInject/memfd、callEntryPoint+SecretKey、ro.arch | SDK≥31 arm64 注入器 |
| **libload_x64** | 793,272 | 3f44381e→971216bb | x86-64 ET_DYN | **libload_x64.so** | **677**（C++ runtime＋40+ AK* API＋`_binary_libAK_so_start/end/size`） | AndHook、K2 密鑰 @0x79900、`/data/local/tmp/{libplugin64.bin,libplugin64.so,libAKx64.so}`、com.gamania.lineagem、/liblineage_sharedcpp.so、NativeBridgeLoadLibrary、libnb/libhoudini、Jul 19 2018 | **遊戲程序內載入器**：RC4(K2) 解 libplugin64.bin → 寫 libplugin64.so＋libAKx64.so → NB 載入插件 → 插件開 6444 |
| **libload_arm64** | 969,496 | abc5281e→ad783436 | ARM64 ET_DYN | **libload_arm64.so** | **734**（同構＋`_binary_libAK_so_*`） | 同 libload_x64（含 /data/local/tmp/libAKx64.so 字串） | 同載入器之 ARM64 原生路徑版（inject12a 用） |
| （第 6 顆，K2 而非 K1）libplugin64 | 7,472,064 | 46bea899→74665eea | ARM64 ET_DYN（stripped） | — | 0 | BoringSSL 4.1.0（../openssl-4.1.0/crypto/*）、curl、jsoncpp、`_binary_libAK_arm_so_*`、AndHook、clang 19.0.1/23.1.5(+pgo,+bolt,+lto,+mlgo) | **插件本體**：6444 JSON server＋libAK hook＋內繪 overlay |

### 2.3 K1 層與 libAK blob 實測（dbg_inj1/3/5）

- **RC4 精確複現**（C2061 replica）：PRGA `j=(j+S[i])&255` **不加資料位元組** → keystream 與資料無關（純 XOR 串流）→ 五檔相同 ELF 前導（`7f 45 4c 46 02 01 01 00`）→ 相同密文前導 `60 cb f5 cd 45 db 00 be 83 f9 26 5c 45 b7 1f 6e`。六檔 rc4 還原後與 `decrypted/*` **全檔 byte-exact**（dbg_inj3 尾部 cross-check 6/6 True）。
- **libload 內嵌 libAK blob**（dbg_inj5 Part D，phdr 映射＋抽出）：
  - `_binary_libAK_so_size` 為**絕對符號**：st_value＝大小（x64：0x2b2d0＝**176,848 B**＝end(0xc2330)−start(0x97060)；arm64：0x2a468＝**173,160 B**＝end(0xfc4a0)−start(0xd2038)）。該 vaddr 記憶體位的 u32（0x481775c0）與大小無關。
  - 抽出驗身：`captured/_libAK_blob_libload_x64.x64.so`（md5 `df1743d7…`）＝ELF64 ET_DYN **machine=62 x86-64**，head strings `libAK.so`/`AKGetInvokeInterface`/`AKInitializeOnce`/`AKHookFunctionEx`…；`captured/_libAK_blob_libload_arm64.arm.so`（md5 `b20a3254…`）＝ELF64 ET_DYN **machine=183 ARM64**，同族 AK* 字串。
  - **修正**：plugin_analysis §2.1 的「x64 版 465,758 B」與 plugin_init_analysis 的「libAK_arm.so 173,288 B」→ 以 vaddr 運算為準：**176,848／173,160 B**。
- libload 工具鏈：Obfuscator-LLVM clang 5.0.2/6.0.0(trunk)＋clang 3.6＋GCC 4.9 20140827/20150123＋gold 1.11；libAK build date **Jul 19 2018**；libplugin64 工具鏈較新（clang 19.0.1 BOLT/23.1.5＋LLD 19.0.1）——插件本體是三者中最新-build 的產物。

---

## 3. 注入流程與 gates（Java 側，C0882）

### 3.1 進入點與呼叫結構

```
C0882.run()  (bot script thread, L287-320)
  m4395() gate → setResolution(1280,720)
  m4650()  auth sync（失敗 → stopHeartbeat + m4394 exit；IOException → '通信管道異常，啟動失敗' toast + 1.5s）
  C1244.m5813() 設定載入 → m4616() → m4391(1)/m4393(1)（core 通道 handshake）
  m4546()   ← 注入決策（§3.2）
  bot loops（f5459→m4504 / f5860→m4508 / else m4684）→ 迴圈內 6444 輪詢（§3.4）
  C0755.m3933()（cmd -1 停止）→ m4394()
```

m4546 的呼叫點僅兩處：run()（L302）與 m4593 尾部（L38281）→ **m4593→m4546 遞迴＝重試迴圈**。

### 3.2 m4546＝四道 gate 的再注入決策（L32919-32969）

1. **pid 發現**：`m4398('zygote64')`＝C1743.m7107＝`ps -A | grep 'zygote64$'`（SDK≥26 形態；9/8 欄解析取 pid 欄；找不到回 0）。
2. **已注入檢查**：pid>0 時，`SUPPORTED_ABIS[0]=="arm64-v8a" ? m4383(pid,'libload_arm64.so') : m4383(pid,'libload_x64.so')`；`m4383`＝core 通道請求 `C1425{cmd:202, processID:pid, moduleName:lib}` → 回應 `C2759{result:bool}`＝「該 lib 是否已 mapped 在該 pid」（由 root core 程序回答）。**未 mapped → m4593()（完整路徑）**。
3. **遊戲程序存在檢查**：`m4398('com.gamania.lineagem')`；≤0 → **m4516()（只 staging，不注入）**。
4. **完整性 gate**：遊戲在跑但 `!m4383(pid,'libload_x64.so') && !m4383(pid,'libload_arm64.so')`（兩者都沒 mapped）→ `m4505()`（`am force-stop com.gamania.lineagem`）＋m4516()；否則 **md5 gate**：`C1744.m7110(/data/local/tmp/libplugin64.bin)` vs `m7112(assets/libplugin64.bin)`，**不同 → force-stop＋restage**。

### 3.3 m4593＝完整注入路徑（L38208-38282，字串全解碼見 dbg_inj5 Part A）

```
toast '初始化' → m4505() force-stop 遊戲 → sleep 1500
→ setenforce 0 → chmod -R 777 /data/local/tmp
→ K1 字面值（m6528 pair @L38216）
→ assets.open×5 → C2072.m7459(rc4 K1) → /data/local/tmp/{inject12, inject12a, inject64, libload_x64.so, libload_arm64.so}
→ assets.open('libplugin64.bin') → m4404 原樣拷貝 → /data/local/tmp/libplugin64.bin（K2 密文，留給 libload）
→ chmod -R 777 /data/local/tmp
→ GATE1: C1741.m7100() = Build.VERSION.SDK_INT >= 31 ?
    YES: GATE2: "arm64-v8a".equals(Build.SUPPORTED_ABIS[0]) ?
           YES → m4398('zygote64')>0 → "/data/local/tmp/inject12a -pkg zygote64 -lib /data/local/tmp/libload_arm64.so"
           NO  → m4398('zygote64')>0 → "/data/local/tmp/inject12 -i <pid> -l /data/local/tmp/libload_x64.so"
    NO:  m4398('zygote64')>0 → "/data/local/tmp/inject64 <pid> /data/local/tmp/libload_x64.so"   ← 本機（SDK 28）路徑
→ rm /data/local/tmp/inject12 /data/local/tmp/inject12a /data/local/tmp/inject64
       /data/local/tmp/libload_x64.so /data/local/tmp/libload_arm64.so     ← 只刪注入器+libload；libplugin64.bin 保留
→ m4546()   （重查＝遞迴重試）
```

所有 shell 經 `AbstractC0836.m4363(cmd).mo4369()` **同步跑完**（注入器退出＝remote dlopen 完成後才 rm → rm 與 libload 讀檔無race）。root/su 環境證據：logcat `TX su-ptrace avc: denied { sys_ptrace }`（permissive=1 仍通過）。

### 3.4 m4516＝只 staging（L4225-4275）＋bot 迴圈的 6444 輪詢

m4516：toast msg_plugin_loading → setenforce 0 → chmod → `assets.list("ingame")` 16 張 PNG 原樣拷貝 → libplugin64.bin 原樣拷貝 → chmod → sleep 1500 → toast msg_end。**無 RC4、無注入**（game 還沒跑時先把檔鋪好）。

bot 迴圈側（L3415-3450）：`m4402()=='com.gamania.lineagem'` 狀態下 → `C0755.m3908()`（cmd-0 activated；**false → m4620()**）→ `C0755.m3932()`（cmd-3 isReady＋recvTimer/scheduleUpdateTimer；>60s 未更新 → toast『遊戲網路異常，正在重啟遊戲』/『遊戲畫面卡死，正在重啟遊戲』＋`m4505()` force-stop＋5s）→ `m4667()`（cmd-201 快照→in-game 判定）→ hunting 分支。**m4620＝cmd -1 全設定推送（C0755.m3895，L41628-41791），不是 re-inject**——修正 plugin_analysis §3.3。

### 3.5 Gate 總表

| gate | 實作 | 失敗行為 |
|---|---|---|
| root/su | m4363（su shell；setenforce/chmod/am/ps 皆需） | avc denied 但 permissive=1 → 通過 |
| SELinux | `setenforce 0`（m4593/m4516 開頭） | — |
| /data/local/tmp 可寫 | `chmod -R 777 /data/local/tmp` ×3 處 | — |
| **SDK≥31** | C1741.m7100()（`SDK_INT>=31`） | false → inject64 路徑 |
| **ABI** | `"arm64-v8a".equals(Build.SUPPORTED_ABIS[0])` | 選 inject12 vs inject12a |
| 目標程序存在 | m4398＝`ps -A \| grep '<name>$'`（zygote64／com.gamania.lineagem） | 0 → staging-only 或 skip |
| 已注入與否 | m4383＝core cmd-202（processID+moduleName→result bool） | 已 mapped → 跳過注入 |
| 資產完整性 | m4546 md5（tmp vs assets 之 libplugin64.bin） | 不同 → force-stop＋restage |
| 注入器內部 | §1.3/§1.4 各門（sdk/arch/bit/NB version/NB init/remote syscall） | 各 injector 自回報錯 |

---

## 4. 注入時序 × 插件 init × 6444-down（cross-ref）

### 4.1 時序差表（dbg_inj5 Part C；BOM-aware，UTF-16 logcat）

| log／pid | 時期 | T0＝PreInitializeNativeBridge zygote64 | libplugin64.so create | dlopen | unlink | 依賴 liblineage_sharedcpp | AndHook mmap EINVAL ＋ houdini Fatal（對＝×2） |
|---|---|---|---|---|---|---|---|
| v2_log 20974 | 17:11（**6444 活**） | 17:11:44.530 | **+4.342s** | +4.357s | +4.419s | +4.425s | **+7.77s**（thread 21096） |
| p26_log 18956 | 19:10（**6444 down**） | 19:10:40.492 | **+4.523s** | +4.561s | （capture 無） | +4.593s | **+7.96s**（thread 19077） |
| p18_log 23819 | 21:50（**6444 down**） | 21:50:32.393（同 log 前一 pid 22029 之後 +326.6s） | **+4.457s**（own start） | +4.485s | +4.514s | +4.517s | **+3.60s**（thread 23957） |
| t4_log 11251 | 16:56（6444 活） | 16:57:27.184 | （capture 無 avc/libnb 行） | — | — | — | 全 capture **×601**／houdini ×1200（如 pid 11251 thread 11389 於 +65.2s 爆發） |
| v3_log 4051 | 17:32 | 17:32:25.750 | （無 avc 行） | — | — | +4.687s（dep） | **×0**（filter 差異） |

**讀法**：(a) inject→dlopen 差 **4.3–4.6s**，alive/down 完全一致；(b) unlink 固定在 dlopen 後 ~0.03–0.07s（libload 寫檔→NB 載入→unlink 的固定三步）；(c) AndHook-mmap-EINVAL＋houdini-Fatal **成對出現**（houdini 數＝AndHook×2；非主執行緒、start 後數秒內爆發）→ 背景雜訊，非 down 鑑別因子；**次數隨 capture 時長/filter 變化**（v2/p18/p26＝16/32、t4＝601/1200、v3＝0），定性事實（EINVAL=22＋Fatal 0x0180021e 配對）在 alive 與 down 時期皆成立；(d) i1_log2 的兩個 game pid（4600/7136）**零 plugin 事件**＝capture filter 遺漏（20:39 probe `grep libplugin /proc/4600/map` 證明 maps 裡有）→ 時序表以 v2/p18/p26 為準。

### 4.2 插件側 init 鏈（dlopen 之後發生什麼）

```
injector（remote call）→ 遊戲程序內 libload JNI_OnLoad（inject12a 的 callEntryPoint 經 trampoline 送 JavaVM+SecretKey）
  → libload：RC4(K2) 解 /data/local/tmp/libplugin64.bin → 寫 libplugin64.so＋libAKx64.so（內嵌 blob 展開）
  → NativeBridgeLoadLibrary("/data/local/tmp/libplugin64.so")   [v2_log 17:11:48.887；houdini "deprecated interface in v3"]
  → 插件 init_array（dlopen 同步執行）：
      [0-3] splitmix64 per-byte XOR 字串表解密（299 sub-tables）
      [4]/[5] SoC/property gates（ollvm_unflatten：「init/spawner gate 沒過」候選）
      [6] pthread_create service thread（0x285604 → 0x65c000，64KB stack）
  → service thread（seg[2] listener 區）：socket(AF_INET) + SO_REUSEADDR
      + bind{ inet_aton("127.0.0.1"@0x62731a), htons(port@config[0x23]) }（6444 非字串非立即數，config 由 libload/handshake 填入）
      + listen → listener ptr 存全域 [0x654378] → accept loop（seg[9] thunk-VM；0x2eabf8 wrapper；**讀全域無 null check**）
```

### 4.3 helper（bot）側時序與重試層

- 6444 的第一通 dial 在 **m4546 返回之後**的 bot 迴圈裡（m3908 cmd-0 → m3932 cmd-3 → 各 cmd）；連線目標 127.0.0.1:6444 為 libhelper 硬常數。
- 重試層三重：(a) m4593→rm→**m4546 遞迴**；(b) 60s 計時器 force-stop 重啟循環（『遊戲畫面卡死，正在重啟遊戲』）；(c) 每次 run() 起點 m4546 的 maps/md5 gate。→ 「bot 早於插件 bind 而 dial 失敗」的窗口被結構吸收，單次 race 不會持續。

### 4.4 Timing race 能否解釋 6444-down？——**不能單獨解釋**

| 假設 | 證據 | 判定 |
|---|---|---|
| 啟動時序 race（bot 早 dial／插件晚 bind） | bind 在 dlopen 後毫秒級（init_array 同步＋service thread 立即 spawn）；bot 首 dial 更晚＋三重試 | **被吸收**，非主因 |
| /data/local/tmp 檔案 race（rm 刪掉 libload 要讀的檔） | m4593 的 rm **只刪注入器+libload，libplugin64.bin 保留**（L38280 全字串）；且 m4363 同步→rm 在注入完成後 | **排除** |
| libplugin64.so unlink race | unlink 在 dlopen 後（inode 經 mmap 存活；maps `(deleted)` 為正常模式，報告 §5.4） | **排除** |
| libAK dlopen 失敗（候選③） | maps libAK ×6（已載入）；AndHook EINVAL 為 alive/down 共有 | **排除**（lead 實測） |
| thread 上限（候選①） | game 104 threads／threads-max 15973、無 pids cgroup mount | **排除**（lead 實測） |
| crash（候選②弱版） | 無 tombstone（最新 07＝bluetooth HAL） | 弱 |
| **④ teardown 置 null [0x654378] 未重建** | accept loop 讀全域無 null check；listener 路徑只跑一次（init 時）→ 輸一次就永久沒有 | **殘留候選** |
| **⑤ config/handshake gate（port≠6444 或 config null）** | port 來自 config struct（libload 填入）；cbz x10 走 alternative bind path | **殘留候選** |

**關鍵論據＝持續性**：6444-down 跨 force-stop＋**全新注入**（p18 21:50／p26 19:10 的注入鏈完整跑完、+4.4s 即 dlopen，6444 仍無 listener）、跨 patch-26 revert（heartbeat exit→nop 前後皆無）、跨 `ldconsole reboot`（報告 §4.3/§4.5）→ 失敗點在**插件自身 init/spawn 的一次開門**（init[4]/[5] gate 或 init[6] thread），不在注入時序。「race」只在「init 期一次開門、輸了永久」這個意義上成立（④/⑤），與報告 §5.4/§6 的結論一致；純 wall-clock race 說不破持續性。

---

## 5. 對既有文件的修正彙整

1. **資產位置**：plugin_analysis §1.3/§1.5 "assets/ingame/*.bin" → 實為 **assets 根目錄** 6 顆 .bin；assets/ingame/＝16 張 HUD PNG（m4516 原樣拷貝供插件 overlay）。
2. **libAK blob 大小**：plugin_analysis §2.1 "465,758 B" → **176,848 B**（x64）；plugin_init_analysis "173,288" → **173,160 B**（arm64）。_binary_libAK_so_size 為絕對符號（值＝st_value＝end−start）；blob 已抽出驗 ELF（§2.3）。
3. **注入器身分**：native_analysis §1.4 三支皆稱 LIBINJECT → 只有 **inject64** 是 LIBINJECT；inject12＝RevenyInjector、inject12a＝AndKittyInjector（§1.1–1.4）。
4. **m4620 語意**：plugin_analysis §3.3 cmd-0 列 "false → m4620 重新啟動注入" → m4620＝**cmd -1 全設定推送**（m3895）；重注入＝m4546（run 起點）＋m4593→m4546 遞迴＋60s 重啟循環。
5. **RC4 變體**：C2061 的 PRGA 不加資料位元組 → **資料無關 keystream**（純 XOR 串流）；dbg_inj1 docstring 已記，六檔 byte-exact 復驗。
6. **本機實際注入路徑**：SDK 28 < 31 → `inject64 <pid(zygote64)> libload_x64.so`（x86-64 libload 在遊戲程序內原生執行，再經 NativeBridge 載入 ARM64 插件）；inject12/12a 為 Android 12+ 裝置預備路徑（本機 log 無注入器 stdout，推定自 Java gate）。

---

## 6. 腳本與證據索引

| 證據 | 位置 |
|---|---|
| 五資產 RC4+identification | `dbg_inj1.py`／`dbg_inj1_out.txt`（含 RC4 replica 註解） |
| 三注入器 deep-dive（sections/phdr/dynamic/dynsym/strings/cross-diff） | `dbg_inj2.py`／`dbg_inj2_out.txt`（3,243 行） |
| Identification 表＋byte-equality cross-check | `dbg_inj3.py`／`dbg_inj3_out.txt` |
| m6528 流程字串＋per-pid timeline events | `dbg_inj4.py`／`dbg_inj4_out.txt` |
| **本輪新增**：全字串解碼／APK 資產清點+md5／BOM-aware 時序差表／libAK blob 抽出／capstone 呼叫點 | `dbg_inj5.py`／`dbg_inj5_out.txt` |
| 抽出之 libAK blob | `captured/_libAK_blob_libload_x64.x64.so`（md5 df1743d7…）、`captured/_libAK_blob_libload_arm64.arm.so`（md5 b20a3254…） |
| Java 源碼錨點 | C0882.java L287-320（run）、L3287-3289（m4505）、L4225-4275（m4516）、L32919-32969（m4546）、L38208-38282（m4593）、L3415-3450（bot 輪詢）、L41628-41791（m4620）；C1741.m7100；C1743.m7107；C1744.m7110/7112；AbstractC0849 m4383/m4390/m4398；C1425/C2759（cmd-202 封套） |
| 執行期 logcat | `v2_log.txt` L840/L1148-1180（17:11 注入鏈＋AndHook）、`p18_log.txt`、`p26_log.txt`、`t4_log.txt`、`i1_log2.txt`（L189 probe 行） |
| 6444-down 事件與失效排名 | 天堂M助手+1209-報告.md §4.2–4.5/§5.4/§5.6；plugin_init_analysis.md §4–§6；ollvm_unflatten.md §6 |