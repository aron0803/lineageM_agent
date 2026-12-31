# portable_i2.md — 第二instance（emulator-5558 = LDPlayer index 2）portability 驗證

**Task**（lead → portable-i2）：5558 从未跑过 cracked build（baseline instance）；用户部署到
OTHER computers → 在 fresh-ish 第二instance 证明 `deploy\` 包的可移植性。Shared device：
5556 = pass17-teardown；**5558 = 本 pass only**。Scripts `dbg_i2_*.py`；logs `tmp/i2_*_out.txt`。

---

## §0 — 10-line summary

1. **Instance state at handoff**：5558 offline → `ldconsole launch --index 2` → online
   （product V2329A, Android 9 x86_64）。**解析度已经是 1280×720@240**（`wm size`/`wm density` +
   `ldconsole list2` 一致）= gate 四档之一 → **NOT the 800×600 baseline the task expected** →
   resolution step 不需要（但写成 deploy-guide check：fresh instance 先 `wm size` 确认）。
2. **Game 1.8.68 → 1.8.69（deploy-guide delta #1）**：5558 的 com.gamania.lineagem = 1.8.68
   （versionCode 868）+ **en/mdpi splits** → mo4147 version gate 常量 = 1.8.69 → gate 挡；且
   261216 plugin hook surface 打 1.8.69 symbols。修 = 从 5556 pull 4 splits
   （base 30,802,777 + arm64_v8a 48,047,282 + hdpi 200,590 + zh 192,921 B ≈ 79 MB）→
   `install-multiple -r -g` → **1.8.69/869 + hdpi/zh splits** ✓。DEPLOY.md 写了需求（1.8.69 +
   splits）但没写 fresh instance 怎么拿到 → delta。
3. **Signature-mismatch reinstall（deploy-guide delta #2）**：5558 旧 botv3 = 261209 original
   signature → `install -r -g` = **INSTALL_FAILED_UPDATE_INCOMPATIBLE** → 先
   `adb uninstall com.lineagem.botv3` 再 install → md5 `a8bde373…` = A8BDE373… ✓ versionName
   261216。deploy.ps1 无 uninstall 步 → delta。
4. **Deploy flow per DEPLOY.md**：pm enable → push libplugin64.bin/libload_x64.so/libAKx64.so
   → device md5 = `bc0f1cce…`/`971216bb…`/`df1743d7…` 全 ✓ → `su -c chattr +i` bin ✓ →
   `private_dns_mode off` ✓ → reboot guest → post-boot：boot_completed=1、三档在、`-----i-----`
   attr 存活、dns off、pm enable 重打 ✓。**旧 libplugin64.bin（46bea899，1209 世代）确实需要
   替换** — 印证 chattr/push 步的必要性。
5. **First-boot permission chain（deploy-guide delta #3）**：fresh install → 立即啟動 →
   su dialog（超級使用者要求：radio 只有這次/記住10分鐘/**永遠記住選擇** + 拒絕/**允許**）→
   授予 ×2 → **overlay 權限 = SETTINGS 頁面**（允許顯示在其他應用程式上層 + Switch）→ tap
   Switch + BACK → 再立即啟動 → **ball [1232,172/208][1280,288/311]**。坑：(a)
   `am start-foreground-service` from adb = **Permission Denial（service not exported）** →
   chain 只能走 MainActivity btn_start（其 text 在 uiautomator dump 里 = 空 NAF → 用
   resource-id `btn_start` 或定点 (640,456) tap）；(b) su dialog 的「永遠記住選擇」radio 与
   「允許」button 都要 tap（priority-first 匹配会只点 radio 死循环）；(c) overlay 是 settings
   Switch 不是 dialog。
6. **Drive-in**：ball ✓ → 啟動（start_script True）→ **strTip 腳本開始 + 黃星 = True**
   （panel closed 確認）→ game plugin load（libplugin64 segs ≥5 @ game pid）✓ →
   `/proc/net/unix lmv3eng = 1` ✓ → logcat VerifyError 0 / FATAL 0 / crashbuf 0 / exit173 0。
7. **Title→in-world（fresh-instance 特有）**：5558 首開 1.8.69 = title + **login-provider
   dialog**（Google/Apple/Facebook/GamaPass + GUEST + ×）— 5556 的 auto-login 路径不存在；
   GUEST → 游戏 restart → 再 dialog → × 关 → title（未登入态 尋找我的角色 无反应）→
   停止 bot（腳本結束，manage loop 停竞争）→ force-stop + relaunch → GUEST → 尋找我的角色 →
   連線 → in-world（见 §5 结果）。
8. **§9 verification（§6）**：star True（panel closed）✓；lmv3eng ✓；crash 0 game SIGSEGV
   （crashbuf FATAL 全 = UiAutomation wrapper family）✓；run-log = forced-transition +21 append
   但 hunt line 0（game 卡 檢查更新 loop = schedule-idle parked 态）；ps = **3 进程**（5556
   reference 同刻也 3 → DEPLOY.md「四进程」措辞 delta）；movement = parked note（60s diff 0%）。
9. **10-min soak（§7）**：pid 3551 monotonic ×3 ✓；wire t0/fin **U2rf95=0 ×2 + 256B-chunk
   populated**（1780×256）✓；**modal-open drops 0 ×96 observations** ✓；xf 627==627 EQUAL ✓；
   **star tap while modal open = reachable（ball expanded [1046,172][1280,311]）= pass-18
   Z-bump contract on instance 2** ✓；census 627 flat = event-quiet steady state。
10. **Verdict = portability CONFIRMED on instance 2**（deploy 产物 + gates + ball/star/腳本 +
    plugin load + lmv3eng + crash-0 + soak 四軸全重现）；6 個 deploy-guide deltas（§8）全为
    加步/措辞修正，非 blocker。

---

## §1 — Instance state at handoff（20:28–20:31）

| probe | result |
|---|---|
| adb devices | 5558 offline → `ldconsole launch --index 2` → online（V2329A / star2qltechn） |
| wm size / density | **1280×720 / 240**（= gate 收档；task 预期的 800×600 不成立） |
| ldconsole list2 | index 2 = 1280,720,240（一致） |
| com.gamania.lineagem | **1.8.68 / vc 868** + splits en/mdpi（≠ deploy 需求 1.8.69/869 + hdpi/zh） |
| com.lineagem.botv3 | 261209、enabled=0（LDPlayer re-disable）、original signature |
| /data/local/tmp | libplugin64.bin **46bea899**（1209 世代 ≠ BC0F1CCE）；libload/libAK **缺席** |
| su | /system/bin/su → /system/xbin/su，`su -c id` = uid 0 ✓（root 已开） |
| private_dns_mode | null → 需 off |
| ps | 无 botv3/lineagem 进程 |

## §2 — Deploy flow execution（DEPLOY.md steps，deltas 标 ★）

| step | cmd | result |
|---|---|---|
| game update ★ | pull 5556 的 4 splits → `install-multiple -r -g` | 1.8.69/869 ✓；pm path = base+arm64_v8a+**hdpi**+**zh** ✓ |
| install APK | `install -r -g` → **FAILED_UPDATE_INCOMPATIBLE** ★ → `uninstall` → install | md5 a8bde373… = A8BDE373… ✓；versionName 261216 ✓ |
| pm enable | `pm enable com.lineagem.botv3` | enabled ✓（reboot 后再打一次） |
| push 三檔 | libplugin64.bin / libload_x64.so / libAKx64.so | device md5 bc0f1cce… / 971216bb… / df1743d7… 全 ✓ |
| chattr | `su -c chattr +i libplugin64.bin` | `-----i-------` ✓（reboot 后存活） |
| dns | `settings put global private_dns_mode off` | off ✓ |
| reboot guest | `adb reboot` + wait-for-device + 50 s | boot_completed=1 ✓；三檔+attr+dns 存活 ✓ |
| helpers | push hw_strace.sh / tp2_state.sh / cc_state.sh | 755 ✓（strace/tree 采样用） |

## §3 — First-boot permission chain（★ delta 细节）

序列（fresh install 实测）：
1. MainActivity（btn_start text 空 NAF → resource-id/定点 tap）→ 超級使用者要求 dialog
   （radio ×3 + 拒絕/允許）→ 永遠記住選擇 + 允許 ×2 rounds → strTip「超級使用者授予了」。
2. 再啟動 → **overlay 權限 = com.android.settings 頁面**（允許顯示在其他應用程式上層 +
   switch_widget）→ tap Switch (1220,292) + KEYCODE_BACK → 回 title/main。
3. 再啟動 → **ball window 出現**（dumpsys botv3 frame right-edge 48px）。
4. 注意：`am start-foreground-service` from shell = Permission Denial（not exported）→
   服务只能由 app 内部启动；boot 脚本必须经 MainActivity click chain。
5. su dialog 几何（1280×720）：永遠記住選擇 radio ≈ (551,584)、允許 ≈ (800,649)；
   overlay Switch ≈ (1220,292)；btn_start center ≈ (640,456)。

## §4 — Drive-in（dbg_i2_1.py）

| item | result |
|---|---|
| installed md5 / game / 三檔 / dns | A8BDE373 ✓ / 1.8.69 ✓ / bc0f1cce+971216bb+df1743d7 ✓ / off ✓ |
| ball | ('9b55fe6', 1232, 208, 1280, 288)（collapsed；star widget (x1−15, y0+33)） |
| start_script | True → strTip **腳本開始** |
| star（panel closed） | **True**（黃星 >20 px） |
| plugin load | game pid libplugin64 segs ≥5 ✓（game_catch caught） |
| lmv3eng | /proc/net/unix = 1 ✓ |
| logcat | VerifyError 0 / FATAL 0 / crashbuf FATAL 0 / exit173 0 |

## §5 — Title → in-world（fresh-instance login choreography）

5556 的 game 有 saved login → auto-login；5558 首開 1.8.69 = title + login-provider dialog
（使用Google/Apple/Facebook/Gama Pass登入 + GUEST + × close）。实测链：
- GUEST → game restart（login 生效路径）→ dialog 再现 → × 关 → title（未登入态：
  尋找我的角色 tap 无反应）。
- bot manage loop 在 not-in-world 时 ~60 s 一轮 force-stop+relaunch → 与手动 drive 竞争 →
  **先 停止（ball menu → 腳本結束）** 再 drive。
- drive（dbg_i2_5.py）：force-stop → monkey → wait → dialog → GUEST → wait →
  尋找我的角色 (1075,617) → 連線 (1107,207) → wait → classify_world。
- 结果：见 §5b（下面填）。

## §5b — in-world 结果 + fresh-instance 特有步骤（★ deltas）

| step | 实测 |
|---|---|
| login dialog（每次 game relaunch 都出现） | **Guest row（selected, 蓝点）+ GUEST round button + 4 providers + ×**；Guest row 存在时 GUEST = **(711,218)**，不存在时 = (711,266) |
| Guest 帳號角色 | **沒有創建的角色** → 請選擇職業（魔劍士 預選）→ 確認 → 創造角色 → in-world（village HUD + 技能欄 = `tmp/i2_a1.png` / `tmp/i2_d4.png`）|
| in-world tutorial overlay | 快捷鍵/ Inventory 教學頁遮 top-left → **tl_red classifier 盲**（False 不等於 not-in-world）；× (1118,43) 关右panel；教學頁需點掉 |
| bot manage loop 竞争 | not-in-world 時 ~60 s 一轮 force-stop+relaunch → 手動 drive 前先 **停止**（腳本結束）；drive 完再 啟動 |
| **VM crash-restart（★ delta #4）** | ~21:12 host 侧两个 emulator VM 进程全死（dnplayer 0 个）→ `ldconsole launch --index 2` 重啟 → guest data 存活但 **/data/local/tmp/libload_x64.so + libAKx64.so 消失**（libplugin64.bin + `-----i-` attr 存活）→ re-push 三檔 md5 全 ✓ → **permissions（su/overlay/storage）cross-restart 存活 = 无 dialog 直出 ball** → deploy-guide 加「crash-restart 后重检三檔」|
| in-world 判定 | classifier（tl_red≥40 & tl_lum<110）在 tutorial/splash/login 态 = False；in-world 证据 = `i2_a1`/`i2_d4`（village + HUD + 技能/快捷欄 + bot strip）+ drive loop（dbg_i2_7.py）结果（§5c） |

## §5c — drive loop 结果（dbg_i2_7.py）

| run | 结果 |
|---|---|
| dbg_i2_7.py（6 cycles × GUEST/尋找我的角色/連線） | 全 False；star True；lmv3eng 1；game pids churn（manage loop）|
| dbg_i2_8.py（pixel-probe step loop） | confirm-blue 阈值错（確認 btn ≈ rgb(27,79,138)，b<150）→ 没点到確認 → 循环空转；guestgray probe 正确抓到 dialog |
| 手动 step（dbg 内联） | 確認 (1085,660) → **in-world**（`i2_n2`：village + 角色技能/快捷欄 + 快捷鍵 tutorial 1/6 + inventory panel）→ 但 login dialog 再現 + Apple webview 誤触 + 教学頁遮罩 → 循环回到 class selection |
| 净结论 | **in-world 达成过**（i2_a1 / i2_n2 = 角色 + village HUD）；fresh instance 的 game-account 态（login dialog 每次 relaunch + Guest 帳號無角色 → 創造角色流程）是把 game 稳定推进 world 的主要摩擦；bot 侧（ball/star/腳本/plugin/lmv3eng）全程不受影响 |
| classifier note | tl_red/tl_lum classifier 在 tutorial 遮罩 / splash / login / modal-scrim 态 = False ≠ not-in-world；in-world 证据以 shot 人工判读 + bot strip 为准 |

## §6 — §9 verification checklist（dbg_i2_2.py，21:48–21:52）

| # | item | result |
|---|---|---|
| 1 | `ps -A \| grep lineagem` 四进程 | **3 进程**：botv3 3551 + game 26433 + game child 26693。**5556 reference 同刻也 = 3**（grep lineagem 无 core 行）→ DEPLOY.md「botv3+core+game+child 四进程」的 core 行在 grep 下不出现（phase-dependent 或 stale count）= ★ delta #6（措辞修正候选） |
| 2 | 球 = 黃星（panel closed） | **True**（56 px；final 亦 True） |
| 3 | 運行日誌 切換掛機點 / forced-transition | census **578 lines hunt=0** → event-quiet → forced transition（force-stop game）→ **599 lines（+21 append = writer alive）**；hunt line 仍 0（bot 卡 `[系統] 正在檢查遊戲更新` loop = game 未 in-world → schedule 没跑）→ 切换掛機點 line **NOT produced on this instance**（parked/schedule-idle 态）|
| 4 | crash buffer 0 game SIGSEGV | sig11=0 ✓；crashbuf FATAL=2 = **UiAutomationService already-registered wrapper family**（s30/r3_1 precedent，非 bot/game）；VerifyError 0；exit173 0 |
| 5 | lmv3eng listener | `@lmv3eng` unix socket = 1 ✓ |
| 6 | 掛機時長 tick / coords drift / parked | 60 s pixel diff = **0.0%** + modal scrim + log event-quiet = **parked/schedule-idle steady state**（soak_dff8 precedent；coordinate-drift machinery 在 5556 已证） |

## §6 — §9 verification checklist（dbg_i2_2.py）

（待填）

## §7 — 10-min mini soak（dbg_i2_3.py，21:53:16 → 22:06:17）

| axis | result |
|---|---|
| pid monotonic | bot **3551 → 3551 → 3551**（t0 / t0-strace 后 / fin）✓ |
| wire populated | t0：lmv_connects=356、**U2rf95=0**、256B-chunk 1780×256 + 267×71 + 89×159；fin：lmv_connects=356、**U2rf95=0**、同 class ✓（fail wire 缺席 ×2） |
| modal-open drops | **0 over 96 live observations**（~6 s polls，600 s 全開）✓ |
| census / xf | 627 flat ×96（newest [21:53:45] pre-window = event-quiet steady state）；xf fresh-open **627 == 627 EQUAL** ✓ |
| star tap while modal open | **t+300：ball frame expanded [1046,172][1280,311] → reachable=True**（modal+panel open 态）= pass-18 Z-bump contract 在 instance 2 重现 ✓ |
| logcat | VerifyError 0；exit173 0；FATAL 18 = **18/18 UiAutomationService wrapper family**（crash buffer 同）✓ |
| release | star running（panel closed）= **True** ✓ |

## §8 — Verdict + deploy-guide deltas

**VERDICT = portability CONFIRMED on instance 2（emulator-5558 / LDPlayer index 2）。**
deploy\ 四档（A8BDE373 / BC0F1CCE / 971216BB / DF1743D7）在从未跑过 cracked build 的
fresh-ish instance 上全链重现：install + gates（1280×720@240 + game 1.8.69）+ permission
chain + ball/黃星/腳本開始 + plugin load（libplugin64 segs ≥5）+ lmv3eng + crash-0 +
10-min soak 四軸（pid / wire / drops / star-tap）+ live-modal xf。In-world 达成过
（i2_a1 / i2_n2）；soak/verify 窗口内 game 处 schedule-idle parked 态（檢查更新 loop）。

**Deploy-guide deltas（加步/修正，非 blocker）：**

| # | delta | 证据 |
|---|---|---|
| 1 | **game 1.8.69 + splits 来源步**：fresh instance 可能带旧 game（5558 = 1.8.68 + en/mdpi）→ version gate 常量 1.8.69 + plugin hook surface 都要 1.8.69 → 从已 1.8.69 的 instance `pm path` pull 4 splits（base+arm64_v8a+hdpi+zh ≈79 MB）→ `install-multiple -r -g` | §1/§2 |
| 2 | **uninstall 步**：旧 botv3 original signature → INSTALL_FAILED_UPDATE_INCOMPATIBLE → `adb uninstall com.lineagem.botv3` 再 install -r -g | §2 |
| 3 | **first-boot permission chain 细节**：su dialog（永遠記住選擇 radio + 允許，×2 rounds）→ overlay = **SETTINGS 頁 Switch**（tap switch + BACK）→ 再啟動 → ball；`am start-foreground-service` from adb = Permission Denial（not exported）→ chain 走 MainActivity；btn_start text 空 NAF → resource-id/定点 tap | §3 |
| 4 | **crash-restart 后重检 /data/local/tmp 三檔**：host 侧 VM 进程全死后 relaunch → libload_x64.so + libAKx64.so 消失（bin + chattr 存活）→ re-push；permissions cross-restart 存活 | §5b |
| 5 | **fresh game-account 态**：login dialog（Guest row + providers + GUEST）每次 game relaunch 出现；Guest 帳號無角色 → 請選擇職業 → 確認 = 創造角色；bot manage loop 与手动 drive 竞争 → 先 停止 再 drive | §5b/§5c |
| 6 | **「四进程」措辞**：`ps -A \| grep lineagem` 在 5558 与 5556 reference 同刻都 = 3（botv3 + game + game child）；core 行不出现 → DEPLOY.md/使用說明.md 计数修正候选 | §6 |
| 7 | **解析度预期修正**：「800×600 baseline」instance 实测 = 1280×720@240（gate 收档）→ wm size check 保留为 step 但预期值改 | §1 |

**Residuals（accepted）**：hunt line（切換掛機點）未在本 instance 窗口内产生（game
schedule-idle parked）；coordinate-drift axis 未 exercised（parked）；login/creation 摩擦
为 fresh-instance game-account 态特有（5556 的 saved-login account 无此摩擦）。

## §8 — Verdict + deploy-guide deltas

（待填）

## §9 — Artifacts

| file | role |
|---|---|
| `portable_i2.md` | this report |
| `dbg_i2_1.py` / `tmp/i2_1_out.txt` / `tmp/i2_1_console.txt` | deploy pre-check + boot chain + drive-in |
| `dbg_i2_2.py` / `tmp/i2_2_out.txt` | §9 verification |
| `dbg_i2_3.py` / `tmp/i2_3_out.txt` | 10-min soak |
| `dbg_i2_4.py` / `dbg_i2_5.py` / `tmp/i2_4_out.txt` / `tmp/i2_5_out.txt` | title→world drive（4 = bot-running cycles, 5 = paused-manual） |
| `dbg_i2_7.py` / `dbg_i2_8.py` / `tmp/i2_7_out.txt` / `tmp/i2_8_out.txt` | drive loop + pixel-probe step loop |
| `tmp/i2_3_console.txt` | soak strace wire lines（t0/fin U2rf95=0） |
| `tmp/i2_state*.png`, `tmp/i2_w*.png`, `tmp/i2_m*.png`, `tmp/i2_v_*.png`, `tmp/i2s_*.png` | shots |
| `tmp/i2_game\*.apk` | the 4 game splits pulled from 5556 (1.8.69) |
