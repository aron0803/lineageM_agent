# libengine_analysis.md — 天堂M助手+ libengine.so（core 程序 native 層）分析

- 日期：2026-12-16（唯讀分析；寫入檔 = 本檔 + dbg_eng3.py/dbg_eng3_*.txt + 重跑之 engine_auth_strings.txt）
- 目標：`native/lib_x86_64_libengine.so`（642,280 B）與 `native/lib_arm64-v8a_libengine.so`（822,224 B）
  1. dynsym 匯出/匯入表 + Java 對應 2. 三個 JNI 匯出反asm（截圖來源/回傳格式/SDK secret 推導）
  3. cmd 1/2/3/18/110/111/202/301 → handler 對應 4. OLLVM 5.0.2 標記與 flattening 判定 5. TouchComponent 點擊路徑
- 方法：dbg_eng1.py（原始 dump）→ **dbg_eng2.py 修復**（見 §6.4）→ dbg_eng3.py 分階段重跑
  （tables / disasm / map / engine_auth_strings.txt）；capstone 5.0.7；jadx-out + classes.dex 交叉證據。
- 前文：native_analysis.md（libhelper/auth 層）、天堂M助手+1209-報告.md §5（core 程序與協定）。

---

## 0. 定位與工具鏈

- **libengine.so 属于 core 程序**：`CoreService.main`（app_process64，argv = `libengine.so <key> <secret> <token> <pid> <port>`）
  呼叫 `System.load(str)` 載入；port = argv[5]（Java 側随机 6000–9999 ServerSocket）。bot 程序只載 libhelper.so。
- **.comment（兩個 ABI 相同）**：`GCC: (GNU) 4.9 20140827 (prerelease)` +
  **`Obfuscator-LLVM clang version 5.0.2 (based on Obfuscator-LLVM 5.0.2)`** + `clang version 3.6`。
- **NEEDED（兩個 ABI 相同）**：`liblog.so, libjnigraphics.so, libc.so, libm.so, libstdc++.so, libdl.so`。
  注意 libjnigraphics 是 NEEDED 但 **import 表沒有任何 `AndroidBitmap_*`**（連結殘留；像素讀取在 Java 端
  `Bitmap.getPixel` 做）——截圖本身不走 JNI bitmap lock。
- 段佈局（x64）：`.text` 0x18010–0x76420（386,192 B）；`.rodata` 0x7f300（13,204 B，**幾乎全是 libc++ runtime 字串**：
  locale/facet/typeinfo 名稱——Java 相关字串不在这里，見 §4 datadiv）；`.data` 0x9d000（1,376 B，runtime 解碼字串）；
  `.bss` 0x9d580（6,584 B，含 activation 全域變數）；`.init_array`/`.fini_array` 見 §4。

---

## 1. dynsym 匯出/匯入表（dbg_eng3_tables.txt）

### 1.1 符號總量

| | x86_64 | arm64-v8a |
|---|---|---|
| dynsym 總數 | 801 | 859 |
| 已定義（named） | 680 | 737 |
| 未定義 import（unique） | 120 | 119 |
| PLT stub | 210 | 185 |

### 1.2 已定義符號分組（x64 / arm64）

| 組 | x64 | arm64 | 說明 |
|---|---|---|---|
| **JNI 匯出** | **3** | **3** | 见下 |
| **OLLVM datadiv decode** | **3** | **3** | `.datadiv_decode<19位數ID>` — OLLVM 字串混淆解碼器（§4） |
| C++ runtime（靜態 libc++/libc++abi） | 659 | 708 | `_Unwind_*`×19、`__cxa_*`×5、`__gxx_personality_v0`、operator new/delete、std:: typeinfo/vtable（logic_error/length_error/bad_alloc/bad_cast…）→ **C++ 異常機制整包 statically linked** |
| other runtime | 15 | 23 | `_ZdaPv/_ZdlPv/_Znwm` 等 |

三個 JNI 匯出（bind=GLOBAL, type=FUNC, shndx=.text）：

