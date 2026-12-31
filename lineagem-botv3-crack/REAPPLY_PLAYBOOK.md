# REAPPLY_PLAYBOOK.md — 怎麼做到的 + 改版速查

**目的**：天堂M助手 / 天堂M 遊戲改版時，用這本 playbook 盡快把 crack 套到新 APK。
**現行 shipping**：261216 tree + sd4 gate-bypass + live-modal hook（deploy APK md5 258F9EF7…；pre-hook fallback 2b4bc978…）。
**證據鏈**：天堂M助手+1209-報告.md §1-§8 + 49 份 md 報告 + MANIFEST.md（全 md5 凍結）。

---

## §1 怎麼做到的（crack 方法論十層）

| # | 層 | 做法 | 報告指針 |
|---|---|---|---|
| 1 | **Java/smali 補丁** | baksmali classes.dex → 36 個 shape-錨點編輯（m4650 fast-true、isAuth force、dialog nop、14+1+2 航點 probe、offline wraps、m4626 fall-through、variant-B save/restore、㠇/㱚 reshape probe、launch public、probes 9a-9d、version gate 常量）→ smali assemble → 換回 APK zip entry | §3、patch_smali.py / patch_smali_261216.py |
| 2 | **libhelper SHA gate** | ApplicationEx.onCreate 的 SHA-256 blob integrity gate：任何 libhelper byte 改 → re-encode expected-hash 常量（㓁/Ⲩ.smali XOR-base64 pair） | prog5_patch.md §4 |
| 3 | **libhelper VM gates** | prog5 的 rec261/rec982 cond bytes（never-never 改寫）+ resume-verdict gate 的 fold-mismatch jne nop + K7 fold-range re-key（每次 byte 改都重算 sha256(image) 写回 key slot） | prog5_bail.md / prog5_patch.md / pump_fix.md §2.2 |
| 4 | **Plugin loader wrap** | assets/libplugin64.bin = RC4-K2 wrap；**loader 的 RC4 ≠ textbook**（ks = bin⊕so positional recovery；dbg rc4 的 i=255 KSA-leak = off-by-one 陷阱）；dlopen 目标 = 解出来的 .so（map 显示 "(deleted)"） | bin_race.md §2 / integrate261216df.md §2 |
| 5 | **Plugin checker** | image-word checker = **SHA-256 stage-2**（fold over expected-X ranges、key-skip 32 zeros、mismatch = exit 173）→ 32-byte key patch 或 nop mismatch branch | checker_neutral.md / text_sens.md |
| 6 | **Plugin seed/queue** | lazy-seed cave @0x47babc（node source = scene-root slot [B+0xaa0]，off-by-one-deref 修過）；seedNode drains-then-appends-1 = COUNT==1 by design；worker = pure drainer → **worker-entry word → ret**（b′） | tree_pop.md / drain_fix.md |
| 7 | **Plugin dispatch gates** | cmd-101 response 的 95B empty = **dispatch signature gates**（0x29d6e4/0x29d810 memcmp w19=0 + 0x29d0e4 type check）把每 poll 路由進 fail block → 三個 1-word bypass = sd4 → populated wire | serializer_drop.md |
| 8 | **Bot 邏輯 gate** | pump thread = C0882 自身（mo4147 spawn）；gate (a) sendAuthSync ppoll block → m4650 fast-true；gate (b) resume-verdict → nop+rekey；ball overlay guard；半自動 default = OFF（saved-pref artifact 教訓） | pump_fix.md / ball_overlay.md / semi_default.md |
| 9 | **Freeze detector** | C0882:3441/6272 = cmd-3 C2011 isReady + timer ≥60s → 「遊戲卡死」spam；cmd-3 與 cmd-101 共 serializer → sd4 修好後卡死 0 | §5.44 |
| 10 | **Choreography 知識** | 球 frame taps / star tap (x1−15,y0+33) / panel dims star / 提醒 modal leave-up / 鍵位 8 = 箭矢 / 暫停 = 半自動 / modal = click-time snapshot / logcat rotates ~1-2min / per-tid strace（single-pid -f = false negative） | §7.1、hunt_world.md、hunt_soak_final.md |

