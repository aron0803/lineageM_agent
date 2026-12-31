# MANIFEST.md — 天堂M助手+1209 破解專案 凍結產物Manifest

> 產生時間：2026-12-16（Asia/Taipei；docs-sync4 更新 ~14:5x：新增 crash_census/hunt_idle/semi_default/serializer_drop
> 列＋sd/sd2/sd3/sd4 APK/bin 列＋裝置現態；tree_pop/主報告/patch_smali/rebuild_apk_261216 列同步 disk 現值；
> report-final2 refresh ~15:1x：報告 §5.48（serializer-drop complete）/§4.14/§6.1/§8 ＋ README 殘留刷新；
> §0/§1b/§3 列同步 disk 現值＝serializer_drop/semi_default/integrate261216df 落後值一併修正、hunt_idle/crash_census 已核＝現值）。
> docs-sync5 refresh ~18:5x：§3 補入 residual_close/ptr_probe/modal_drop_fix 列（modal_drop_fix §4–§6
> verdict filling 中、列值＝disk 現值）；mini_interp2 列補實算值（residual-close 收口完成）；
> hunt_soak_final/canvas_probe/hunt_accumulate 列補實算值；README 未結事項刷新（libplugin64 CLOSED +
> view-lifecycle residuals R1 pending modal-drop-fix／R2/R3 accepted ＋ b′+ drain moot）＋ README.md 列同步。
> 所有 md5 皆為本機實算（Get-FileHash MD5 / Python hashlib），
> 大小為 bytes。產物索引與結論詳見 [`README.md`](README.md)；主報告＝[`天堂M助手+1209-報告.md`](天堂M助手+1209-報告.md)。
> **Edit-count notation＝36 edits × 2 trees**（1209 ॴ/Խ＋261216 䉗/ढ，同 shape recipe；
> `patch_smali.py`／`patch_smali_261216.py` 各印 `DONE. total edits: 36`＝32 baseline（passes 1–8，
> 含 pass-7 variant-B ×3）+ pass-12 ×4）**+ pass 11a/11b/12/13**（pump fast-true／libhelper v3／
> 㠇㠽 重組 probe／version pair；1209 側另含 9a-9d/heartbeat-wrap marker sections、不計入）
> **+ df (b′)** worker-entry→ret 1-word fix（雙 trees、各 36B diff）**+ b′+ staged**（walker
> drain-on-read、261216、99B diff、激活待 soak queue trend）。
> `smali_out/ॴ/Խ.smali`＝377,189 行（`split('\n')` 基準＝patch_smali.py 行索引基準；`wc -l`＝377,188；pristine `.orig`＝377,103 行）。

## 0. 待產事項（置顶）

| 項目 | 狀態 |
|---|---|
| [`pump_fix.md`](pump_fix.md)（patch #35：bot-side @lmv3eng pump thread spawn/inline dial + 3.5min exit-173 判定） | **已產出（§0–§4 完整，19,994 B，見 §3 表）**——pass 11a（smali 㳪 fast-true）+ pass 11b（libhelper p5keyed_v3）皆已在現行 shipping build；[`hunt_lines.md`](hunt_lines.md) 判定「pump thread never starts」→ pump_fix §1 實為 thread 有 birth、被 gate (a) sendAuthSync block + gate (b) resume-verdict exit-173 殺；payoff 定案＝run-3 lmv3eng 33/60s @1.044–1.053s from pump tid + 6m50s no-173（報告 §5.33；run-4 已證 pump thread 活＝run→䊋→ఓ→㝨 sleep 舊 bot 形狀）。**殘留**＝tree population → **已解**（tp2/tp3 + **re-seed live in-world 實測**＝nested[0] pointer 振盪/count stable，[`hunt_world.md`](hunt_world.md) §3b）；下一殘留＝cmd-101 response content（見下列） |
| [`drain_fix.md`](drain_fix.md)＋[`integrate261216df.md`](integrate261216df.md)（**final**）＋[`serializer_drop.md`](serializer_drop.md)（cmd-101 95B empty response 血統 → gate bypass） | **serializer-drop 收斂：sd4 payoff 完成**——(b′) worker-ret 1-word fix（雙 trees）＋ off-by-one RC4 wrap discovery（i-leak＝load matrix 真因）→ corrected df_ks＋df APK `79B67E0A…`；census B 8/8＋integrate §5：**tree seeded on B**（COUNT=1＋populated RootNode ×~20 probes/2 gens）但 **wire 恒 95B**（57×+57×）→ serializer_drop probe = **sent 49B fail-form** `{"message":"Signature failed.","status":"failed"}`（w19=0 全 poll → fail blocks → walker never runs）→ gate-bypass sd2 `6305105b…` → sd3 → **sd4 `2b4bc978…`＝現行 installed**（三個 1-word bypass；device 實測 14:47）→ **POPULATED wire（1675/14621/3849/1377B '[{"child'）＋ first hunt line `[14:55:13][系統] 切換掛機點 乾枯的不毛之地` ＋ 卡死 0 ＋ 5-min soak COUNT=1 stable**（serializer_drop §6；報告 §5.48）；count=1 flat = worker-ret drain alternation（populated↔drained-empty）非 stall；卡死 spam＝同根已消；hunting lines → [`hunt_idle.md`](hunt_idle.md)（H3 primary → H4 branch + feed compose）；**殘留＝run-log canvas FROZEN @ [14:55:27] across t0..t300（writer/canvas stall、hunt-soak-final close+reopen = decider）＋ hunt-line 累積 pending ＋ (b′+) drain 激活待 soak** |
| 6 個未補丁 㪕 walk site（㛩/㠇/㠽/㱚/㖖異源/䊋） | **Resolved**——[`sites6_analysis.md`](sites6_analysis.md) §5 verdict：246397 㛩 **NO**（gate 在兄弟臂＋Boolean key＋live-read 偽陽性）／254212 㠇 **YES（重組）**／257878 㠽 **YES（重組）**／221528 㖖 **NO**（unneeded：內嵌 base64、無 map get）／370076 䊋 **NO**（unneeded：gate×2 保非 null）／281721 㱚 **done**（pass 7 variant-B）；㠇/㠽＝pass-12 ×4 edits → 36-edit build，device ×4 runs 零 VerifyError/零 FATAL（§6.1） |