| 符號 | x64 value/size | arm64 value/size |
|---|---|---|
| `Java_com_gamebot_sdk_GameBotConfig_activate` | 0x19cd0 / 1,751 B | 0x1b1ec / 1,680 B |
| `Java_com_gamebot_sdk_GameBotConfig_getSdkSecret` | 0x1abe0 / 105 B | 0x1c110 / 116 B |
| `Java_com_gamebot_sdk_core_ScreenService_getScreenshot` | 0x19b00 / 453 B | 0x1af94 / 600 B |

三個 datadiv 解碼器：

| 符號 | x64 | arm64 |
|---|---|---|
| 主字串解碼器 | `.datadiv_decode6987998140104566104` 0x1f630 / 9,156 B | `.datadiv_decode1375018194538649105` 0x21a30 / 7,884 B |
| 小解碼器（'%s%02x' 等） | `.datadiv_decode1189637162521934694` 0x21cd0 / 225 B | `.datadiv_decode9892799607230872523` 0x23be0 / 236 B |
| 迷你解碼器 | `.datadiv_decode6674928108152834456` 0x24390 / 1 B | `.datadiv_decode2965619824737785453` 0x26828 / 4 B |

### 1.3 匯入（undefined）分組

- **libc 94 個**：malloc/free/calloc/realloc、memcpy/memmove/memset/memchr、strcmp/strncmp/strlen/strchr/strrchr/strstr/
  strchrnul/strtol/strtoll/strtoul/strtod、sprintf/snprintf/sscanf/vsnprintf、qsort/bsearch/abs/labs、
  以及大量 locale/wchar 組（mbstowcs/wcstombs/wcslen/iswdigit… — 靜態 libc++ iostream/locale 的連帶 import）。
- **libdl 4 個**：dlopen/dlsym/dlclose/dl_iterate_phdr（可選載入機制；本體未見對其他 .so 的 dlopen 呼叫點）。
- **pthread 22 個**：mutex/rwlock/cond/tss/join/detach/once — 对应 §2.3 的 mutex 保護 singleton context
  （sub_55500 用 .bss flag @0x9d549 + pthread_mutex_lock）。
- **無 JNI_OnLoad、無 RegisterNatives 表** → 三個匯出全靠 name-mangling 綁定（dlsym at link call time）。

### 1.4 Java 對應（含實錘）

| 匯出 | Java 對應 | 證據 |
|---|---|---|
| `ScreenService_getScreenshot` | `com.gamebot.sdk.core.ScreenService.getScreenshot()` — `private static native Bitmap` | ScreenService.java:52；**com.gamebot.sdk 套件唯一 native 方法**（grep 全套件） |
| `GameBotConfig_activate` | `com.gamebot.sdk.GameBotConfig.activate(...)` | **classes.dex 中 'GameBotConfig' 0 次命中**（'com/gamebot' 31 次 = CoreService/ScreenService/TouchComponent 等套件存在）→ 該 Java 類不在本 APK；匯出為 SDK 側預留/孤立 |
| `GameBotConfig_getSdkSecret` | `com.gamebot.sdk.GameBotConfig.getSdkSecret()` | 同上（'getSdkSecret' dex 0 命中） |

→ **APK 內實際被呼叫的只有 getScreenshot**（core 程序 cmd 1/18 與 lazy capture）；GameBotConfig 兩匯出在本 APK 無呼叫者。

### 1.5 使用到的 JNI 函數表索引（x86-64 偏移）

FindClass=0x30(6)、IsInstanceOf=0x100(32)、GetMethodID=0x108(33)、CallObjectMethodV=0x118(35)、
CallLongMethodV=0x1a8(53)、NewObjectV=0xe8(29)、GetFieldID=0x2f0(94)、GetIntField=0x320(100)、
GetStaticMethodID=0x388(113)、CallStaticObjectMethodV=0x398(115)、GetStaticFieldID=0x480(144)、
GetStaticIntField=0x4b0(150)、**NewStringUTF=0x538(167)、GetStringUTFChars=0x548(169)、ReleaseStringUTFChars=0x550(170)**。

