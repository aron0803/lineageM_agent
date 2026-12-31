# lineagem-botv3-crack — 天堂M助手 APK 破解（native crack 全鏈）

> **2026-12-31**：本樹從 standalone repo `github.com/aron0803/lineagem-botv3-crack`（@ `795a961`）完整移入 `android-game-cheat-analysis` repo 根目錄（2026-12-31 再整併到本 repo `C:\Github\lineageM_agent`）；原 `.git` 改名為 `.standalone-git/` 保留 history。腳本內的硬編碼路徑已改指 `C:\Github\lineageM_agent\lineagem-botv3-crack\…`。
> 261230 更新的工作產出（vendor/cracked apk、smali-261230* 樹、`LocalAuthServer.java`、`auth-setup.ps1`、診斷 md）在 [`../heavenm-assistant/`](../heavenm-assistant/)，見 [`../heavenm-assistant/261230-update-localauth.md`](../heavenm-assistant/261230-update-localauth.md)。

**天堂M助手**（com.lineagem.botv3）的逆向 + 破解產物：跑在 LDPlayer/MUMU/夜神 64-bit 模擬器、免序號/免伺服器/免試用限制、掛機链全通的最終版。

## 现行 Shipping

| 產物 | md5 | 说明 |
|---|---|---|
| `天堂M助手_261216_cracked.apk`（= `deploy/天堂M助手_261216_cracked_sd4.apk`） | `A8BDE373FC1D418BD43D82B182877D39` | 261216 tree + 全 crack chain + sd4 gate-bypass + live-modal 16b/17/18；jar verified；30min DEPLOY-GRADE soak ×2 builds |
| `deploy/libplugin64.bin` | `BC0F1CCE69410502598255A916AB0623` | plugin 容器（loader-ks wrap）→ /data/local/tmp + chattr +i |
| `deploy/libload_x64.so` | `971216BB…` | 注入器（zygote maps） |
| `deploy/libAKx64.so` | `DF1743D7…` | AndHook blob |

## Repo 結構

```
README.md              ← 本檔
ANALYSIS-README.md     ← 全分析 workspace 的索引（49+ 份報告目錄）
*.md                   ← 分析报告全數（天堂M助手+1209-報告.md 主報告 + 各 agent 報告 + MANIFEST.md）
使用說明.md            ← 使用者向指南（安裝/重啟/掛機/疑難排解）
REAPPLY_PLAYBOOK.md    ← 改版速查（助手或遊戲更新时怎么重套 crack）
deploy/                ← 部署包（APK + 3 檔 + DEPLOY.md + deploy.ps1 一鍵脚本）
patch_smali*.py        ← smali 補丁脚本（1209 + 261216 + 261230 三樹、idempotent）
transform_261230.py    ← 261230 obfuscation pool 重映射（261216 錨點名 → 261230 名）
patch_run_261230.log   ← 261230 patch 執行 log（36 edits + pass 9a-18）
rebuild_apk*.py        ← APK 重建脚本（ZIP surgery + 簽名前）
crack.keystore         ← 簽名金鑰（alias lineagemcrack）
decoded_strings.*      ← Java 層 XOR-base64 解密字串目錄（3,274 條）
tools/*.jar            ← smali/baksmali/dexlib2/… 重建工具鏈
decrypted/             ← shipping plugin generation（libplugin64_261216_sd4.so/.bin）
native/                ← libload_x64_unwrapped.so + libhelper_261216_v3.so
captured/              ← libAK blob
```

## 部署（其它电脑）

1. 模擬器：雷電 9/14、MUMU 12、夜神 7/9 64-bit；**1280×720@240**；CPU2/RAM4G+；ROOT。
2. 裝 APK → 開助手一次（auto-extract 三檔到 /data/local/tmp）→ **重啟模擬器一次** → 完。
   （或跑 `deploy/deploy.ps1` 一鍵 = 同效果 + verify 段。）
3. 驗證：球黃星 + 運行日誌「切換掛機點」line + 無 SIGSEGV + coords drift。詳見 `使用說明.md`。

## 破解链摘要（十層）

smali 36 edits（gate/nop/probe/version-gate/variant-B）×2 trees → libhelper SHA gate + VM gates（prog5/resume/K7/m7177）→ plugin loader RC4-K2 wrap（off-by-one i-leak 陷阱）→ checker SHA stage-2 → seed/queue + worker-ret → **dispatch signature gates bypass（sd4 = 95B empty response 根因）** → bot 邏輯 gate → freeze detector → live-modal 16b → **pass 17 drop-fix + pass 18 Z-bump**。libplugin64 静态解到 **93-96%**（seg[9] 100% typed）。

全證據鏈：`MANIFEST.md`（全 md5 冻結）+ `天堂M助手+1209-報告.md`（§1-§8）+ 49 份 agent 報告（見 `ANALYSIS-README.md`）。