**版本耦合**：game versionName gate（mo4147 比常量「1.8.68」→ pass 13 改 1.8.69）；plugin hook 面 = game library symbols（1.8.69 改 → 1209 plugin crash 8/8 vs 261216 plugin 0/8 = crash_census）；autodown endpoint（linkapi getversionlink?id=2）= 新助手 APK 來源（載點一/二 常落後）。

---

## §2 改版 Playbook（新助手 APK 到手時）

### Step 0 — 取得 + 識別（~5 min）
1. `linkapi.gdlmg.net/api/autodown/getversionlink?id=2` → version + download URL（403「下载队列已满」= retry）。
2. 下载 → md5/size → **identity diff** vs 現行 APK：`classes.dex / assets/libplugin64.bin / lib/x86_64/libhelper.so / AndroidManifest.xml` 四 entry + entry-set diff（zipfile）。
3. Game 端：device `dumpsys package com.gamania.lineagem | grep versionName` → 新 game 版本 → 记下來（version gate 常量候选）。

### Step 1 — Smali 重導（~30-60 min）
4. `baksmali d`（**記得 `d` 子命令**）→ smali_out_<ver>/。
5. 跑 `patch_smali_261216.py`（idempotent + .orig restore 内置）：36 edits 全 **shape 錨點**（method 簽名 + call-site 形状 + probe 形态），不靠行號；detection 升級版（Boolean merge shape detection、variant-B vTMP dynamic）。
6. 失败錨點 → jadx_smali_map2.md fingerprint（未混淆呼叫集+回傳型+參數數+XOR-pair 數）重對映。

### Step 2 — Native 重推（~40-80 min，site 可能移）
7. **libhelper**：gate pair（rec261/rec982 等价位）+ resume-gate fold-mismatch jne nop + **K7 re-fold @key slot**（sha256(image) 写回）+ **m7177 sha 常量 re-encode**（㓁/Ⲩ pair = Ⲩ(a,b)=b64dec(a)⊕repeat(b64dec(b))）。
8. **libplugin64**：unwrap（ks positional）→ 找 checker stage-2 key slot（fold range 变则 key 重算）+ seed cave（scene-root slot [B+0xaa0] 等价位、off-by-one-deref 检查）+ worker-ret word（b′）+ dispatch signature gates 三 bypass（sd4）+ stage-2 key re-fold → **ks wrap**（loader keystream，勿用 dbg rc4 i-leak 版）→ assets bin。
9. **Version gate**：新 game versionName → FVS 常量 pair re-derive（同 b-literal、新 a-literal）。

### Step 3 — Build + sign + install（~10 min）
10. `smali a` → `rebuild_apk_261216.py`（+ ID_DF_WRAP/SD4_WRAP switch；**PYTHONIOENCODING=utf-8**）→ jarsigner → `adb install -r -g` → `pm enable com.lineagem.botv3`。
11. Push `/data/local/tmp/`：libplugin64.bin（新 bin）+ chattr +i + libload_x64.so + libAKx64.so；`settings put global private_dns_mode off`。

### Step 4 — 快速驗證（~20-30 min，census-lite）
12. **Load matrix N=4 gens**：segs=7 / andhook / loadLibraryExt 非零（ks wrap 对的证明；i-leak = 0 loads）。
13. **Crash census N=4**：logcat -b crash + dropbox Δ（game 1.8.69 面 = 0 期望；hook 面错 = SIGSEGV houdini GLThread）。
14. **Payoff trio**：per-tid strace 60s → @lmv3eng recv sizes（populated >95B + '[{"child' prefix = wire 通）；tree probe（[B+0x654aa0]≠0 + queue seeded）；run-log **fresh-open** modal → 切換掛機點/開始掛機 lines（或 forced transition 触发 = event-quiet 读法）。
15. **Movement 60s**：coords/掛機時長 drift 或 pixel diff >30%。
16. 全過 = 改版完成；任一掛 = 對應 §1 層指針回查。