PLT 解析（x64，修正 off-by-one 後）：0x17300 __cxa_atexit、0x17310 __cxa_finalize、0x17320 __stack_chk_fail、
0x17330 _ZdlPv、**0x17340 strcmp**、0x17350 _Unwind_Resume、0x17360 strlen、memcpy/memset/memmove/malloc/free/
sprintf/snprintf/sscanf/gettimeofday、_Znwm、pthread_mutex_lock、__gxx_personality_v0、_ZSt9terminatev、
以及三個 datadiv 解碼器（0x173da/0x1741a/0x1742a — sub_21b40 經 PLT 0x17410 呼叫小解碼器）。

---

## 2. 三個 JNI 匯出反asm（dbg_eng3_disasm.txt）

### 2.1 ScreenService_getScreenshot — 截圖來源 = SurfaceControl（hidden API），非 PixelCopy/minicap

簽名 `(JNIEnv*, jclass) → jobject(Bitmap)`（static native）。**兩個 ABI 同構**，流程：

1. `FindClass("android/os/Build$VERSION")` → `GetStaticFieldID("SDK_INT", "I")` → `GetStaticIntField` → **SDK_INT**
   （fieldID null → 0 → 走 legacy 路徑；null 檢查用 cmov/csel 狀態機）。
2. 扁平化 dispatcher 以 **`SDK_INT > 30`（0x1e）** 分支：

**≤30（Android ≤11）→ sub_188b0（x64）/ sub_193d8（arm64）— `SurfaceControl.screenshot(Rect,III)→Bitmap`：**
- `FindClass("android/view/SurfaceControl")`；`FindClass("android/graphics/Rect")` + `GetMethodID("<init>","()V")` + `NewObjectV` → Rect 實例；
- `GetStaticMethodID(SurfaceControl, "screenshot", "(Landroid/graphics/Rect;III)Landroid/graphics/Bitmap;")`；
- 尺寸來源：sub_18ef0 = `DisplayManagerGlobal.getInstance().getRealDisplay(0)` → Display（+ DisplayMetrics/getRealMetrics
  之 widthPixels/heightPixels）；另引用 `"(II)Landroid/graphics/Bitmap;"` 過載作為 fallback；
- `CallStaticObjectMethodV` → Bitmap。

**>30（Android 12+）→ sub_19280（x64）/ sub_1a15c（arm64）— `SurfaceControl.captureDisplay` 管線：**
- `DisplayManagerGlobal.getInstance().getRealDisplay(0).getAddress()` → DisplayAddress；`IsInstanceOf("android/view/DisplayAddress$Physical")` → 轉型；
- `getPhysicalDisplayId()J`（CallLongMethodV）→ `getPhysicalDisplayToken(J)Landroid/os/IBinder;` → IBinder token；
- `SurfaceControl$DisplayCaptureArgs$Builder.<init>(IBinder)V` → `build()` → DisplayCaptureArgs；
- `Display.getRealMetrics(DisplayMetrics)` → GetFieldID+GetIntField 讀 widthPixels/heightPixels；
- `SurfaceControl.captureDisplay(DisplayCaptureArgs)Landroid/view/SurfaceControl$ScreenshotHardwareBuffer;` → `asBitmap()Landroid/graphics/Bitmap;`。

**結論**：截圖來源是 **SurfaceControl 靜態 hidden API 單幀擷取**（≤30：screenshot(Rect,III)；>30：captureDisplay→
ScreenshotHardwareBuffer.asBitmap）。**不是 PixelCopy、不是 minicap**（無 continuously stream、無 JNI bitmap lock；
libjnigraphics 只是 NEEDED 殘留）。回傳 `android.graphics.Bitmap`（ARGB_8888）。
Java 端：cmd 1 → `m2571()` recycle 快取 + `m2562()` 標記刷新 → `getScreenshot()` + Bitmap.copy → 存 `f2183`；
cmd 18 → `Bitmap.compress(PNG, 100)` → `Base64.encodeToString(bytes, 2 /*NO_WRAP*/)` →
`{"status":"success","data":"<png-b64>"}`（失敗 `{"status":"failed","data":null}`）。

### 2.2 GameBotConfig_getSdkSecret — 15 字元 runtime 推導：**"@gamebotSDK2018"**

