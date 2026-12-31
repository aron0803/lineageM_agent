# native_analysis.md — 天堂M助手+（com.lineagem.botv3）native 層分析

- 日期：2026-12-15（唯讀分析；唯一寫入檔 = 本檔）
- 目標：AuthService 六個 native 方法的實作位置、trial（30 分鐘／每天 3 次／錯誤碼）本地或 server、core-process socket 協定、對補丁的含意
- 環境：Android 9 x86_64（LDPlayer9）、APK v261209、cracked APK = 天堂M助手+1209_cracked.apk
- 方法：python 位元組掃描（re.finditer rb'[ -~]{4,}'）、手動解析 ELF section/program headers 與 dynsym、capstone 5.0.7 反asm、RC4/XOR 金鑰測試、jadx/smali/log 交叉證據

---

## 1. auth native 實作位置

**結論：全部由 libhelper.so（x86_64，9,159,616 B）內唯一的定義符號 `JNI_OnLoad` 在 runtime 註冊；實作body 藏在 4.6MB 的 BOLT 混淆segment 裡，方法名在任何檔案都不是明文。**

### 1.1 Java 側 native 全集合（13 個，全部 loadLibrary("helper")）

六個 `System.loadLibrary(XOR pair)` 全數解出 **"helper"**（已逐對驗證）：

| 類別 | native 方法 |
|---|---|
| `auth.AuthService` | sendAuthSync(String,String,String)→I、getErrorCode()→I、getExpireTime()→I、getOnlineData()→String、isAuth()→Z、stopHeartbeat()→V |
| `MainActivity` | launch(Context)→Z |
| `service.FloatingViewService` | heartbeat(Context)→Z、initialize(Context)→Z |
| `util.SocketUtils` | nativeSendRequest(String)→String |
| `verification.Verify` | getBackup(String,String)、postBackup(String,String,String) |

bot 程序只載入 libhelper.so；libengine.so 屬於 core 程序、libload/libplugin 屬於遊戲程序（見 1.4）。

### 1.2 libhelper.so 結構（x86_64）

- **Section headers 幾乎被剝光**：僅存 `.dynamic`(off 4093968)、`.dynstr`(off 9552, 2589B)、`.shstrtab`；其余靠 12 個 program headers（PHDR 表在檔尾 off 9158656）。
- dynsym（GNU_HASH nchain=253）：252 個未定義 import ＋ **唯一已定義符號 `JNI_OnLoad`（vaddr 0x11f950，size 3477）**。沒有 `Java_com_lineagem_*` 匯出、沒有 RegisterNatives 表字串。
- **JNI_OnLoad 第一組指令 = `jmp 0x43c7c4`**（e9 6f ce 31 00）→ 跳進 4.6MB R+X segment：
  - PT_LOAD flags=0x5（R+X），file off **0x428000**、vaddr 0x438000、filesz **0x47e7a8**（4,712,360 B）。
  - `.comment` 含兩套 toolchain：`clang version 23.1.5` 與 `Android clang 19.0.1 (+pgo,+bolt,+lto,+mlgo)` → BOLT 最佳化的主體程式碼。
- 该 segment 內可見 **libcurl 7.51.0 靜態链接**（`CLIENT libcurl 7.51.0` ×3 @0x6EAD0/0x74698…、`# Fatal libcurl error` @0x5C7CD、http/1.1、https proxy）＋ **OpenSSL**（dtls1_heartbeat @0x6922D、OCSP/CRL/certificate has expired、`peer does not accept heartbeats`）＋ zlib（inflate/deflate）。→ auth 的 HTTP POST、heartbeat、SSL 都在这里面。
- NEEDED：liblog/libc/libm/libdl/libz/libandroid（6 個）。
- import 表證明機制：`AAssetManager_fromJava/open/getBuffer`（讀 assets）、`dlopen/dlsym/dladdr`、`socket/connect/send/recv/bind/listen/accept/getaddrinfo/inet_pton`、`inflate/deflate`、`fork/execl/waitpid/kill/dup2`、`system`、`time/gettimeofday/srand/rand`、`__system_property_get` 等。

### 1.3 名稱字串掃描（全负面 → runtime 組出）