**PASS12 A/B switch**（附註）：`patch_smali.py` `PASS12_ON = os.environ.get('PASS12', '1') != '0'`——
`PASS12=0` → pre-pass-12 sibling build（㠇/㠽 gates 不 probe），供 device A/B attribution
（sites6 §6.1：exit-173 loop 屬 STALE game/core state + 舊 tap flow，非 pass 12 本身）；預設 `PASS12=1`＝shipping build。

**Shipping build family（1209）＝p5keyed_v3 libhelper + plugin df (b′)**：installed/产出 APK 的
`lib/x86_64/libhelper.so` md5 `e15996083802d5fb020acfbb7e6252e9` = `native/lib_x86_64_libhelper_p5keyed_v3.so`
（pass 11b：file 0x42bbe9 `jne 0x43bc4a`→`90 90` nop + K7' := sha256(seg1‖seg4(keyskip)‖TBL) recompute
@0x6E70C8，[`pump_fix.md`](pump_fix.md) §2.2；supersede 前世代 p5keyed `bf026496296d8f5479ddbe309c96105b`＝
[`ball_overlay.md`](ball_overlay.md) §fix 表 (B) + [`bot173.md`](bot173.md)）；`assets/libplugin64.bin` md5
`c3a45be0fb75466600ddae7bfa5b70ef` = `decrypted/libplugin64_df.bin`（**(b′) worker-entry→ret @0x2d86e8 +
key @0x6EBE50 recompute**，[`drain_fix.md`](drain_fix.md) §4；`rebuild_apk.py` NEW_PLUGIN →
`decrypted/libplugin64_patched.bin` 現指向 df.bin）。**注意**：df.bin = i-leak wrap——loader 下 decode 成
non-ELF garbage（load matrix 0/≥6 gens 真因）；corrected loader-ks wrap = `decrypted/libplugin64_df_ks.bin`
`c8f57b254592ce172276a9dd04ae0b3a`（wrap-control experiment 用，[`integrate261216df.md`](integrate261216df.md) §2）。
Rollback 鏈：tp3 = `decrypted/libplugin64_patched_tp3.bin` `396137166a89804fdef4b76dd90bb2f7`（loader-ks wrap of
tp2 cave；hunt_world 世代）→ v6 fallback = `decrypted/libplugin64_patched_v6.bin` `120f7efcb49f1b38e37bed8c1e145e43`
（32-byte key patch @0x6EBE50，[`checker_neutral.md`](checker_neutral.md)）。
**Shipping build family（261216）＝libhelper_261216_v3 + plugin sd4（first-gate bypass）+ live-modal pass 16b**：`lib/x86_64/libhelper.so` md5
`82ecba267a6fc804289a20e0d7151714` = `native/lib_x86_64_libhelper_261216_v3.so`（rec261/rec982 cond bytes +
resume-gate jne→nop @0x42bb89 + K7' re-fold @0x6e7068，sha256 `77361974…` → pass 14，[`reapply261216.md`](reapply261216.md) §3）；
df APK asset = `decrypted/libplugin64_261216_df_ks.bin` `2f86fe33b4782952ca7f8d37a6cff8e9`（loader-ks wrap of
worker-ret @0x2d86f8 + key @0x6EC010）；tp3 build asset = `libplugin64_261216_tp3.bin` `f9ce0d4a…`（census B canonical）。
`lib/arm64-v8a/libhelper.so` 各 tree 兩 APK 相同（未補丁，測試機為 x86_64；1209 = `ca9ac088…`、261216 = `287a4279…`）。

## 1. 破解產物 APK（installed-build identity）

**[`天堂M助手+1209_cracked.apk`](天堂M助手+1209_cracked.apk)** — 19,419,925 bytes — md5 `f13346927cc1744db1de2e3a2d4e9dcd`
**＝df build（installed）**：36-edit build + pass 11a/11b + **plugin df（(b′) worker-ret、i-leak wrap）**
（[`drain_fix.md`](drain_fix.md) §4：rebuild → jar verified → `install -r -g` Success；corrected loader-ks wrap
= `libplugin64_df_ks.bin` `c8f57b25…` 待 wrap-control experiment）；前一世代 md5
`bf75cd042fb62bba471774ea554b0493` 19,419,935 B＝tp2 era、`75bcddfb4e6435ac6f0a988875f890d1` 19,419,936 B＝v6 era。
1,242 ZIP entries；v1 重簽（`crack.keystore`，alias `lineagemcrack`）。內部關鍵項目：

| APK 內路徑 | bytes | md5 | 身份 |
|---|---|---|---|
| `classes.dex` | 5,814,364 | `78ca2c30626464af2e4b72c01b1c8d49` | = workspace `classes_patched.dex` 現值（逐字節相同；前世代 `6d3d2bff…`/5,814,368 B 已被 df rebuild 世代覆寫） |
| `assets/libplugin64.bin` | 7,472,064 | `c3a45be0fb75466600ddae7bfa5b70ef` | = `decrypted/libplugin64_df.bin`（(b′) worker-ret @0x2d86e8 + key @0x6EBE50；**i-leak wrap**——corrected loader-ks = `df_ks` `c8f57b25…`；tp3 rollback = `patched_tp3.bin` `39613716…`） |
| `lib/x86_64/libhelper.so` | 9,159,616 | `e15996083802d5fb020acfbb7e6252e9` | = `native/lib_x86_64_libhelper_p5keyed_v3.so`（pass 11b shipping：resume-gate nop + K7' re-key） |
| `lib/arm64-v8a/libhelper.so` | 5,833,664 | `ca9ac0884e71f6450ad043b5aa77164f` | 與原 APK 相同（未補丁） |
| `META-INF/CERT.RSA` | 1,466 | `3675cf29c5023e6e2540b3cae5c7c366` | jarsigner v1 簽名 |
| `META-INF/CERT.SF` | 121,142 | `e3aef6a3b4e1895106a2c99ea6d4d576` | jarsigner v1 簽名 |
| `META-INF/MANIFEST.MF` | 120,980 | `2fdca7c05ec2e592fef31689c6f92b80` | jarsigner v1 簽名 |
| `AndroidManifest.xml` | 6,400 | `d0d4efdb629a847667208237063685df` | 與原 APK 相同（未動） |

簽名備註：原 APK **無任何 META-INF 簽名區塊**（46 個 META-INF 項目全為 version/metadata）→ 與 cracked 簽名不同，
安裝前需先 uninstall 舊版（README 產物索引已註記）。