簽名 `(JNIEnv*, jclass) → jstring`。**三個匯出中唯一未扁平化的**（x64 26 insns/1 block；arm64 29 insns/線性）：

- **x64**：`sub_21b80(rdi=table@0x7f7d0, esi=15, rdx=blob@0x9d470, rcx=stack buf)` → `NewStringUTF(0x538)`。
  解碼式（逐字节，flattened 狀態機 0x3321d88e/f 系）：
  `f(x) = (x & 0x8c) | (~x & 0x73)`（**involution**：f(f(x))=x）；`secret[i] = f(tbl[i]) ^ f(src[i])`。
  tbl = .rodata@0x7f7d0 = `61 43 04 5a 5c 4a 0e 1a 01 01 0e 1d 70 00 19`；
  src = datadiv 解碼 blob@0x9d470 = `"!$e79(anREE/@1!"`。
  → **`@gamebotSDK2018`**（15 字元；已數值驗證）。
- **arm64**：`sub_23a90` = `bic w15,w13,w14 / bic w13,w14,w13 / orr w13,w15,w13` 迴圈 = **plain XOR**：
  `secret[i] = tbl[i] ^ src[i]`；tbl@0x9f4d0（.rodata，同 15 bytes）；src@0xd84a0（.data）檔案內容 = plain ^ 0xAF，
  由 arm64 datadiv 解碼器以 `movi v0.16b, #0xaf`（0x23898）+ eor 還原成 `"!$e79(anREE/@1!"` → 同得 **`@gamebotSDK2018`**。

即 SDK secret 是 **runtime 組出的 15 字元常數 `@gamebotSDK2018`**（2018 = SDK 年份，與 OLLVM 5.0.2/clang 5 世代一致）；
兩 ABI 用不同編碼層（x64 双 mux-XOR、arm64 0xAF-XOR + 表 XOR）但同值。 activates 內部用同一 secret（§2.3）。

### 2.3 GameBotConfig_activate — 種子掃描式驗證 oracle

簽名 `(JNIEnv*, jclass, jstring p1..p4) → jint`。**扁平化**（x64 371 insns/24 blocks；arm64 420 insns/16 blocks/7 csel）。流程：

1. `sub_21b80` 解出同一個 15 字元 secret（"@gamebotSDK2018"）到堆疊。
2. `GetStringUTFChars`×4（0x548）取 p1..p4 的 C 字串（p2→r12、p3→[rsp+8]、p1→rbp、p4→[rsp+0x10]）。
3. `sub_21b40()` → 經 PLT 呼叫小 datadiv 解碼器 → 傳回 **retry budget**（dword）。
4. `sub_27720`/`sub_55500`：從 .got/.bss singletons（0x9c5a0–0x9c5b8）建 context 結構
   （magic `[rdi+8]=0x1002`、`[rdi+0x10]=6`；pthread mutex 保護的 singleton）；第一個扁平化迴圈把 4-element
   pointer array 填 0（`cmp edx,3; cmovb` 計數器）。
5. `sub_1d5d0`（×1–2）：walk 節點串列（每節點 byte flag + ptr + len → sub_1dd40）— context 字串的 join/雜湊前處理。
6. **驗證迴圈**（0x1a070）：n = 0..0x706（1,799 次）：
   `sub_1a3b0(chars(p2), chars(p1), chars(p4), secret_buf, seed=budget+n, out_buf)` →
   **`strcmp(chars(p3), out) == 0`（PLT 0x17340）→ 成功**。
   失敗則再用 seed=budget 比一次、`dec budget`；n ≤ 1798 繼續。out[0]==0xfe 為「換種子再試」sentinel
   （`not al; or al,0xfe; cmp al,0xff` / `xor cl,0xfe` 兩種等價檢查）。
   - **sub_1a3b0**（0x1a3b0–0x1abe0，~2 KB/471 insns）：同型 context 建構（sub_27720/sub_55500 + 填 0 迴圈）+
     sub_1d5d0 + **4×(strlen → sub_1e750 hash-update)** + sub_1e540（init/throw 路徑，call _Znwm/logic_error ctor）+
     sub_1ac50/sub_1f140/sub_21a00 finalize + 大寫 hex formatter（sub_21c10，表 '0123456789ABCDEF'、'%s%02x'）+
     8×_ZdlPv（temp 字串清理）+ 0xfe-sentinel 狀態機。無 MD5/SHA 標準 K 表常數 →
     **自製雜湊/MAC over (p2, p1, p4, secret, seed)**，seed 掃描找匹配。（PLT 修正後：0x17330=_ZdlPv、0x17340=strcmp、
     0x17360=strlen — strcmp 在 activate 端 0x1a094，不在 sub_1a3b0 內。）