### 時間estimate
- 只 game 更新（助手 APK 没出新版）：Step 0 识别 + Step 2.9 version gate + Step 3 + Step 4 = **~30-45 min**。
- 助手 APK 新版：全 Step = **~2-3 hr**（含錨點重導的失败重试）。

---

## §3 已知陷阱清單（踩過的都在這）

1. **Off-by-one RC4**：dbg rc4() 洩漏 KSA i=255（first PRGA i=0）vs loader i=j=0 → i-leak wrap = non-ELF garbage → dlopen 0x0；ks = bin⊕so positional recovery 為準。
2. **patch_smali 前必 Copy-Item .orig→.smali**（否則 pass-7 assert 撞已補丁行）。
3. **PYTHONIOENCODING=utf-8**（cp950 console 让 pass-11a print 崩 → 死在 probes/pass-13 前）。
4. **m6528 regex** = `m65(?:28|30)\(`（`m65[23]0` = m6520/m6530、抓不到 m6528）。
5. **mksh/busybox `$(( ))` wraps 0x76… 到 32-bit** → mem probe 用 python dd。
6. **VM self-dump writer** 重写 /data/local/tmp/libplugin64.bin（explicit-exit era 才 churn）→ chattr +i 是唯一可靠 content control。
7. **zygote COW**：libload/libAK 由 zygote64 maps、children inherit → 「/data/local/tmp 零 openat」= 量測假象非 trigger 失败。
8. **per-tid strace `-p` list**：single-pid `-f` attach = 0-connect false negative。
9. **Panel dims ball star**（yellow→olive r≈138）→ star check 前关 panel；**panel overlay swallows ball taps** → 先关 panel。
10. **Modal = click-time snapshot**（EditText、addAll(㩳) on click）→ 看最新要 fresh-open；live-modal hook = pass-16（258F9EF7）。
11. **提醒 NETWORK_TIMEOUT modal 留著别 tap 確認**（tap → killProcess ~19s）。
12. **球 menu y 每 gen 浮動** → taps 以 dumpsys window frame 為準；running-state 球中心 = dead zone。
13. **Logcat buffer rotates ~1-2min** → toast/line greps 要窗口内抓；modal line 不走 logcat（strTip only）。
14. **Device state ≠ code default**：半自動 observed ON = saved pref（code default FALSE）→ 别把 device 状态当官方默认。
15. **LDPlayer re-disables package** → pm enable；**adbd hang → ldconsole reboot --index 1**；**index 0/1 别搞混**（cracked = index 1 = emulator-5556）。
16. **Plugin load flaky**（13-phdr family 1/7、houdini cold-translation）→ census N≥4 才下结论；ks wrap 对 = 8/8。
17. **Event-quiet steady state**：fixed all-day schedule cycle 间不发 log event → 無 line ≠ 坏；forced transition 才 burst。
18. **SHA gate 全家**：libhelper m7177 + libhelper K7 + plugin checker stage-2 = 三个独立 fold-vs-key；任何 byte 改都重算对应 key。

---

## §4 快速驗證 one-liner 清單

```powershell
# load matrix
adb -s emulator-5556 shell "su -c 'grep -c libplugin64 /proc/$(pidof com.gamania.lineagem)/maps'"   # expect 7
# wire populated
adb -s emulator-5556 shell "su -c 'cat /proc/net/unix | grep lmv3eng'"                              # expect present
# crash
adb -s emulator-5556 shell "logcat -d -b crash -t 300 | grep -c 'Fatal signal'"                     # expect 0 (261216 面)
# hunt lines (fresh-open modal 或 forced transition 后)
# star / movement / tree probe 见 DEPLOY.md 驗證清單
```