## 1b. 261216 APK family（reapply261216 ＋ integrate261216df）

| APK | bytes | md5 | 身份 |
|---|---|---|---|
| [`lineagem_botv3_261216_cracked.apk`](lineagem_botv3_261216_cracked.apk) | 19,417,891 | `07325b14436f4c6e95aa3c00e89d0015` | **reapply build（tp3 plugin `f9ce0d4a…`）＝census 前替代世代**（installed 10:32→11:5x；census B canonical＝df APK 下列，[`crash_census.md`](crash_census.md) §1 B-substitution）；in-world 風木村莊（1.8.69、無 NETWORK_TIMEOUT stall），[`reapply261216.md`](reapply261216.md) |
| [`lineagem_botv3_261216_cracked_df.apk`](lineagem_botv3_261216_cracked_df.apk) | 19,417,896 | `79b67e0a0d176ff7d7af839f4a090cde` | **df integration deliverable**（`ID_DF_WRAP=1`；asset = `261216_df_ks` `2f86fe33…` loader-ks wrap）；entry-diff vs tp3 APK＝asset + META-INF ×3 only；jar verified，[`integrate261216df.md`](integrate261216df.md) §4 |
| [`lineagem_botv3_261216_cracked_sd.apk`](lineagem_botv3_261216_cracked_sd.apk) | 19,417,892 | `14ec517df291df5ddf41faba0f58cfc5` | serializer-drop **probe build**（cave @0x47BABC 記錄 sent string tag/len/first-8 → envelope+0x48/0x50/0x58）；v1 cave crash-loop → **v2 inline-safe（csel）rebuild＝disk 現值**（v1 世代 md5 `EE5830EA…` 已被覆寫）；asset = `sd.bin` `39edee13…`；[`serializer_drop.md`](serializer_drop.md) §3/§3.2 |
| [`lineagem_botv3_261216_cracked_sd2.apk`](lineagem_botv3_261216_cracked_sd2.apk) | 19,417,895 | `6305105bd76d8c83833e149c96efda84` | **gate-bypass fix build**（probe cave ＋ gate @0x29D810 `tbz w19→b` ＋ key re-fold ＋ ks wrap；101B diff vs df.so）；asset = `sd2.bin` `6f14d77e…`；sd2 probe verdict = 仍 49B → signature gate 非 taken path（winner = fail2 "connection closed"）；serializer_drop §5.2/§5.3 |
| [`lineagem_botv3_261216_cracked_sd3.apk`](lineagem_botv3_261216_cracked_sd3.apk) | 19,417,894 | `8c2908aa85a5c58bf4a2803931557c0e` | **type-check bypass**（@0x29D0E4 `b fail2→b 0x29d104`）＋ probe v3（bytes8–15 判別器）；sd3 probe verdict = message "Signature failed." → **first gate** 存在 @0x29d6e0；asset = `sd3.bin` `d0c08a2a…`；serializer_drop §5.3 |
| [`lineagem_botv3_261216_cracked_sd4.apk`](lineagem_botv3_261216_cracked_sd4.apk) | 19,418,390 | `A8BDE373FC1D418BD43D82B182877D39` | **first-gate bypass＋live-modal 16b＋pass 17 drop-fix＋pass 18 Z-bump＝現行 installed/shipping APK**（disk 現值；pre-pass18 世代 `DFF8BF08…` 19,418,382 B 已覆寫；installed 20:06、versionName 261216）；asset = `sd4.bin` `bc0f1cce…`（＝/data/local/tmp 現值、chattr +i）；**§6 payoff 完成＋R1/R3 CLOSED（drops 0 ×47+×41、star reachable while modal open）**；r3_star_fix.md ＋ modal_drop_fix.md ＋ modal_live.md；serializer_drop §5.4/§6 |
| [`天堂M助手_261216_cracked.apk`](天堂M助手_261216_cracked.apk) | 19,418,390 | `A8BDE373FC1D418BD43D82B182877D39` | **root deliverable 同值拷贝**（jar verified；= deploy\天堂M助手_261216_cracked_sd4.apk；部署 = deploy\DEPLOY.md + deploy.ps1） |
| [`downloads/lineagem_botv3_261216.apk`](downloads/lineagem_botv3_261216.apk) | 19,113,148 | `ae6f787f05577b319250f6c48ac90960` | ORIGINAL v261216 source（versionName 261216；splash stamp 20261216093302；game title 1.8.69） |

cracked/df/sd/sd2/sd3/sd4 六顆 261216 APK 各 1,242 entries（zipfile 實測）；內部關鍵項目（六顆相同、除 asset 外）：`classes.dex`
5,813,840 B = `a7fa325a8073d380e33bd8e8028b5d21`（= workspace `classes_261216_patched.dex`）；
`lib/x86_64/libhelper.so` 9,159,616 B = `82ecba267a6fc804289a20e0d7151714`（= `native/lib_x86_64_libhelper_261216_v3.so`）；
`lib/arm64-v8a/libhelper.so` 5,833,664 B = `287a4279126513c6ac8aa7f8dfb777ac`（未補丁）；
`assets/libplugin64.bin`＝tp3 `f9ce0d4a…`（cracked）／`2f86fe33…`（cracked_df）／`39edee13…`（sd）／`6f14d77e…`（sd2）／`d0c08a2a…`（sd3）／`bc0f1cce…`（sd4＝現行 installed）。

## 2. 其他二進位／dex／原生產物