7. 成功（0x1a0df）：**`.bss[0x9d580] = 1`**（activation flag byte）、**`.bss[0x9d584] = p2 jstring`**（保存引用）→
   `ReleaseStringUTFChars`×4（0x550）→ destructors sub_555a0/sub_26d80 → 傳回 status（.bss[0x9d581] 系）。

本 APK 無呼叫者（GameBotConfig 類不存在）→ 屬 SDK 側驗證 API；flag/secret  globals 在 .bss/.data 可讀。

---

## 3. cmd id → handler 對應（JSON + "--end--" over SocketChannel/ServerSocket）

DTO JSON keys（p061.C14xx 的 @InterfaceC2210 註解）：C1426=`type`（=cmd id）；
C1427=`x,y,pointerId,time`；C1419=`x1,y1,time,x2,y2`；C1424=`x,y,colorStr,similarity`；C1434=`cropped,x1,y1,x2,y2`；
C1425=`processID,moduleName`；C1422=`keyCode`；C1430=`mode`；C1418=`offsetInterval`；C1431=`x,y`；其餘見 §3.2。

### 3.1 任務指定的 8 個 cmd

| cmd | DTO/keys | Java handler（core 程序） | 進入 libengine？ |
|---|---|---|---|
| **1** | （無 payload） | `ScreenService.m2571()` = recycle 快取 + `m2562()` → **getScreenshot() native** + Bitmap.copy → 缓存 f2183；回 `{"status":"success"}` | **是**（SurfaceControl） |
| **2** | （無 payload） | `m2566()` = recycle f2183 快取 | 否 |
| **3** | C1424 {x,y,colorStr,similarity} | `m2561(x,y,colorStr,sim)` = 快取點上 findColor → bool | 否（讀 f2183；null 時 lazy capture → 是） |
| **18** | C1434 {cropped,x1,y1,x2,y2} | `m2562/m2563` → **getScreenshot() native** → Bitmap → PNG(100) → Base64(NO_WRAP) → `{"status":"success","data":b64}` | **是** |
| **110** | C1419 {x1,y1,x2,y2,time=0} | `C1715.m7018` = 預設 swipe：down(pointerId=1) → ~20px 步進 move（sleep 20ms）→ up（sleep 30ms） | 否（Instrumentation） |
| **111** | C1427 {x,y,pointerId} | `C1715.m7000` = touchMoveTo：單發 ACTION_MOVE 到絕對座標 | 否 |
| **202** | C1425 {processID,moduleName} | `C1714.m6998(pid,mod)` = grep `/proc/<pid>/maps` 是否含 moduleName → bool | 否（procfs） |
| **301** | （無 payload） | `C1720.m7022()` = `UiAutomation.getRootInActiveWindow` → accessibility hierarchy → C2601 JSON 樹 | 否（UiAutomation） |

**重點：只有 cmd 1/18（以及 3/15/16 等需要像素時對 f2183 的 lazy capture）真正進入 libengine.so**；
touch/keys/maps/UI-dump 全是 core 程序內的 framework 呼叫。libengine 另外兩個匯出未接到任何 cmd。

### 3.2 完整 cmd 表（processRequest switch；供對照）

