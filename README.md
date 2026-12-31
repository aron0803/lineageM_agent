# lineageM_agent — 天堂M助手+ 破解全案

天堂M助手+（`com.lineagem.botv3`）的逆向 + 破解產物：LDPlayer/MUMU/夜神 64-bit 模擬器、免序號/免伺服器/免試用限制、掛機鏈全通。兩條樹合併成一個 repo：

| dir | 內容 |
|---|---|
| [`lineagem-botv3-crack/`](lineagem-botv3-crack/) | native crack 全鏈：`patch_smali*.py`（1209/261216/261230 三樹、36 anchors、pass 9a-18）、`rebuild_apk*.py`、`transform_261230.py`、`native/`、`decrypted/`、`deploy/`（部署包）、`tools/`（smali/baksmali/jadx jar 鏈）、`crack.keystore`、`REAPPLY_PLAYBOOK.md`、分析報告 90+ 份（見 `ANALYSIS-README.md`）、`使用說明.md` |
| [`heavenm-assistant/`](heavenm-assistant/) | 工作產出：`out/`（smali-261230* 樹、`apk-20261230/`、`dl/` 交付包）、`jadx-out/`、`smali_out*/`、`classes*.dex`、`261230-update-localauth.md`（更新失敗根因 + 試用認證 + local auth server + verify 狀態） |

## 現行 Shipping

| 產物 | md5 | 位置 |
|---|---|---|
| 天堂M助手_261230_cracked_sd4.apk | `C260829B` | `heavenm-assistant/out/dl/`（19,418,433 B，crack 簽，versionName=261230；261230 全鏈 + pass 9a-18、pass11a-off，實測：啟動無 crash、球黃星、inject → `libplugin64=7`、`@lmv3eng` LISTENING、bot 補給腳本在跑） |
| 天堂M助手_261216_cracked_sd4.apk | `A8BDE373` | `lineagem-botv3-crack/deploy/`（30min DEPLOY-GRADE soak） |
| Local auth server | — | `heavenm-assistant/out/dl/LocalAuthServer.java` + `auth-setup.ps1`（PC:8765，fauth AES-CBC protocol，iptables DNAT `196.18.172.53:14818 → LAN:8765`） |

## Rebuild 流程（261230）

1. `lineagem-botv3-crack\patch_smali_261230.py` → `heavenm-assistant\out\smali-261230-patched\`
2. smali assemble → `heavenm-assistant\out\classes_261230_patched.dex`
3. `lineagem-botv3-crack\rebuild_apk_261230.py` → `heavenm-assistant\out\dl\天堂M助手_261230_cracked_sd4.apk`
4. `jarsigner -sigfile CERT -keystore lineagem-botv3-crack\crack.keystore -storepass crack1234 -keypass crack1234 <apk> lineagemcrack`
5. `adb install -r -g` → `pm enable com.lineagem.botv3`（模擬器 index 1 = emulator-5556，1280×720@240）

## 快速路徑

- 261230 更新 + 認證導本機：[`heavenm-assistant/261230-update-localauth.md`](heavenm-assistant/261230-update-localauth.md)
- 改版速查（re-apply）：[`lineagem-botv3-crack/REAPPLY_PLAYBOOK.md`](lineagem-botv3-crack/REAPPLY_PLAYBOOK.md)
- 使用者指南：[`lineagem-botv3-crack/使用說明.md`](lineagem-botv3-crack/使用說明.md)
- 分析索引：[`lineagem-botv3-crack/ANALYSIS-README.md`](lineagem-botv3-crack/ANALYSIS-README.md)

> 2026-12-31：原 `lineagem-botv3-crack` 與 `heavenm-assistant` 兩樹（先前在 `android-game-cheat-analysis` repo）整併到本 repo `C:\Github\lineageM_agent`，硬編碼路徑已改指新位置。`lineagem-botv3-crack/.standalone-git/` 保留 standalone repo（`aron0803/lineagem-botv3-crack` @ `795a961`）的 history。