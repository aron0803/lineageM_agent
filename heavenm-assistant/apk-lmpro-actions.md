# LineageMProNew APK 拆解（外掛動作全分解）

> 来源：`C:\Users\ron08\Downloads\LineageMProNew_20261007092641010.apk` → 解壓 `out/apk-lmpro/`。
> 日期：2026-12-15。方法：zip 展開 + ASCII/UTF-16 strings（manifest/dex/SO）+ JSON 表头读。

## 0. 一句話

**root + ptrace 注入 + inline hook + 遊戲內 TCP server + protobuf 协议解碼 + jsoncpp 表 + JNI bridge = 浮動窗輔助外掛**；cloud 变体给云手机。

## 1. 组件清单（证据）

| 组件 | 证据 | 角色 |
|---|---|---|
| App 本體 | dex `Lcom/lineagem/pronew`、`service/FloatingViewService`（+lambda `OpenHolyStuffAdventureSettingTaskThread`）、`StringFog`（字串混淆） | Kotlin app = **浮動窗（overlay）服務** + 控制 UI |
| root | `Lcom/topjohnwu/superuser`、manifest `ACCESS_SUPERUSER` | su = 注入/memory 权限 |
| 视觉/输入 | manifest `FOREGROUND_SERVICE_MEDIA_PROJECTION`（截屏/overlay）、`BIND_INPUT_METHOD`、`FOREGROUND_SERVICE` | 看画面 + overlay + 输入通道 |
| 注入器 | `assets/SO/Inject64_tw / Inject9_tw / InjectCloud64_tw` = ptrace stub（linker64/ptrace/fopen/fgets/strstr） | ptrace-attach game → dlopen 链 |
| hook 框架 | `libAndHook.so`（AKHookFunction/V、AKJavaHookMethod/V、"inline hook %p->%p … bytes overwritten"）、`libSubstrate*`（Cydia Substrate）、`mprotect`+`__clear_cache` | inline hook native + Java 方法 |
| 游戏内引擎 | `libTTM64.so`(2.9MB)/`libTTM_e.so`/`libbo64.so`：**socket/bind/listen/accept/recv/send** + **protobuf full runtime**（descriptor.proto/Reflection/CodedInputStream Next/BackUp/proto text format）+ **jsoncpp**（Json::Value/Reader/OurCharReader）+ pthread | **遊戲內 TCP server** + 协议解碼 + 表解析 + worker threads |
| JNI bridge | `libcx64.so` = JNI signatures（`Ljava/lang/ClassLoader;`、Class/ClassLoader） | native ↔ Java 回调（引擎驱动 Java 侧） |
| loader/fake | `libload.so`（thin loader）、`libfakez*.so`（cloud/device spoof stub） | 注入辅助 |
| 游戏表 | `assets/Data/`：tw_ServerName（完整伺服器表：太陽神/愛神/勝利女神…）、tw_Quest/QuestAction、tw_ItemClass、tw_Buff*/SpellClass、tw_NpcClass、tw_Territories、tw_UIMap*、tw_DescData(60MB)、MakeList、MainQuestItem | overlay 显示 + 决策数据 |

## 2. 动作流程（分解）

### 2.1 启动
1. FloatingViewService = foreground service + **浮動窗**（overlay window）= 主 UI。
2. root check（superuser lib）；media projection = 截屏视觉；IME bind = 输入通道备选。

### 2.2 注入游戏
3. Inject* stub **ptrace-attach** game process（Inject64_tw = 64-bit、Inject9_tw = Android 9、InjectCloud64_tw = cloud）。
4. dlopen 链：libload → libSubstrate/libAndHook（hook 框架）→ libTTM64/libbo64（引擎）。

### 2.3 hook 安装（游戏内）
5. **A64HookFunction / AKHookFunction**（native inline hook）+ **AKJavaHookMethod**（Java 方法 hook）；mprotect+__clear_cache 改页执行；log "inline hook … bytes overwritten"。
6. hook 目标 = game 函数（native + Java）→ function-level 可见/可劫持。