| cmd | DTO | handler（p080/p102） | 語意 |
|---|---|---|---|
| 4 | C1423 {colorStr,similarity} | m2559 | 點列全部=color？ |
| 5 | C1429 {x1,y1,x2,y2,colorStr,sim} | m2557 | 矩形內符合計數 |
| 6 | C1428 {…,direction} | m2564 | 方向性找點 |
| 7 | C1420 {…,dictIndex} | m2560 | 字典圖找點 |
| 8 | C1433 {str,dictIndex,…} | m2570 | 字典文字找點 |
| 9 | C1428 | m2558 | 双向找全部點 |
| 10 | C1432 {dictIndex,dictStr} | m2572 | 註冊/更新字典 |
| 11 | C1417 {base64,offsetStr,…} | （模板比對） | 單模板找點 |
| 12 | C1430 {mode} | C2099.m7573 | 顏色模式設定 |
| 13 | C1418 {offsetInterval} | C2099.m7576 | offset interval |
| 14 | C1421 {base64[]…} | m2567 | 多模板找點 |
| 15 | C1431 {x,y} | m2556 | 像素顏色字串 |
| 16 | C1435 {x1..y2,colorStr,sim} | m2574 | 矩形內首個符合點 |
| 101 | C1427 {x,y,pointerId=0,time} | m7003 = down+sleep(time)+up | tap |
| 102 | C1419 {x1,y1,x2,y2,time} | m7007 = 11 步內插（sleep time/11） | swipe(duration) |
| 103 | C1427 {x,y,pointerId} | m7017 | touchDown |
| 104 | C1427 {pointerId} | m7011 | touchUp |
| 105 | C1427 {x,y,pointerId,time} | m7016（≥200ms 內插） | touchMove |
| 106/107/108 | C1422 {keyCode} | m7001 sendKeyDownUpSync / m7015 key-down / m7008 key-up | 鍵事件 |
| — | — | 失敗/解析錯誤 → `{"status":"failed"}`；成功載體 C2759/C2761 {status,data}、C2762 {status} | |

---

## 4. OLLVM 5.0.2 標記與 flattening 判定

### 4.1 標記清單（兩 ABI）

1. **`.comment`**：Obfuscator-LLVM clang 5.0.2（+ GCC 4.9 + clang 3.6）— 與 libhelper.so（BOLT+OLLVM 5.0.2）、
   libload_x64（OLLVM 6.0.0）同一 house style。
2. **字串混淆 `.datadiv_decode*`**：每 ABI 3 個解碼器函式（symbol 名 = `.datadiv_decode` + 19 位亂數 ID），
   **註冊在 .init_array → dlopen 時執行**：
   - x64 .init_array = [0x1f630 大解碼器, 0x21cd0 小解碼器, 0x24390 迷你解碼器, 0x18020 local ctor
     （= .bss@0x9d594 lock/singleton 初始化，store 0x10）]；
   - arm64 .init_array（addr 0xd3170）= 3 個解碼器，**由 R_AARCH64_RELATIVE（type 257）relocation 填入**
     （.rela.dyn off 0xd3170/0xd3178/0xd3180；檔內 bytes 為 0 — 與 x64 不同，x64 檔內已含指定位址）。
   - 解碼結果寫入 .data（x64：317 byte-groups + 42 個 16-byte xmm-groups → 973 個可列印解碼字串；
     arm64：401+9 byte-groups → 181 字串，vector groups 未模擬）。encoded blobs：x64@0x9d470、arm64@0xd84a0。
   - 每 ABI 編碼層不同（x64：mux f(x)=(x&0x8c)|(~x&0x73) 再 XOR；arm64：0xAF 向量 XOR + bic/bic/orr 表 XOR）
     → OLLVM 每 build 随机 mask 的特徵。
   - 解码链形态（x64 主解碼器）：`movaps xmm0,[rip+A]; movaps xmm1,xmm0; andnps xmm1,[rip+B]; andps xmm0,[rip+C];
     orps xmm0,xmm1; [xorps xmm0,xmm4]; movaps [rip+D],xmm0` — 42 個變體 shape（7–9 insns，常數预載入 scratch regs）；
     byte 組：`mov al,[rip+X]; mov ecx,eax; not cl; and cl,K1; and al,K2; or al,cl; [xor al,K3]; mov [rip+D],al`。
3. **控制流扁平化（CFF）**：dispatcher = 狀態暫存器（x64 eax/esi、arm64 w8）以 mov/movz+movk 載入 32-bit 亂數常數，
   `and esi, 0x7fffffff` 防溢 guard，cmp-chain/jcc-tree 逐狀態跳轉；block 間以無條件 jmp/b 相連；
   cmov/csel 做狀態選擇。多字节 nop padding（`0f1f84000000000000`/`660f1f84…`）= block-split 對齊殘留。