| 掃描 | 結果 |
|---|---|
| `sendAuthSync`/`getErrorCode`/`getOnlineData`/`isAuth`/`stopHeartbeat`/`heartbeat`/`trial`/`2002`/`2005`/`2015`/`2038`/`Java_`/`RegisterNatives`/`AuthService`/`com_lineagem` 於 libhelper 全檔 | 只有 OpenSSL 的 heartbeat、libcurl 的 http/expire/count 等无关字串；**無一個 auth 方法名** |
| 同關鍵詞於 libengine.so | 無（僅 3 個 `Java_com_gamebot_sdk_*` 匯出：GameBotConfig_activate、GameBotConfig_getSdkSecret、ScreenService_getScreenshot） |
| 同關鍵詞於 decrypted/libload_x64（RC4 後 ELF） | 無 auth 名；有 `com.gamania.lineagem`、`/liblineage_sharedcpp.so`、`/proc/%d/cmdline`、NativeBridgeLoadLibrary |
| 單字节 XOR sweep（256 keys）找 `sendAuthSync`：libhelper 大 segment、libplugin64 一層解密後 | 全部無 |
| RC4(64-byte key) 解密大 segment 後找 `sendAuthSync`/`http`/`auth`/`gdlmg`/`Java_` | 全部 -1 |
| libhelper 全檔 domain-like 字串（含 `.` 的 8+ 字元 run） | 仅 1 个噪声 → **auth server URL 也是 runtime 組出/加密** |

→ 與 1209 報告 §5.1 的推論一致：名稱由 runtime 构造（或藏於加密段），`JNI_OnLoad → RegisterNatives` 的 JNINativeMethod 表也是 runtime 生成。**libhelper 是 bot 程序中唯一候選**（AuthService 類別在 bot 程序；libengine 的 3 個匯出屬 com.gamebot.sdk，與 auth 無關）。

### 1.4 對照：遊戲程序側的載入鏈（非 auth 實作者，但解釋 libplugin64）

- **libload_x64.so**（assets_libload_x64.bin → RC4 → ELF，793,272 B；Obfuscator-LLVM clang 6.0.0 + GCC 4.9 20150123 編譯）：
  - `.data` 以 objcopy 符號 `_binary_libAK_so_start/_end/_size`（vaddr 0x97060/0xC2330/0x2B2D0）**內嵌完整 libAK.so**（176,848 B，已抽出＝ELF64 ET_DYN、machine=62 **x86_64**——與 libload_x64 宿主同構；libload_arm64 內嵌的應為 ARM64 版）。
  - **libAK = AndHook 引擎**：rodata 字串 `AndHook`、`java/lang/reflect/Method`、`AKLoadMemoryDex`、`suspendAll`、`--inline-max-code-units=0`、`_ZN3art9ArtMethod8CopyFromEPKS0_m`、`inline hook %p->%p successfully! %zu bytes overwritten, type %s`、`method %p already run in interpreter, skipping...`、build date **`Jul 19 2018`**。
  - 匯出 40+ 個 `AK*` API：AKGetInvokeInterface、AKInitializeOnce、AKLastBuildDate、AKRegisterLibrary、**AKRegisterNative**、AKLoadClass/AKLoadFileDex/AKLoadPathDex/AKLoadMemoryDex、AKJavaHookMethod(V)、AKForceNativeMethod、AKForceJitCompile、AKDeoptimizeMethod/AKOptimizeMethod、AKHookFunction(Ex/V)、AKWrapFunction、AKRestoreMethod、AKShadowCopyMethod、AKSuspend/Resume/Lock/UnlockAllThreads、AKStart/StopJavaDaemons、AKFindSymbol、AKPatchMemory、AKProtectMemory…（另有自己的 JNI_OnLoad/JNI_OnUnLoad）。
  - 執行位置證據：`com.gamania.lineagem`、`/liblineage_sharedcpp.so`、NativeBridgeLoadLibrary → 注入遊戲程序（zygote64/game），x86_64 模擬器上經 native bridge（houdini）跑 ARM。
- **libplugin64.bin**（7,472,064 B，entropy 8.0）：層-1 RC4（64-byte key，keystream `1f8eb98b47da01be…`，已用 libload/inject 回驗）→ `0699d2acac1a1290…` **仍是高熵噪聲**（無 ELF/dex/zlib magic；115 個 `1f8b` 皆屬巧合；zlib 78-magic 337 個皆噪声）。層-2 金鑰未識別：同 key 續流（offset=len）、key 的 md5/sha256/反轉/前32/後32、'libplugin64'/'plugin'/'AK' 等 key 全部失敗。
  - **Runtime 證據**（v2_log.txt:1156–1168，12-15 17:11:48）：遊戲程序 pid 20974 在 `/data/local/tmp` 建立並由 libnb 載入 **`libplugin64.so`**（`native_bridge2_loadLibrary /data/local/tmp/libplugin64.so`）→ 最終型態是 **ARM shared library**，在遊戲程序內開 **socket 6444** 供遊戲數據。即 libload/libAK 還有一層解密/展開（金鑰在 libAK 的 .data/.rodata，多為 XOR 混淆字串，尚未還原）。
