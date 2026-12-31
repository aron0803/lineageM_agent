# DEPLOY.md — 天堂M助手 cracked APK 部署指南（其它電腦）

**部署包**：`deploy\` 四檔（本目錄）

| 檔 | md5（前 8） | 大小 | 角色 |
|---|---|---|---|
| 天堂M助手_261216_cracked_sd4.apk | `A8BDE373` | 19,418,390 B | **主 APK**（261216 tree + 全 crack chain + sd4 gate-bypass + live-modal 16b + pass 17 drop-fix + **pass 18 Z-bump 已验证**：modal 開著時球 star 可 tap = menu 展开、drops 0、30min DEPLOY-GRADE soak 全軸 YES；jar verified；內部 libplugin64.bin `bc0f1cce` / libhelper `82ecba26`） |
| libplugin64.bin | `BC0F1CCE` | 7,472,064 B | plugin container（loader-ks wrap；= APK asset 同值）→ push 到 `/data/local/tmp/libplugin64.bin` |
| libload_x64.so | `971216BB` | 793,272 B | 注入器（hook loadLibraryExt + slurp/decode .bin）→ `/data/local/tmp/libload_x64.so` |
| libAKx64.so | `DF1743D7` | 176,848 B | AndHook blob → `/data/local/tmp/libAKx64.so` |

## 目標環境需求

- **模擬器**：雷電 9（9.163+，推薦）/ 雷電 14 / MUMU 12 / 夜神 7、9 64 位元；**夜神 12 不可用**；Android 9 x86_64（houdini ARM translation 需要）
- **解析度**：**1280×720 DPI 240**（mo4147 resolution gate 只收 960×540@160 / 1280×720@240 / 1920×1080@320 / 2560×1440@480）
- **多開資源**：CPU 2 核 + RAM 4096M+
- **ROOT**：模擬器設定勾開啟 → 重啟
- **遊戲**：com.gamania.lineagem **1.8.69**（versionCode 869；維修更新版）+  splits（arm64_v8a/hdpi/zh）

## 部署步驟

1. 裝 APK：拖進模擬器窗口 或 `adb install -r -g 天堂M助手_261216_cracked_sd4.apk`；被擋 → 設定>安全>取消驗證應用；防毒誤判 → 關毒再載。
2. `adb shell pm enable com.lineagem.botv3`（LDPlayer 會 re-disable）。
3. Push 三檔到 `/data/local/tmp/`：`libplugin64.bin`、`libload_x64.so`、`libAKx64.so`；然後 `adb shell su -c chattr +i /data/local/tmp/libplugin64.bin`（挡 VM self-dump clobber）。
4. `adb shell settings put global private_dns_mode off`（DoT DNS hang 修）。
5. 開遊戲確認 1.8.69；開助手 → **立即啟動** → su「永遠記住選擇+允許」→ 再立即啟動 → 存取裝置授權+允許 → 再立即啟動 → 管理通話授權+允許 → 浮窗（球）出現。
6. 點球 → **啟動** → 「腳本開始」toast + 黃星 = running；助手自動 drive 遊戲進世界。
7. 驗證碼留空 = 試用 30 分鐘/每天 3 次；卡密 = 外掛驗證碼。

## 部署後驗證清單

- `ps -A | grep lineagem` → botv3 + core + game + child 四进程
- 球 = 黃星（**先关設定面板再確認** — panel 會暗球星）
- 運行日誌（球→設定→使用說明→查看運行日誌；**modal = click-time snapshot，看最新要重開**）→ `[系統] 切換掛機點 …` 行
- `logcat | grep -E 'SIGSEGV|exit'` → 無遊戲 crash（261216 tree = 0 crash 世代）
- `/proc/net/unix | grep lmv3eng` → plugin server listener 在
- 掛機時長 tick + coords drift = 真的在掛機

## 已知注意

- **半自動模式 default = OFF**（official opt-in）→ 掛機 hunt 路徑默认 active； pauses 時才進半自動。
- 提醒 NETWORK_TIMEOUT modal **留著别 tap 確認**（tap → game killProcess ~19s）。
- 球 menu y 每 gen 浮動 → taps 以 dumpsys window frame 為準；running-state 球中心 = dead zone（star tap = x1−15, y0+33）。
- 執行日誌 modal = **live-modal 16b + pass 17 drop-fix + pass 18 Z-bump**（開著即時刷新、cycle/補給 rebuild 不掉 modal、**modal 開著時球 star 也可 tap = menu 展开**、關閉還原 Z = bit-identical）；保存設定關面板掉 modal 后下次 append 自愈。
- 版本號顯示 = 261216；game 再維修更新 → versionName gate 常量需再 patch（目前常量 = 1.8.69）。