### 2.4 游戏内引擎（libTTM64/bo64）
7. **TCP server inside game**（socket/listen/accept/recv/send）= 控制通道（app 或 PC 连它）。
8. **protobuf 解碼**：CodedInputStream/Next/BackUp + full runtime = 解 game 协议 packets → state stream（比 memory poll 即时）。
9. **jsoncpp** 解 bundled 表（Data/*.json）= reference data。
10. pthread worker = scan/loop threads。

### 2.5 控制循环
11. 浮動 UI（app）↔ TCP socket ↔ 引擎 ↔ hook/memory/protocol state ↔ **JNI（libcx64）** → Java 侧（UI/taps）↔ game。

### 2.6 变体
12. inject_cloud* + libfakez* = 云手机 + device spoof；libTTM_e vs libTTM64 = 引擎版本；Inject9_tw/Inject64_tw = Android 9 / 64-bit stubs。

## 3. 与我们的栈对比

| | 他们 | 我们（lineage-m-selfmade） |
|---|---|---|
| memory 访问 | **injected in-game**（direct pointer） | ceserver out-of-game（process_vm_readv + socket） |
| 可见性 | **function hook + protobuf packet** | memory cells |
| 控制通道 | in-game TCP server | adb-forward ceserver :52736 |
| coupling | .so crash = game crash | 独立 |
| 数据 | bundled 表 | AOBScan on-the-fly |

## 4. 可借鉴

- **protobuf 协议解碼** = packet-level state source（我们没做）。
- **inline hook** = function-level event（如 hook server-switch 函数 = 直接看到事件）。
- **in-game socket server** = 比 adb-forward 低 latency 的控制通道形状。
- **JNI bridge** = native 驱动 Java taps/UI 的桥。

## 5. 未拆解（gaps）

- hook 的**确切目标函数**（.so 无 symbol names → 要 disasm 或 runtime log）。
- socket **protocol command set**（opcode？无 strings）。
- protobuf **generated message names**（.so strings 只有 runtime internals）。
- App UI flow 全貌（dex 只 dump 到 R$* + service lambda；要 dexdump 全 class list）。

## 6. Cracked（免序號 + 免 root 偵測）— 2026-12-15 实测成立

### 两个 gate（不是只有一个序號）
1. **Root gate**：`MainActivity` :1444 `Lcom/topjohnwu/superuser/Shell;->rootAccess()Z` → `if-nez` 才放行；LDPlayer 的 plain su（无 Magisk/SuperSU manager）→ topjohnwu library probe 失败 → 「設備未ROOT」dialog 挡死。
2. **Auth/serial gate**：`FloatingViewService$AuthCall.onResponse/onFailure` 只存 server 回传（或 null）→ 离线/无 serial → 序號 prompt 路径。

### Patch（apktool 2.11.1 + java 17 + jarsigner debug key）
- `MainActivity.smali`：`invoke-static rootAccess()Z` + `move-result p1` → **`const/4 p1, 0x1`**（root gate 恒过）。
- `FloatingViewService$AuthCall.smali`：`onResponse` + `onFailure`  bodies → **synthetic success AuthResult**（new + setStatus(0)/setCode(0)/setEndtime(0x7FFFFFFF)/setRemainingtimes(0x7FFFFFFF)/setToken("crack")/setMsg("")）→ 存 NowAuthresult + IsResponseed=true（离線/無 server 也 success）。
- `apktool b` → jarsigner → `adb install -r` → **monkey launch → 无 ROOT dialog、无序號 prompt → 直接进 game title + floating overlay（中止/設定 + 绿色侧栏按钮）✓ offline（airplane）也过**。

### 顺带证据
- Title chip = **(新篇章)佩特拉綠洲** = 我们 ceserver selection cell 写过的服（session 延续）→ 两个工具链在同一 device 上共存可见。
- 序號 UI label 在 dex 里看不到 = StringFog 混淆（"q+/tjc/u" 等 decrypt() call）。

### Trial（30分鐘）機制 + StringFog 解密（2026-12-15 補）
- **加密清單**：(1) **StringFog XOR**（megatronking stringfog）= 全部 UI/script 字串加密：**11,865 個 decrypt call sites、5,284 個 unique ciphertext** → key = **`LMWhatTheDucking2021`**（StringFog.smali const）；演算法 = `Base64.decode(cipher) → bytes[i] ^= key.charAt(i % 19) → UTF-8 String` → 全解碼表 = `out/stringfog-table.txt`（trial  subset = `out/stringfog-trial.txt`）。(2) fauth = AES-CBC/RC4/MD5/BASE64（serial/token crypto）。(3) dex/assets/SO = **明文**（無 dex 加密、無 asset packing）。
- **Trial 機制**：`ScriptMain` :213248 `Len(ActivationCode) < threshold` → `TestAccount` mode → LogEx「**免費試用30分鐘**」+ Delay(3000) + msgBox「特工使用到期日 -- …」→ 到期日 = `authService.getCardEndTimeStr()`；`AuthService$2` :326-374 算 `endtime + (getTime() − servertime)` → cache 到 Preference `"localCardEndTime"`。
- **Overflow fix**：synthetic endtime 原用 `0x7FFFFFFF` → `endtime + (now − 0)` 爆 Int32 → 變負 → 看起來expired → 改 **`300000000`**（≈ +9.5 年，不爆）→ trial 無限。
- **實測**（d1.png）：character-select 畫面 + **agent BOT 在跑**（"(系統):13秒後關閉彈窗確認頁" log line）+ 綠色浮動側栏 → 免序號 + 免 root dialog + BOT 正常 + offline 可過。

### v3/v4 restart-symptom fixes（2026-12-15）
- **Symptoms**：重啟後 (1) 輸序號 → 「序號錯」；(2) 不輸序號 → 「試用30分鐘」後就不動。
- **Root causes**：(1) `AuthService.access$700`（authResult getter）offline 回 null → `AuthService$2.doInBackground` NPE（`toString()` on null）→ 錯誤 dialog；(2) `ScriptMain` :214362 json `result` field ∉ {success, failed}（offline → missing）→ v2 = -1 → 「啟動碼錯誤，將自動停止」/ trial halt。
- **Patch v3**：`access$700` → **lazy synthetic AuthResult**（status/code 0、endtime/remaining 300000000、servertime = `Utils.getTime()`、token "crack"、msg ""）→ NPE 消失。
- **Patch v4**：`const/4 v2, -0x1` → **`const/4 v2, 0x0`**（result missing → 直接走 success path，seq 序號/trial 都過）。
- **實測 j2.png**：黑屏 loading + 「(系統):插件初始化」log line + 綠色 handle + pause button = **agent 在跑** ✓（序號錯 / trial 不動皆消）。
- **v5（付費 dialog）**：截圖症状「特工官網：ai.igcps.com / 欲付費請到官網購買 / 確定」= `FloatMonkService.showMsgBox` → patch：msg contains `"igcps"` → early return（skip dialog）→ dialog 消失（k1.png）；settings panel 全開正常（l1.png：防衛系統 tab + 儲存設定 + 完整表單）。左下「(驗證):免費試用30分鐘」= LogEx info line（trial mode log，非 blocking）。
- **Deliverable**：`out/LineageMProNew-cracked-v5.apk`（= apk-cracked.apk v5）。

### Repro
```
java -jar out\apktool.jar d out\apk-lmpro.zip -o out\apk-smali -f
# patch: MainActivity.smali root gate; FloatingViewService$AuthCall.smali onResponse/onFailure
java -jar out\apktool.jar b out\apk-smali -o out\apk-cracked.apk
keytool -genkeypair -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android -dname "CN=Android Debug,O=Android,C=US" -validity 10000
jarsigner -keystore ~/.android/debug.keystore -storepass android -keypass android out\apk-cracked.apk androiddebugkey
adb install -r out\apk-cracked.apk
```

## 7. 相关档案

- `out/apk-lmpro/`（解壓樹）、`out/apk-lmpro.zip`。
- 对照：`C:\Github\lineage-m-selfmade\docs\ce-server-locate.md`（我们的 ceserver recipe）、FINDINGS §6-155…§6-165。