| 檔案 | bytes | md5 | 一行身份 |
|---|---|---|---|
| `classes_patched.dex` | 5,814,364 | `78ca2c30626464af2e4b72c01b1c8d49` | smali assemble 產物＝cracked APK 內 classes.dex（df rebuild 世代現值；前世代 `6d3d2bff…`/5,814,368 B；baksmali/smali round-trip 5.8MB 固有膨脹） |
| `classes.dex` | 3,345,332 | `5f58a6ff6c147ba5a167141aea2e5f94` | 原 APK classes.dex 解包（baksmali 輸入） |
| `classes_orig.dex` | 5,813,688 | `82413ee9434e4b920f8199f07865ef51` | 未補丁 smali round-trip baseline（無 patch） |
| `classes_check.dex` | 5,813,956 | `6dd5e7841972543739d1ada51ee8f4ac` | 中間驗證 dex（probe site 驗證輪） |
| `decrypted/libplugin64.so` | 7,472,064 | `9c6089833d6f71d56f992e42004eb0b3` | RC4-K1 解密後原始 ELF（pre-任何 patch） |
| `decrypted/libplugin64_pre33.so` | 7,472,064 | `74665eea2536f354deb8ee08b3942e5d` | patch #33 lazy-seed trampoline 前快照 |
| `decrypted/libplugin64_v5b.so` | 7,472,128 | `fcb63ae30219c775b4d5dbe32d24b8c9` | v5b（+64B cave/trampoline 版；dlopen flaky 1/10 世代） |
| `decrypted/libplugin64_v5b.bin` | 7,472,128 | `ed48ad08448ad5c2dea8ec2527fb78b8` | v5b 同內容 raw bin |
| `decrypted/libplugin64_v6.so` | 7,472,064 | `69e2379d21352e0fb41a42a807f22810` | v6＝v5b 基底 + 32-byte key patch @0x6EBE50（checker_neutral） |
| `decrypted/libplugin64_v6.bin` | 7,472,064 | `120f7efcb49f1b38e37bed8c1e145e43` | v6 raw bin（tree-pop 前 shipping；現由 tp2 supersede、保留 fallback） |
| `decrypted/libplugin64_tp2.so` | 7,472,064 | `67301371365c3fc817a061e8e5f5a78a` | tp2 ELF（前 shipping 世代）＝v6 + cave node-source off-by-one 修復（6 words @0x47bad4..0x47bae8、scene-root `[B+0x654aa0]`）+ stage-2 key `20ea2c67…bef6ec`（[`tree_pop.md`](tree_pop.md) §2）；＝df word-patch 的 source of truth（[`drain_fix.md`](drain_fix.md) §4） |
| `decrypted/libplugin64_tp2.bin` | 7,472,064 | `a87b1930d57888faa3d3b2d10cb906ee` | tp2 raw bin（**i-leak wrap**；前 shipping 世代；`patched.bin` 現值＝df.bin、tp3 rollback＝`patched_tp3.bin` `39613716…`） |
| `decrypted/libplugin64_patched_v6.bin` | 7,472,064 | `120f7efcb49f1b38e37bed8c1e145e43` | v6 fallback（tree-pop 前 shipping） |
| `decrypted/libplugin64_patched_tp3.bin` | 7,472,064 | `396137166a89804fdef4b76dd90bb2f7` | tp3 rollback copy（tp2 cave 之 loader-ks wrap；hunt_world 世代 shipped asset） |
| `decrypted/libplugin64_patched.bin` | 7,472,064 | `c3a45be0fb75466600ddae7bfa5b70ef` | APK asset source＝`libplugin64_df.bin`（(b′) worker-ret；i-leak wrap；installed APK `F1334692…` 內即此值） |
| `decrypted/libplugin64_df.so` / `.bin` | 7,472,064 | `25e1da859d75d48a7379874d8e16709e` / `c3a45be0fb75466600ddae7bfa5b70ef` | 1209 (b′) fix：worker-entry→ret @0x2d86e8 + key @0x6EBE50 recompute（36B diff；[`drain_fix.md`](drain_fix.md) §6） |
| `decrypted/libplugin64_df_ks.bin` | 7,472,064 | `c8f57b254592ce172276a9dd04ae0b3a` | 1209-df **loader-ks wrap**（wrap-control experiment；off-by-one discovery 修正體，[`integrate261216df.md`](integrate261216df.md) §8） |
| `decrypted/libplugin64_261216.so` | 7,472,064 | `52ac80c4cea735d245cdc5eacd368b47` | 261216 原 asset ⊕ loader-ks = unwrapped ELF（pre-任何 patch；不同 build＝978,895 diff B vs tp2） |
| `decrypted/libplugin64_261216_tp3.so` / `.bin` | 7,472,064 | `248d8c5f886b6679a86d9e3d55b05803` / `f9ce0d4a995ea7fec83ee22f3cc5c34d` | 261216 tp3（trampoline 0x29eefc/cave 0x47babc/seedNode 0x2c77b0 全 site shape 重推導 + stage-2 key @0x6EC010；[`reapply261216.md`](reapply261216.md) §4） |
| `decrypted/libplugin64_261216_df.so` / `.bin` | 7,472,064 | `964f86df541773ec45715b1945fd76bc` / `b8d1546e034ac8ed728c9e0fe26722c4` | 261216 (b′) staged：worker-ret @0x2d86f8 + key @0x6EC010（36B diff）；.bin = i-leak wrap（shipping 已 supersede） |
| `decrypted/libplugin64_261216_df_ks.bin` | 7,472,064 | `2f86fe33b4782952ca7f8d37a6cff8e9` | **261216 df loader-ks wrap＝shipping candidate**（df APK asset + device push；rc4-loader round-trip ✓） |
| `decrypted/libplugin64_261216_drain.so` / `.bin` | 7,472,064 | `d08e76e6bb255e06a124370d57c9583c` / `8b00f8a7385dfd9a475a81315aa97b98` | (b′+) walker drain-on-read follow-up（**staged**；walker tail @0x2A2FB0→bl cave @0x47BABC + 16-instr cave + key re-fold；99B diff vs df.so；激活＝soak queue-count trend） |
| `decrypted/libplugin64_261216_sd.so` / `.bin` | 7,472,064 | `0c1307b108a64c0186a999d53b94f0c9` / `39edee13727ec7269565c2ff42e85be6` | serializer-drop probe build v2（inline-safe cave @0x47BABC；v1 = `228a1a19…`/`4974d100…` crash-loop 世代）；[`serializer_drop.md`](serializer_drop.md) §3.2 |
| `decrypted/libplugin64_261216_sd2.so` / `.bin` | 7,472,064 | `2f54db1b9a4c88884dc546c7092e7f2e` / `6f14d77e4acbeaa86e601de8fcfc8158` | gate-bypass fix（probe cave ＋ gate @0x29D810；101B diff vs df.so）；serializer_drop §5.2 |
| `decrypted/libplugin64_261216_sd3.so` / `.bin` | 7,472,064 | `c12a4760e288319e4a2f03239afefab5` / `d0c08a2a23492b94e921f141669c7cf6` | type-check bypass ＋ probe v3（102B diff）；serializer_drop §5.3 |
| `decrypted/libplugin64_261216_sd4.so` / `.bin` | 7,472,064 | `9830329f7ce9ad8443a9b886425fd131` / `bc0f1cce69410502598255a916ab0623` | **first-gate bypass＝the fix that fires**（103B diff）；sd4.bin = /data/local/tmp 現值（14:47 push）；serializer_drop §5.4 |
| `native/lib_x86_64_libhelper.so` | 9,159,616 | `bed9ef2d9c886e0451962fd44428d7eb` | 原 APK libhelper（x86_64）解包＝SHA-256 integrity 門禁原版 |
| `native/lib_x86_64_libhelper_p5patched.so` | 9,159,616 | `ebd00050238d74395bcd50d6f382843f` | p5 2-byte gate pair fix（prog5_patch 世代） |
| `native/lib_x86_64_libhelper_p5patched_v2.so` | 9,159,616 | `a2d6eaa4e4f20042bc2d2f53efb48a86` | v2＝checker compare nop bypass（ball_overlay fix (A)） |
| `native/lib_x86_64_libhelper_p5keyed.so` | 9,159,616 | `bf026496296d8f5479ddbe309c96105b` | p5keyed＝key @0x6E70C8 recompute（fix (B)；前 shipping 世代，現由 v3 supersede） |
| `native/lib_x86_64_libhelper_p5keyed_v3.so` | 9,159,616 | `e15996083802d5fb020acfbb7e6252e9` | **p5keyed_v3 shipping**＝pass 11b：0x42bbe9 jne→nop + K7' recompute @0x6E70C8（[`pump_fix.md`](pump_fix.md) §2.2；cracked APK 內即此檔） |
| `native/assets_libplugin64.bin` | 7,472,064 | `46bea8998738ad6ef7ac0c3869947249` | 原 assets raw container（= 5558 /data/local/tmp 現存檔；RC4 解密前） |
| `native/assets_inject64.bin` | 14,136 | `729f8de3750e0d77d87ad3253057f67b` | LIBINJECT 注入器（RC4-K1 ELF） |
| `native/assets_inject12.bin` | 215,640 | `22bfec9cfb97ef4d18d2d72102e5af6e` | RevenyInjector（RC4-K1 ELF） |
| `native/assets_inject12a.bin` | 494,800 | `2dc8870a5337a6a3262fac00b72a3b35` | AndKittyInjector（RC4-K1 ELF） |
| `native/assets_libload_x64.bin` | 793,272 | `3f44381eee60ea5dcf46839eca6187c7` | libload 載入器 raw container（x86_64） |
| `native/assets_libload_arm64.bin` | 969,496 | `abc5281e0ed90250c4e61c9933587518` | libload 載入器 raw container（arm64） |
| `native/libload_x64_unwrapped.so` | 793,272 | `971216bbaaf7cb1ff1879860b4bd4d4a` | unwrapped ELF＝5556 /data/local/tmp `libload_x64.so`（hunt 用推送體） |
| `天堂M助手+1209.apk`（**原檔**，在 `%USERPROFILE%\Downloads\`，非 workspace） | 19,115,536 | `c6aac20922a6130e6b1034e7dd002ba0` | ORIGINAL v261209（1,239 entries；classes.dex `5f58a6ff…`、assets/libplugin64.bin `46bea899…`、x86_64 libhelper `bed9ef2d…`、arm64 libhelper `ca9ac088…`） |
| `crack.keystore` | 2,726 | `321976b6e6491d7b4e47eee067768d12` | v1 簽名金鑰（alias `lineagemcrack`、storepass/keypass `crack1234`） |
| `patch_smali.py` | 47,639 | `8c92ea3b35c7058526c195ca15eaae9e` | 補丁腳本（可重跑：還原 `.orig` → 全額外套用；印 `DONE. total edits: 36`；`PASS12=0` env → A/B sibling build） |
| `rebuild_apk.py` | 3,902 | `afa68850a70f83c879b715bce1a2f693` | APK 重建（ZIP surgery：保留原資源位元組、換入新 dex、stored 4-byte 對齊；`NEW_LIBHELPER` → p5keyed_v3；`NEW_PLUGIN` → `libplugin64_patched.bin` 現＝df.bin） |
| `classes_261216_patched.dex` | 5,813,840 | `a7fa325a8073d380e33bd8e8028b5d21` | 261216 dex＝兩顆 261216 cracked APK 內 classes.dex（36-edit shape port；`smali a smali_out_261216`） |
| `native/lib_x86_64_libhelper_261216_v3.so` | 9,159,616 | `82ecba267a6fc804289a20e0d7151714` | 261216 libhelper v3（rec261/rec982 cond bytes + resume-gate jne→nop @0x42bb89 + K7' re-fold @0x6e7068；sha256 `77361974…` → pass 14，[`reapply261216.md`](reapply261216.md) §3） |
| `patch_smali_261216.py` | 58,443 | `04173459d24d58282771b3f81399b28b` | 261216 補丁腳本（shape re-anchor；36 edits 同 1209；`.orig` 自建/還原＝idempotent；PYTHONIOENCODING=utf-8 必要） |
| `rebuild_apk_261216.py` | 6,262 | `d3a1e481901edfb52f93d5118f6155ae` | 261216 APK 重建（+ `ID_DF_WRAP=1` switch → `lineagem_botv3_261216_cracked_df.apk`；+ `ID_SD2/SD3/SD4_WRAP=1` → sd2/sd3/sd4 APK，serializer_drop §5） |

## 3. 報告檔（*.md deliverable md5 表）

| 檔案 | bytes | md5 |
|---|---|---|
| `天堂M助手+1209-報告.md`（主報告） | 115,669 | `c1fa71c76ec0428a012c390f739bc441` |
| `README.md`（全索引；docs-sync5 刷新：residual_close/ptr_probe/modal_drop_fix 列 + 未結事項刷新 + gotchas batch 4） | 39,865 | `3a5855f9197fb1191e7b11720b0f3c43` |
| `native_analysis.md` | 17,823 | `6f21b69e400427a3d099ffc135f10c2c` |
| `plugin_analysis.md` | 27,173 | `b702332c7bc41a564279d2cf9b72929e` |
| `plugin_init_analysis.md` | 36,172 | `8512dab02398e568c5e76216e810f7ba` |
| `botloop_analysis.md` | 35,621 | `f6242fb0ca89e620171400bf70959b74` |
| `c0755_feed.md` | 20,117 | `39b1e1cfe98381d7be93950b374941c7` |
| `string_audit.md` | 15,477 | `3d6658a77aeae6284654bb0bda692958` |
| `jadx_smali_map.md` | 13,888 | `c8963d5c4dc952af36e9922786ecb141` |
| `jadx_smali_map2.md` | 1,166,550 | `982abf99f4b4cf08472c49639f2ffc8c` |
| `ollvm_unflatten.md` | 23,904 | `94e6b53f49e78fbadc0c2477e32fe764` |
| `seg9_vm_analysis.md` | 26,321 | `196006a623e7060c3f4261cc78b791e3` |
| `seg9_handlers.md` | 25,940 | `8e717c1a4389c830024d2467e773c465` |
| `libload_analysis.md` | 33,219 | `50c1dabb8e4a4643e4e41b30a3d19993` |
| `native_auth_analysis.md` | 24,193 | `88b65205132d9c2ebafd19d4ac29121d` |
| `snr_analysis.md` | 33,728 | `033f7983ef4b61511d025b5a96daaa9e` |
| `inject_analysis.md` | 31,135 | `a11cebcaf8fcc4aebba8d99b99082447` |
| `libengine_analysis.md` | 24,575 | `6602b69551f15921f707b07afe246239` |
| `prefs_trial_analysis.md` | 22,339 | `c88579e2ede104496341b6e7771ef770` |
| `plugin_strings_full.md` | 17,014 | `2e3856e043e9e63f04b12e2fad383d50` |
| `trial_baseline.md` | 13,111 | `a79666e00c2050ef01cfbfbf30a065c3` |
| `gate_hunt.md` | 17,331 | `d5521f6a962cc828de609a53993fae58` |
| `variantb_report.md` | 9,024 | `31527911704d38a0ea2f75aa1689fa68` |
| `m4402fix_report.md` | 10,593 | `3b7b259ad57a66db507de505c416365c` |
| `tree_probe.md` | 32,305 | `ba52a9d2df55f0f27dede37a03137ec8` |
| `prog5_bail.md` | 19,907 | `5386daa39619badbb1b263452e3fceac` |
| `prog5_patch.md` | 12,517 | `7455a09d99e9202cec4417527f1890e8` |
| `plugin_seed_report.md` | 9,056 | `76dc7e7737e18973b16f203d091ecadb` |
| `text_sens.md` | 22,319 | `4af4126084cad8aeb164bb7422aaa509` |
| `hunt_final.md` | 21,408 | `57ebd646e49db5940952120c372a6ae0` |
| `hunt_soak2.md` | 15,938 | `f5ad3e5f959781b4a7b7f4bde4a5d4ee` |
| `checker_neutral.md` | 23,380 | `57f0e5ccc3df6824a80f29048e81ac6e` |
| `ball_overlay.md` | 12,108 | `dc4075fac5b2592babdc9a64ed239e23` |
| `bot173.md` | 15,271 | `86930a59789f02542eb9f4b9f2aed995` |
| `hunt_lines.md` | 12,171 | `165dc6313302957f5868086dd3fa0141` |
| `sites6_analysis.md`（residual 㪕 sites verdict + pass 12） | 17,741 | `049c7c81ec853af794bc06641113e597` |
| `pump_fix.md`（patch #35：pump gate + resume-verdict gate） | 19,994 | `1f1be3e73140f7d3e6fdf3b6fa9502de` |
| `tree_pop.md`（tree-pop agent：scene-root `[B+0x654aa0]` + cave off-by-one → patch #tp2） | 24,243 | `aa2a62c415e7c28b989e515f5000bbbd` |
| `soak_master.md`（definitive 15-min soak（tp2 build）：pump re-confirmed 29/30s ＋ pid-lifetimes census） | 16,447 | `63c74cd24f24162334e06c114f25e5f7` |
| `bin_race.md`（libplugin64.bin self-dump vs load-source race：10-launch census 10/10 LOADED、writer dormant） | 22,792 | `d9af87ee5490d6af56169e9d0521950f` |
| `hunt_world.md`（tp3 in-world payoff trio：re-seed liveness ＋ 95B payload 首測 ＋ widget 純黑 parity） | 19,927 | `cdb53ae063815a9ac271f8cc49d59f62` |
| `reapply261216.md`（1209 全 crack port 到 261216：36 edits shape re-anchor ＋ in-world 風木村莊） | 13,072 | `3955816186187b3136150e7eb2f24bf5` |
| `drain_fix.md`（cmd-101 95B double-failure 根因 ＋ (b′) worker-ret 1-word fix） | 23,127 | `ca4fe9331af77f164b258ef212ba9229` |
| `integrate261216df.md`（off-by-one RC4 wrap discovery ＋ df 整合 ＋ (b′+) staged ＋ device phase；**final**——tree seeded on B ＋ wire 95B serializer residual ＋ drain 未激活；§0 item 7 merge ＋ §7 duplicate pointer warts 修） | 21,945 | `553d089a6541be59a0937e944c40da1c` |
| `crash_census.md`（1209 vs 261216 A/B crash census：crash 8/8 vs 0/8 ＋ residency 3/8 vs 8/8 → 使用者假設 SUPPORTED） | 17,377 | `e5156f07927e3df6c5c9f30702ee8cd0` |
| `hunt_idle.md`（running-idle：H1/H2 refuted ＋ H4 saved-pref artifact ＋ H3 primary） | 17,525 | `6c7b6945ecddd7e2a8ed2312da738fa4` |
| `semi_default.md`（半自動 code default FALSE → document no-patch ＋ §6 PAYOFF MOMENT census：HUNT=1/卡死 0） | 14,787 | `7e46edebb832e86949a1af4a6a98ca3c` |
| `serializer_drop.md`（95B fail-form root ＋ gate-bypass sd→sd4 fix builds ＋ payoff：populated wire + first hunt line + 卡死 0 + soak stable） | 15,998 | `845cc5c0d6b2c1e03a1f084b935a2486` |
| `modal_live.md`（live-modal hook v1 thread bug → v1b UI-post fix；29→50 行 live + cycle watch 50→55 + 0 crash；deploy 定版 D0DB6244） | 16,776 | `8D7F006CCCF62E716C7536D58315829D` |
| `hunt_soak_final.md`（15-min 累積 soak + frozen-canvas decider：PARTIAL unfreeze feed-YES/accum-NO/movement-YES） | 18,197 | `7023c9aeba66a96747d7d4f6db5d5bfc` |
| `canvas_probe.md`（modal = plain EditText click-time snapshot by design；forced transition ⇒ EVENT-QUIET） | 11,026 | `89c8577fbfbff296270625c1aa18fa07` |
| `hunt_accumulate.md`（writer-stall vs event-quiet discriminator：EVENT-QUIET + accumulation at transition granularity；FULL unfreeze holds） | 18,635 | `e383bdafc73443d57c9bc1c253983865` |
| `soak_final30.md`（deployed D0DB6244  definitively 30-min soak：bot 4104 single pid ×8 marks monotonic、SIGSEGV/exit173 0、dropbox Δ0、populated wire U2rf95=0 ×8、census 99→259 HUNT 2→7 at transitions、live-modal +51 open-window + fresh==canvas、MemAvail dip-recover、movement 64% px、**DEPLOY-GRADE**） | 21,493 | `416B074084F76878E6DAB77836E8CAD0` |
| `mini_interp2.md`（windows dissolved + ~98 records 全解（CSEL/flag/two-tier fog）+ blr 3 chains × 2 arms + seg[9] 100% typed + library 93-96% + sd4 +0x1C4 transfer） | 26,213 | `9c5a9f25f06be2b9be2df9a3420c4a1b` |
| `residual_close.md`（libplugin64 六項殘余收口：yield-N 双法驗證 1208=ΣN／0x38 = Elf64_Phdr／SIMD bit-exact 4/4／chains A/B fog-only reserved／seg[9] 174,474 insns 100% typed、library 93-96%） | 21,753 | `e7a0bac959f5c4fa91b1222ef25249fd` |
| `ptr_probe.md`（item 10 chain-B/C runtime values CLOSED by static reachability + mechanism；3 probes 0 frames = VM idle window（duty 0.1-5% × 1-of-117 threads）；completeness residual = documented artifacts not opaque） | 16,174 | `4ae99cd97163a63ed9f34fcc934cb4a1` |
| `modal_drop_fix.md`（R1 open-modal drop = panel-window root hide/detach（`ݭ` stale-but-VISIBLE）；pass 17 a-e repair SHIPPED、APK `DFF8BF08…` installed；**R1 CLOSED fix shipped**：drops 4/30min → 0/28.5min、3 transition classes survive with growth；verdict 定稿） | 18,995 | `C45B60E8D6C2BE5F7B030804FDDC5DA9` |
| `r3_star_fix.md`（R3 star-swallow：ball/panel 同 OVERLAY_TYPE 0x7d2 + panel after ball = 全屏 scrim 吞 star-region touch；pass 18 a-d Z-bump（䃐 内 ball remove+add / 㝪 内 panel restore + ḃ mirror）SHIPPED、APK `A8BDE373…`；**R3 CLOSED**：star tap opens menu while modal open、Z contract flips on open/close、drops 0 ×41 soak） | 23,292 | `0232D251F263B3773B82FB923A5E4BB0` |
| `soak_dff8.md`（30min DEPLOY-GRADE soak on 最终 build DFF8BF08：六軸 + modal axis 全 YES、47 open-modal obs drops 0、xf==canvas 每 mark、U2rf95 0 ×8、MemAvail flat-to-up；residual = parked-state movement 等） | 23,397 | `CDA2BD68A33823AFADCF803EEB8EE2DA` |
| `portable_i2.md`（部署包可移植性 on emulator-5558：fresh instance 创角 → 完整 deploy flow → in-world → 10min soak drops 0 ×96 + xf EQUAL + star-tap reachable + §9 清單全過 = PORTABILITY CONFIRMED） | 17,610 | `9C75D8EC8129A71AC836198CD0149BA8` |
| `pass17_teardown.md`（17b+17c pair device-fired：b′ in-process stop/recreate = THE FIRE（ball bumps above panel + modal inside 无 tap、1→5→32 live）；contract = modal service-lifetime-bound；stoppath 需 su -c） | — | —（尾 sync 補實算值） |
| `smali_method_index.md` | 3,183 | `b2ec8fbf6dd2a64899fea7f14b658688` |
| `FINDINGS.md`（前期專案，非本表產物） | 8,553 | `a480336d03f7697f6b5eb854039504d4` |

（`sites6_analysis.md` / `pump_fix.md` / `tree_pop.md` / `soak_master.md` / `bin_race.md` 2026-12-16 補入本表；
`hunt_world.md` / `reapply261216.md` / `drain_fix.md` 2026-12-16 補入本表；`integrate261216df.md` 現＝**final**
（device phase 補完：tree seeded on B ＋ wire 95B serializer residual）；`crash_census.md` / `hunt_idle.md` /
`semi_default.md` / `serializer_drop.md` docs-sync4（2026-12-16 ~14:5x）補入。README/主報告列＝docs-sync4 後
disk 現值；本表全部 md5/size 已於同日以 Get-FileHash 全量複核＝disk 現值。
 report-final2（2026-12-16 ~15:1x）複核＋刷新：serializer_drop.md / semi_default.md / integrate261216df.md 列
同步 disk 現值（docs-sync4 後 serializer-drop/semi-default agent 補寫 §5.4–§7 / §6 payoff 段落）；
hunt_idle.md / crash_census.md 已核＝現值；主報告（§5.48 新增）/README（殘留刷新）列＝本輪刷新後值。）
（docs-sync5（2026-12-16 ~18:5x）：residual_close.md / ptr_probe.md / modal_drop_fix.md 補入本表
（modal_drop_fix §4–§6 verdict filling 中、值＝disk 現值、agent 完成後需 re-hash）；mini_interp2.md /
hunt_soak_final.md / canvas_probe.md / hunt_accumulate.md 列補實算值；README.md 列＝docs-sync5
刷新後值（未結事項 libplugin64 CLOSED + view-lifecycle residuals + b′+ drain moot + gotchas batch 4）。）

## 4. 構建鏈重現（exact commands）

於 workspace root `C:\Github\lineageM_agent` 執行（PowerShell）：

```powershell
# 0. 解包（已做；原 APK 在 Downloads）
jadx -d jadx-out <天堂M助手+1209.apk>
java -jar tools\baksmali.jar d classes.dex -o smali_out