- **inject64/inject12/inject12a**（RC4 後皆 ELF）：Chainfire/evilsocket **LIBINJECT** ptrace 注入器（`inject - Copyright (C) 2015 - Chainfire, evilsocket`、PTRACE_* 全套、`/proc/%d/maps`）；inject12a = ARM64（machine 183），對應 `inject12a -pkg zygote64 -lib libload_arm64.so` 路徑。

---

## 2. trial：本地還是 server？

**結論：trial 判定完全在 server 側；本地只存「驗證碼」輸入、顯示訊息、做 heartbeat 保活。**

### 2.1 呼叫形態（m4650 = smali `ॴ/Խ.smali:284049` `蒬?)Z`，jadx `p015/C0882.java`）

```
sendAuthSync( "261209",                      // XOR pair "6Zn8IR6O"+"26/NEy63…" 解出
              ApplicationEx.漜?(),            // 裝置指紋（16字元）
              prefs["驗證碼"].toUpperCase() )  // XOR pair "LsEh0jF3Wr2o"+"x2i2Opz…" = "驗證碼"
  → ret == 0  → getExpireTime() > 0 → getOnlineData() → JSON map（航點路徑 "x,y;x,y;…"）→ 存入 f4313
  → ret != 0  → getErrorCode() → auth_error_msg.json 查訊息 → dialog（19 處補丁Suppress 的就是這條路）
```

- 「驗證碼」key 存於 SharedPreferences（`PREF_SETTING`，setting_help.xml 的 EditTextEx；提示文字「一個驗證碼不能多個帳號同時在線；留空驗證碼可以免費試用 30 分鐘，每天 3 次」）。
- m4650 內**沒有任何本地計數/計時邏輯**（無 day-count、無 30-min timer）——「每天 3 次」與「30 分鐘」都不是本地算的。

### 2.2 錯誤碼表（jadx-out/resources/res/raw/auth_error_msg.json，UTF-8 正讀）

| code | message | | code | message |
|---|---|---|---|---|
| 2001 | 版本過老，請下載最新版本 | | 2012 | token驗證失敗 |
| **2002** | **每天試用次數達到上限，請購買後再試** | | 2013 | 驗證碼被其他設備使用，將自動停止 |
| 2003/2011 | 驗證碼錯誤，請檢查後重試 | | 2014 | 卡號還未激活 |
| 2004 | 請輸入密碼 | | **2015** | **試用時間結束** |
| **2005** | **驗證碼已過期，請重新購買後再試** | | 2016 | 免費體驗模式已關閉 |
| 2006/2007/2019/2028 | 驗證碼被其他設備使用，將自動停止 | | 2017 | 數據校驗出錯 |
| 2008 | 當前在臨時窗口已達上限值 | | 2018 | 請切換驗證模式 |
| 2009 | 密碼錯誤 | | **2020** | **IP启动次数达到上限** |
| 2010 | 簽名驗證失敗 | | 3001 | 伺服器繁忙，請稍後再試 |
| | | | 3002 | 用戶心跳token不存在 |
| | | | 3003–3005 | 雲備份表單驗證 |

- **「30 分鐘試用窗口」＝2015「試用時間結束」；「每天 3 次」＝2002「每天試用次數達到上限」**；另有 2020（IP 啟動次數上限）、2008（臨時窗口上限）——全部是 server 回應碼，本地只有 code→message 對照表。
- **Runtime 證據**：1209 報告 §4（12-15 16:57 實測）「當日試用次數已用盡（**server 回 2002**）→ 無任何彈窗、toast 腳本開始、星星球變黃」＝bot 執行中。
- **2038 之謎**：不在錯誤碼表（表只到 2001–2028/3001–3005）、不在任何 log。smali 的 `.line 2038` 是原始碼行號；codebase 裡唯一的 2038 = FloatingViewService.java:3554 的 `WindowManager.LayoutParams(-2,-2,2038,648,-3)` type 常數。若 2038 別有所指，不在 bot 的 auth 路徑內。

### 2.3 heartbeat（保活，server 側 token）

