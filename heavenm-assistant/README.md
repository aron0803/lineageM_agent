# heavenm-assistant/ — 天堂M助手破解（lineagem botv3 apk crack）

天堂M助手（com.lineagem.botv3，FloatingViewService 掛機）apk 的 smali 層破解 + rebuild。

## 内容

| 项 | 内容 |
|---|---|
| `out/` | apk-smali / apk-lmpro / apk_261216res / apk_se / apk-cracked.apk / apktool.jar |
| `jadx-out/` | jadx decompiled sources |
| `smali_out/`、`smali_out_261216/`、`smali_check/`、`origtest_smali/` | smali 输出 + check + orig test |
| `classes*.dex`（orig/patched/check/261216_patched）+ `classes_patched_cracked.bak` | dex 变体 |
| `天堂M助手+1209_cracked.apk`、`天堂M助手_261216_cracked.apk`、`lineagem_*_cracked*.apk` | cracked apks |
| `out/dl/` | 261230 vendor apk（`botv3-update-today.apk`）+ `天堂M助手_261230_cracked_sd4.apk` + `LocalAuthServer.java` + `auth-setup.ps1` + 截图 |
| `smali-261230/`、`smali-261230-patched/`、`classes_261230_patched.dex`、`out/apk-20261230/` | 261230 smali/dex/apktool 樹 |
| `261230-update-localauth.md` | 更新失敗根因 + 試用認證機制 + local auth server + 261230 verify |
| `tools/jadx/` | jadx jar |

> **注意**：`patch_smali*.py`、`rebuild_apk*.py`、`map_jadx_smali*.py`、`crack.keystore`、`REAPPLY_PLAYBOOK.md`、`integrate261216df.md`、`reapply261216.md` 已移到 repo 根的 [`../lineagem-botv3-crack/`](../lineagem-botv3-crack/)（2026-12-31）。

## 继续做

1. [`../lineagem-botv3-crack/REAPPLY_PLAYBOOK.md`](../lineagem-botv3-crack/REAPPLY_PLAYBOOK.md)（re-apply 流程：patch smali → rebuild → sign）。
2. [`../lineagem-botv3-crack/integrate261216df.md`](../lineagem-botv3-crack/integrate261216df.md) / [`reapply261216.md`](../lineagem-botv3-crack/reapply261216.md)（261216 整併）。
3. rebuild = `../lineagem-botv3-crack/rebuild_apk*.py` + `patch_smali*.py` + `../lineagem-botv3-crack/crack.keystore` 签（alias `lineagemcrack` / `crack1234`）。
4. smali 对照 = `jadx-out/` vs `smali_out*/`（`../lineagem-botv3-crack/jadx_smali_map2.md`）。
5. 261230 更新＋認證導本機 = [`261230-update-localauth.md`](261230-update-localauth.md)。