# 1. 補丁（fresh build 先 Copy-Item smali_out\ॴ\Խ.smali.orig → .smali；還原 .orig → 全額外套用；
#    印 DONE. total edits: 36＝32 baseline + pass-12 ×4；pass 11a/9a-9c/heartbeat-wrap 為 marker sections；
#    PASS12=0 env → pre-pass-12 A/B sibling build；cp950 console 下 pass11a print 會 UnicodeEncodeError
#    （write 已完成、exit 1 表面性）——PYTHONIOENCODING=utf-8 則乾淨 exit 0）
python patch_smali.py

# 2. 組 dex（smali 2.5.2；jar classpath 如下，七顆全需）
java -cp "tools\smali.jar;tools\baksmali.jar;tools\util.jar;tools\guava.jar;tools\jcommander.jar;tools\dexlib2.jar;tools\antlr.jar" `
  org.jf.smali.Main a smali_out -o classes_patched.dex

# 3. 重建 APK（ZIP surgery 換入 classes_patched.dex；保留原資源位元組）
python rebuild_apk.py

# 4. v1 重簽
jarsigner -sigfile CERT -keystore crack.keystore -storepass crack1234 -keypass crack1234 `
  天堂M助手+1209_cracked.apk lineagemcrack

# 5. 安裝（新簽名 → 先 uninstall 舊版）
C:\LDPlayer\LDPlayer9\adb.exe -s emulator-5556 install -r 天堂M助手+1209_cracked.apk
```

jar classpath string（step 2 用）：
`tools\smali.jar;tools\baksmali.jar;tools\util.jar;tools\guava.jar;tools\jcommander.jar;tools\dexlib2.jar;tools\antlr.jar`
（本機 tools/ 大小：smali.jar 300,080／baksmali.jar 123,309／util.jar 27,118／guava.jar 2,959,479／
jcommander.jar 88,407／dexlib2.jar 1,103,473／antlr.jar 167,761）

注意：smali assemble 不驗型別——型別衝突只在 device ART verifier 爆，每個新 probe site 都要 device FATAL 驗證；
`.catch` 文法必須 `.catch Type; { :t0 .. :t1 } :handler`。classes.dex 3.3MB→5.8MB 為 baksmali/smali round-trip 固有膨脹。
Shipping 時另需把 `lib/x86_64/libhelper.so` 換成 p5keyed_v3、`assets/libplugin64.bin` 換成 `libplugin64_patched.bin`
現值（df.bin；ZIP surgery 同法，`rebuild_apk.py` 已內建）。

**261216 chain**（同 shape、新 anchors；詳見 [`reapply261216.md`](reapply261216.md) ＋ [`integrate261216df.md`](integrate261216df.md)）：
`$env:PYTHONIOENCODING='utf-8'` → `python patch_smali_261216.py`（36 edits、`.orig` 自建/還原＝idempotent）→
`smali a smali_out_261216 -o classes_261216_patched.dex` → `python rebuild_apk_261216.py`（tp3 APK）或
`ID_DF_WRAP=1 python rebuild_apk_261216.py`（df APK）→ jarsigner → install。
新 wrapped bin 一律過 **loader-rc4 round-trip 檢查**（off-by-one gotcha：dbg rc4() 洩漏 i=255 vs loader i=j=0）。

## 5. 裝置狀態（2026-12-16 實測，adb = `C:\LDPlayer\LDPlayer9\adb.exe`）

| | **emulator-5556**（instance 1，cracked 主要測試機） | **emulator-5558**（instance 2，original baseline） |
|---|---|---|
| Android / ABI | 9 / x86_64（LDPlayer9 + houdini） | 9 / x86_64 |
| 安裝套件路徑 | `/data/app/com.lineagem.botv3-*/base.apk`（**現行＝`lineagem_botv3_261216_cracked_sd4.apk` `D0DB6244…`（pass 16b）、versionName 261216、installed 2026-12-16 16:14；pre-hook 世代 `2b4bc978…` 14:47:22 已被覆寫；路徑隨每次 install -r 換名**） | `/data/app/com.lineagem.botv3-oyzJ1cNeob-j3-8xBhydEw==/base.apk` |
| 解析度 | 1280×720@240（原生符合 gate） | 1280×720@240（trial_baseline 實測後停留；還原指令 `wm size 800x600; wm density 270`） |

**/data/local/tmp artifact identities（5556）**：

| 檔 | bytes | md5 | 對應 workspace 檔 |
|---|---|---|---|
| `libload_x64.so` | 793,272 | `971216bbaaf7cb1ff1879860b4bd4d4a` | = `native/libload_x64_unwrapped.so`（= `decrypted/libload_x64`） |
| `libAKx64.so` | 176,848 | `df1743d71253979a629f0e81a1b3f88b` | = `captured/_libAK_blob_libload_x64.x64.so`（libload 內含 libAK blob 推送體） |
| `libplugin64.bin` | 7,472,064 | `bc0f1cce69410502598255a916ab0623` | = `decrypted/libplugin64_261216_sd4.bin`（**sd4 first-gate-bypass bin、chattr +i**、14:47 push；[`serializer_drop.md`](serializer_drop.md) §5.4；device bin 世代鏈：v6 `120f7efc…` → tp2 `a87b1930…` → tp3 `39613716…` → 1209 df `c3a45be0…`（i-leak）→ 1209 df_ks `c8f57b25…`（census A control）→ 261216_df_ks `2f86fe33…`（census B/integrate）→ sd v1 `4974d100…` → sd v2 `39edee13…` → sd2 `6f14d77e…` → sd3 `d0c08a2a…` → **sd4 `bc0f1cce…`＝現值**） |

**/data/local/tmp（5558）**：`libplugin64.bin` 7,472,064 bytes — md5 `46bea8998738ad6ef7ac0c3869947249`
= `native/assets_libplugin64.bin`（original raw container，無 libload/libAK 推送體）。

## 6. Manifest 備註

- md5 量測方式：本機 `Get-FileHash -Algorithm MD5`；APK 內部項目用 Python `zipfile.read` + `hashlib.md5`（等價 `unzip -p | md5sum`）。
- 原 APK 不在 workspace（在 `%USERPROFILE%\Downloads\天堂M助手+1209.apk`）；workspace 內 `tmp\installed_base*.apk` 等為历史推送體，非 deliverable。
- `tmp/apk_manifest_info.py` = 本 manifest 的 APK 內部 hash 量測腳本（可重跑）。
- 指紋對映（jadx mNNNN ↔ smali Unicode）見 `jadx_smali_map.md` / `jadx_smali_map2.md`；除錯證據鏈見 `dbg_*.py` + 同名輸出檔。