- `FloatingViewService$C0786`（TimerTask）週期呼叫 native `heartbeat(Context)`；**回 false → `System.exit(0)`**（服務直接退出）。
- `AuthService.stopHeartbeat()` 由 bot 類別 3 處呼叫（smali 2251/2369/2388）。
- 3002「用戶心跳token不存在」＝heartbeat token 也是 server 簽發。
- getExpireTime/getOnlineData/isAuth 皆為 native getter → 值來自 libhelper 內的 server 回應快取（本地是否另存 expire 無法靜態確定；Java 側無計數器）。

---

## 3. 其他發現（URLs / keys / ports / 協定）

### 3.1 URLs

| URL | 出處 | 用途 |
|---|---|---|
| `https://linkapi.gdlmg.net/api/autodown/getversionlink?id=2` / `?id=3` | p138/AsyncTaskC2633.java（decoded_strings.txt:561-562） | 版本檢查/自動下載連結（okhttp；離線時安全降級）— **唯一 gdlmg URL** |
| `https://api.telegram.org/bot7886388160:AAHrNn3_7hqyc9HfaA6q90wDjGM-i0VjB-I/sendMessage` | p099/C2071.java | Telegram 通知推送 |
| `https://apigateway-lm.beanfun.com/deviceinfo/v1.0/subject/devices` | full_log.txt:1599（Volley 404） | beanfun 裝置資訊；docs/log.md 另有遊戲 beanfun WebView `ERR_CONNECTION_RESET` |
| auth server URL | **任何 .so 皆無明文**（libhelper 大 segment domain-like 掃描仅 1 噪声） | curl POST 目標 → runtime 組出 |
| （對照）遊戲真伺服器 `34.80.103.235:11100` | docs/log.md（connect_auth_svr） | 遊戲自己的登入伺服，非助手 |

### 3.2 keys / 加密層

- **Asset RC4 64-byte key**：`tE6QRmkHv7y7qt!fsWm.xLXcmM2D*ex7sbqeij_vM7GR.fQ2uqQNYtEv*qL_8PV6`（C0882 內；keystream `1f8eb98b47da01be…`；libload/inject64/12/12a 回驗成 ELF ✓；libplugin64 層-2 未解）。
- **Java 字串層**：base64 對 XOR（`p067.C1497.m6528` / smali `Ổ.㫗;->Ⲩ`），3,274 條已解（decoded_strings.txt）。本輪新解：`系統`、`驗證碼`、`261209`、`有效期到：`、副本類型名（跨國/試煉/試煉之塔/組隊/Season/特殊/攻城副本）、`helper`×6。
- **完整性門禁**：`ApplicationEx` → C1972.m7177 = **SHA-256(libhelper.so)** 比對硬編碼哈希（arm64 `75a9a4d8…`、x86_64 `19c9c7d6…`），不符 `exit(0)`。**只有 libhelper 被 gate**；libengine/libload/libplugin 無 gate。
- libhelper 的 C1972 檢查用 MD5 風格自製 hex（charArray 表）＋ per-ABI 期望值（SUPPORTED_ABIS 分支）。

### 3.3 ports / socket 協定

**A. 插件 socket：port 6444（遊戲程序內，server 端）**
- `C0755`（plugin accessor）25+ 個呼叫點全部 `SocketUtils.m4273(6444, req)` → `nativeSendRequest(gson.toJson(req))`（libhelper native）。
- **Java 的 port 參數被丢弃**（`m4273(int i, Object obj)` 只把 obj 傳進 native）→ **6444 是 libhelper native 內的立即數**（不是字串——所以所有字串掃描都看不到它）。
- 請求 envelope：`{timestamp, sign, cmd}`（C1801/C1778/C1779/…）；cmd ID 實測集合：2, 5, 11, 207, 208, 210, 212, 213, 221, 223, 224, 227, 402, 408, 412, 419, 425, 426, 429, 433, 435, 436, 437, 438, 439…
- 回應：`{message, status}`（C2012，status 與解碼常數比對）。
- server 端 = libplugin64.so（ARM，經 libnb/houdini）在遊戲程序內執行；libAK/AndHook 載入它並開 6444。