4. **PLT 間接字串依賴**：sub_21b40 經 PLT 0x17410 呼叫 datadiv 小解碼器（'%s%02x'/'0123456789ABCDEF' 等）。

### 4.2 三個匯出的 flattening 判定（flatten_stats，dbg_eng3_disasm.txt）

| 函式 | x64 | arm64 | 判定 |
|---|---|---|---|
| `GameBotConfig_activate` | 371 insns / **24 blocks** / 21 cmp-imm / 7 cmov / 25 condjmp | 420 insns / **16 blocks** / 7 csel / 22 b | **扁平化** |
| `ScreenService_getScreenshot` | 112 insns / **12 blocks** / 14 cmp-imm / 3 cmov / 15 condjmp | 150 insns / **4 blocks** / 3 csel / 11 b | **扁平化** |
| `GameBotConfig_getSdkSecret` | 26 insns / **1 block** / 0 cmp-imm | 29 insns / 0 blocks / 線性 | **未扁平化**（唯一線性匯出；小函式略過） |

内部函式同样：sub_1a3b0（compute）、sub_188b0/sub_19280（截圖兩路徑）、sub_21b80（secret 解碼）、
sub_1d5d0、sub_1e750、sub_23a90 皆扁平化；状態常數例：x64 activate `0x702d98d/0x65155f08/0x1baa4935`、
getScreenshot `0x691206c9/0x5e774141/0x3321d88e/f/0x56268c00/0xb5f79620/0xab4cdb07/0xdf6e4718`、
arm64 getScreenshot（movz+movk 組合，低半在左）`0xd0bd2005/0xdb2e4943/0x8cec2b09/0x9eb11c7b/0xdb2e4944/0x610d21/0x356b4013/0x7143a02b/0x356b4014`。

---

## 5. TouchComponent 點擊路徑（UI clicks → game）

```
bot script thread (bot 程序, libhelper)
  TouchComponent.tap/tapEx(x,y[,ms])            -> C1427{type:101, x,y,pointerId:0, time}
  TouchComponent.swipe(x1,y1,x2,y2[,ms])        -> C1419{type:102|110, x1,y1,x2,y2,time}
  TouchComponent.touchDown/Move/MoveTo/Up       -> C1427{type:103|105|111|104, ...}
    |
    v  translate(x,y): 脚本座標系(mWidth x mHeight) -> 実螢幕(mScreenWidth/Height, C1741.m7098)
    |                   + display rotation 0..3 (swap/mirror; C1741.m7100 = 只縮放模式)
    v  BaseComponent.sendRequest: gson DTO + "--end--" -> NIO SocketChannel.write
    |   -> selector OP_WRITE(1) -> select() -> read loop (10KB buf, 5s timeout) until "--end--"
    v  [loopback TCP, port 6000-9999]
core 程序 (app_process64, libengine.so 已 load)
  CoreService.lambda$createSocket$0: ServerSocket.accept -> BufferedReader until "--end--"
    -> processRequest(cmd) -> C1715 executor:
       10-slot pointer table (PointerProperties{id=pointerId} + PointerCoords{x,y})
       Instrumentation.sendPointerSync(MotionEvent.obtain(now,now,action,meta,props,coords,...))
         单指 action: DOWN=0 / UP=1 / MOVE=2；多指: (activeCount<<8)+5/6/2
         tap(101)   = down + sleep(time) + up
         swipe(110) = down + ~20px 步進 move @20ms + up @30ms
         swipe(102) = 11 步內插 @ time/11
         touchMove(105) = >=200ms 內插；touchMoveTo(111) = 單發 move
         keys 106/107/108 = sendKeyDownUpSync / sendKeySync(KeyEvent(0|1, keyCode))
    -> 事件進系統 input pipeline -> focused window = 遊戲（LineageM）
```

- **TouchComponent 是唯一的 UI 點擊通道**；ScreenService 是唯一的像素通道；兩者共用同一 socket 協定
  （`--end--` 終止、JSON、10 KB/5 s）。