**B. core 程序 socket：port = 隨機 6000–9999（不是 6444）**
- `AbstractServiceC1721.m7054()`：`new Random().nextInt(4000) + 6000`，逐一 `ServerSocket(port)` bind-probe 取可用 port → `C0539.m2599(port)`。
- 啟動指令（m7061，需 root）：`su -c "export CLASSPATH=<apk>; exec app_process64 /system/bin com.gamebot.sdk.core.CoreService <nativeLibraryDir>/libengine.so <key> <secret> <token> <pid> <port>"`。
- `CoreService.main`：`System.load(libengine.so)` → Java `ServerSocket(port)`；**文字協定**：request 以 `--end--` 結尾、response 加 `--end--` 回寫；命令分派（C1426.m6321()）：1/2/3（ScreenService 截圖/渲染）、18、110/111（輸入/點擊）、202（截圖 Bitmap）、301 等。
- libengine.so 的 JNI 匯出僅 3 個：`Java_com_gamebot_sdk_GameBotConfig_activate`、`…getSdkSecret`、`Java_com_gamebot_sdk_core_ScreenService_getScreenshot`（.rodata 無 port 字串——port 由 Java argv 給）。
- bot 執行緒經 `127.0.0.1:<port>` 連線（AbstractC0849.m4399()）。

**C.（對照）遊戲本體 8765 peer 協定**＝FINDINGS.md（`[u32 len][u32 type]`、type 55/62/48/45、heartbeat 5s）— 属遊戲 libgstd，與助手無關。

### 3.4 其他

- C0882 着見 `/data/local/tmp/{inject12, inject12a, inject64, libload_x64.so, libload_arm64.so}` 的 `rm` 清理指令與 `setenforce 0`、`chmod -R 777 /data/local/tmp`。
- libload 的 `.data`（614400..791344）幾乎全是 libAK blob；libload 本身字串極少（混淆）。
- libAK 的 `.data`/`.rodata` 多為 XOR 混淆字串（如 `UY0*&8+-YDY\` 重複尾綴），層-2 金鑰應在這些区域，尚未還原。

---

## 4. 對補丁的含意

1. **現有 19 處補丁（全在 ॴ/Խ.smali）的層級正確**：native 方法無 Java body，且由 libhelper `JNI_OnLoad → RegisterNatives` runtime 重綁定 → 改 stub 無效；gate 全部在呼叫端（m4650 五個失敗出口、兩處 `isAuth()` 迴圈門禁、五處 dialog）。16:57/17:33/17:58 實測已驗證。
2. **trial 要「真改」而非「靜默」**：2002/2015 由 server 決定，libhelper 大 segment（4.6MB、BOLT、名稱+字串+URL 全部 runtime 組出）靜态難度極高 → **Java 邊界攔截（現行做法）是最務實層**。若想離線也拿到完整航點資料，只能靠 f4313 探測補丁（已做，14/14 SAFE）。
3. **SHA-256 gate 只覆盖 libhelper.so**：要改 libhelper（例如改 6444 立即數、解 auth 逻辑）必須同時改 C1972 的硬編碼哈希（在 dex，可改）；**libengine/libload/libplugin64 無 gate，可直接替換**——但 libplugin64 層-2 金鑰未識別、6444 server 協定未完整逆向，置換成本高于收益。
4. **6444 硬編在 native**：C0755 的 25+ 個 `m4273(6444,…)` 呼叫點中 port 參數是装饰（Java 丢弃）→ 改 port 需動 libhelper 立即數，不是改 Java。
5. **離線的最後一道門是遊戲**：助手端補丁後離線可啟動（AUTH_FAILED 只顯示一次）；但遊戲自己需要 DNS（beanfun config）→ 世界進不去時 bot 停在注入等待迴圈。
6. **heartbeat 是 exit(0) 級門禁**：C0786 TimerTask 失敗即系統退出 — 補丁把 `isAuth()` 門禁 force-true 後，heartbeat 失敗仍會殺服務；若未来出現「heartbeat 過期但想续跑」的需求，要補的是 C0786 而不是 m4650。
7. **2038**：auth 路徑不存在此碼（表＝2001–2028/3001–3005）；引用時注意它可能来自遊戲端或 WindowManager 常數。

---

### 附：本輪掃描工具足跡（已清理，可重現）

- ELF 解析：libhelper（phdr 12 條、dynsym 253、GNU_HASH nchain）、libload_x64（sections+dynsym+_binary_libAK 符號）、libAK blob（25 sections）、inject64/12/12a。
- capstone 反asm：JNI_OnLoad @0x11f950（檔內 off 0x11b950，vaddr−off=0x4000 於 RX segment）→ `jmp 0x43c7c4`。
- RC4 驗證：64-byte key keystream `1f8eb98b47da01be…`；libload/inject* → ELF ✓；libplugin64 → 噪聲（層-2 未解）。
- XOR 對解碼：系統/驗證碼/261209/有效期到：/helper×6 等。