- 點擊落地點是**遊戲視窗**（core 程序以 app_process64 跑在遊戲 display 上），不是 bot 自己的 UI。
- 多指支援：C1427 的 pointerId 對應 C1715 的 10-slot table（m7012/m7005/m7013），action 高 byte 編碼 active pointer 數。

---

## 6. 與前文銜接 / 結論

1. **libengine = core 程序的「眼睛＋手」native 端**：手（touch/keys）全在 Java（C1715/C1719/C1720），
   眼（截圖）唯一 native = `ScreenService.getScreenshot` → **SurfaceControl hidden API**（≤30 screenshot(Rect,III)；
   >30 captureDisplay→ScreenshotHardwareBuffer.asBitmap），回傳 ARGB_8888 Bitmap；wire 格式 = PNG q100 + Base64 NO_WRAP。
2. **SDK secret = `@gamebotSDK2018`**（15 字元，datadiv blob ⊕ rodata 表，involution mux / 0xAF-XOR，兩 ABI 同值）；
   activate = 種子掃描驗證（sub_1a3b0 自製雜湊 vs p3，strcmp，≤1,800 seeds），成功寫 .bss flag + 保存 p2。
   两 GameBotConfig 匯出在本 APK 無 Java 呼叫者（dex 0 命中）→ SDK 預留。
3. **OLLVM 5.0.2 全套標記**：.comment、.datadiv_decode（init_array/dlopen 時解碼、每 build 随机 mask）、
   CFF（activate/getScreenshot 扁平化、getSdkSecret 線性）、nop padding、PLT 間接字串依賴。
4. **修復記錄（dbg_eng2.py）**：① datadiv 模拟器 `i = j`（j 為相對索引）→ 無限迴圈 + 1.2 GB → 改線性符號模拟器
   （42 個變體 shape 全收）；② PLT map off-by-one（address−16 alias 被下一 entry 覆寫 → 所有 label 移一格；
   0x17340 實為 strcmp 而非 _Unwind_Resume）；③ capstone 5 star-import 缺 ARM64_OP_* → 显式 import；
   ④ `notcl` 未初始化；⑤ arm64 模拟器補 mvn/orn/eon/bsl/word ldr-str。dbg_eng3.py = 分階段（tables/disasm/map）
   + 計時/記憶體探针版本。
5. **產出檔**：dbg_eng3_tables.txt（707 行：export/import/PLT/.comment/NEEDED）、dbg_eng3_disasm.txt（3,342 行：
   6 個 annotation 反asm + flattening stats + helper 展開）、dbg_eng3_map.txt（raw/decoded 字串 xref）、
   engine_auth_strings.txt（538 行解碼字串；x64 973、arm64 181）。

---

### 附：本輪關鍵证据索引

| 证据 | 位置 |
|---|---|
| OLLVM .comment | dbg_eng3_tables.txt L3/L452（x64/arm64） |
| NEEDED libjnigraphics（無 AndroidBitmap import） | 同上前後 + §1.3 import 表 |
| SDK_INT 分支 | getScreenshot 0x19b22–0x19c2d（x64）；arm64 0x1afcc–0x1b0ac |
| screenshot(Rect,III) 签名 | engine_auth_strings.txt x64@0x9d090 |
| captureDisplay/asBitmap 链 | x64@0x9d1a0–0x9d290、0x9d320–0x9d420 |
| secret '@gamebotSDK2018' | 本檔 §2.2（tbl@0x7f7d0/0x9f4d0、blob@0x9d470/0xd84a0、movi #0xaf @0x23898） |
| activate 驗證迴圈 | 0x1a070–0x1a0df（sub_1a3b0 + strcmp@0x17340 + .bss 0x9d580/0x9d584） |
| init_array = 3 datadiv + ctor | x64 off 0x9b368；arm64 rela.dyn 0xd3170/78/80（type 257） |
| TouchComponent→C1715→sendPointerSync | TouchComponent.java、BaseComponent.java、C1715.java m6999–m7018 |
| cmd 表 | CoreService.java processRequest + p061 DTO keys + p080 executors |