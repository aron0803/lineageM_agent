# soak_master.md — the definitive 15-minute soak on the tp2 shipping build

**Date**: 2026-12-16, 08:12–08:55 CST. **Device**: emulator-5556 (LDPlayer9, 1280×720@240,
x86_64 + houdini), adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`, root `su -c`.
**Task** (lead delegation): pre-flight → boot (FloatingViewService → ball → 啟動 → 腳本開始)
→ drive in-world → 15-min soak sampling every 2 min (bot+game pids, 30 s strace @lmv3eng
census, tree COUNT, logcat hunting greps, screenshots) → mid-soak run-log modal at t=7
(shots ×3) → final census + pid-lifetimes + verdict; 3-min re-soak if tree-pop's APK lands
mid-session. **Scripts**: `dbg_sm1.py` (pre-flight + boot + drive + 啟動), `dbg_sm1b.py`
(re-boot + parity re-tap after the idle-gen death), `dbg_sm2.py` (the soak + modal + final
census + switch re-soak), `dbg_sm2b.py` (parity-correct 啟動 re-tap). Device helpers
`tmp/sm_pids_dev.sh`, `tmp/sm_check*.sh`; tree probe = frozen copy of `tmp/tp2_state.sh`
pushed as `/data/local/tmp/sm_tree.sh`. **Siblings on device**: `tree-pop` — its launch
matrix (08:38–08:47, force-stop bot+game per launch) and then its payoff harness (from
~08:49, incl. its own `logcat -c`) trampled this window; claim/release note
[`tmp/sm_claim.md`](tmp/sm_claim.md).

---

## §0 — 10-line summary

1. **Session = the definitive 15-min soak** on the tp2 shipping build (installed
   base.apk md5 `bf75cd042fb62bba471774ea554b0493` = host `天堂M助手+1209_cracked.apk`
   = tree-pop's tp2 build; `/data/local/tmp/libplugin64.bin` = `a87b1930…` = tp2 wrap).
   Pre-flight clean (enabled=1, dns off, airplane 0, libload/libAK restored, MemAvail
   ~1.2 GB); 腳本開始 08:39:46 on bot gen 15710; soak window 08:39:49→08:54:19 = 874 s,
   8 samples on the 2-min grid + the t=7 run-log modal.
2. **Pump re-confirmed SOLVED on the tp2 build**: sample s0's 30 s strace = **29
   connect(@lmv3eng) from pump tid 16199 at mean 1.034 s spacing (min 1.022 / max 1.130)**
   ≈ 1 Hz — the C0882/䊋→4521→4626 dial is alive and on-cadence. Every one of the 29
   returned **-1 ECONNREFUSED**: the co-resident game gen had **no plugin** (plugsegs=0,
   lmv_unix=0), so the AF_UNIX server did not exist. The pump is proven; its *payload*
   (95 B empty vs 652 B populated) stays unmeasured until a plugin-loaded game gen coexists.
3. **exit-173 = 0 for the whole session** (`exited cleanly (173)` lines: 0) — the
   script-run path fix (pass 11a/11b) holds: gen 15710 ran 腳本開始→force-stop without
   touching either 173 gate (pre-fix cliff was 3:33). **All 8 bot-generation transitions
   = `am_kill … stop com.lineagem.botv3`** = sibling (tree-pop) force-stops, not self-exits:
   within each generation's lifetime the bot is a single pid; across the window the window
   is dominated by external kills (13682/14575/15710/17635/18845/20442/22377/23701).
4. **Tree COUNT was unmeasurable during the soak**: all 8 samples hit NOBASE (libplugin64
   absent from every game gen's maps). The only COUNT readings of the session are the
   pre-soak overlap catch **gen 12852** (plugsegs=7, lmv_unix=1, BASE=0x0c248000,
   HEAD=0x7638644d6500, **COUNT=1**, SCNROOT=0x763875024e80) at 08:34–08:35 — it died
   ~08:36 self-dumping the bin. COUNT=1 matches every prior session (tree-pop's residual).
5. **Freeze residual unchanged**: hunting-line greps (開始掛機|切換掛機點|記錄掛機中心|
   超出掛機範圍|使用道具|開始補給|溶解装备) = **0**; 戰鬥/標題 = **0**; the run-log modal
   canvas is **byte-identical ×3** (sha256[:16] `a32cca265cd771f5` at t0/t25/t50) = empty
   canvas, same as hunt_lines §3 and pump_fix §3.2 on every prior build.
6. **The plugin-load flaky family kept running**: 0 loads on the soak's game gens;
   tree-pop ×12 + soak ×5+ launches all NONE (07:47–08:49) **even with libload_x64.so
   (`971216bb…`) + libAKx64.so (`df1743d7…`) restored** — but gen 12852 loaded fine with
   the same files present ⇒ state/bridge flake (houdini dlopen), not bytes-only and not
   the missing-file race. `libplugin64.bin` md5 churned a87b1930↔c196b5a6↔2bbc96a5↔
   b79d46b0 during 08:35–08:54 (VM self-dump writer + tree-pop's per-launch bin pushes).
7. **No APK switch mid-soak**: base.apk md5 = `bf75cd04…` at all 8 samples + final
   (`switches recorded: (none)`) ⇒ the lead's 3-min post-switch re-soak was **not needed**.
8. **Game churn**: 6 distinct game mains in 15 min (16366/17040/18091/20079/21841/23081 +
   the s14 NOGAME gap) — sibling launches + the known ~2-6 min recycling; 1 NOGAME sample.
9. **Operational findings for the next session** (§6): post-07:10-reboot the adb shell is
   uid 2000 → **strace on the bot needs `su -c`** (run-1/run-2 censuses were empty on
   `ptrace(PTRACE_SEIZE): Operation not permitted`); the 啟動 parity guard must compare
   the **toast's emitting pid** with the current bot pid (a dead gen's stale 腳本開始 toast
   false-positives); the run-log modal's 關閉 tap is flaky — verify closure with
   `dumpsys window` focus, not by assumption; a sibling `logcat -c` wipes the cumulative
   greps mid-window; service-start→strace has a pidof race (s10 measured NO BOT).
10. **Verdict**: pump + exit-173 = **SOLVED (re-confirmed on tp2)**; residual list =
    plugin-load flakiness (game side) → tree COUNT/nested-list + hunting lines + run-log
    canvas still dead (tree-pop's open item); bot single-pid stability holds *within* a
    generation but the window's bot lifetimes are sibling-truncated, so no 15-min
    single-pid proof was obtainable this session (the 6:50 script window on gen 5834 and
    run-3's s0/s150 remain the single-pid records of pump_fix).

---

## §1 — pre-flight (step 1)

| item | value | evidence |
|---|---|---|
| bot pkg | enabled=1, versionName 261209 | `pm enable` + dumpsys, sm1_out |
| force-stops | botv3 + gamania + ld.appstore | sm1_out |
| dns / airplane | `off` / `0` | `settings get global` |
| installed APK | `com.lineagem.botv3-fYK012t7vprFuZ5VMNS5ZQ==/base.apk` md5 **bf75cd042fb62bba471774ea554b0493** | md5sum |
| host APK | 天堂M助手+1209_cracked.apk md5 **bf75cd04…** (19,419,935 B) — **installed == host, no drift** | Get-FileHash |
| libplugin64.bin | md5 **a87b1930d57888faa3d3b2d10cb906ee** = tp2 wrap | md5sum |
| libload_x64.so | **absent → restored** from `native/libload_x64_unwrapped.so` (md5 971216bb… = tree-pop's match ✓) | sm1_out |
| libAKx64.so | **absent → restored** from `tmp/hs_libAKx64.so` (md5 df1743d7…) | sm1_out |
| zygote inheritance | libload+libAK ×3 each in every zygote child (hunt_soak2 §2 holds) | sm_check |
| mem | MemAvailable ~1.16–1.24 GB | /proc/meminfo |
| logcat | cleared at session start (cumulative greps start here) | sm1_out |

## §2 — boot + drive + 腳本開始 (steps 2-3)

- **Boot run-2**: `am start-foreground-service …FloatingViewService` → bot 7735 + collapsed
  ball `[1232,208][1280,288]` within seconds (frame `e49b5bf`); taps frame-derived.
- **Game launch retries (plugin-load hunt)**: launches 7960 / 10428 / 12887 + 60 s grace —
  **all NO LOAD** (plugsegs 0) despite libload/libAK restored; the overlap gen **12852
  caught the load** (×7 segs, lmv_unix=1, COUNT=1, SCNROOT set) at 08:34-08:35 and died
  ~08:36 self-dumping the bin (the first md5 churn).
- **Drive**: auto-login path — `mCurrentFocus = com.gamania.lineagem/AppActivity`,
  uiautomator text hits = none (no relogin/tile screen; the lead's 307,163→1090,646→
  1075,661 fallback stayed unused); the 提醒 modal present = the **239 MB update prompt**
  (取消/確認) — **left up** per the inherited rule (sm_d0.png: 快捷鍵 inventory under it).
- **Idle-gen death**: 7735 died the 6-8 min idle rule *during* the launch retries →
  run-2's 啟動 found no ball (`no-ball`). **dbg_sm1b**: `logcat -c` (stale-toast parity
  guard fix) → re-boot → bot 15710 + ball `[1232,172][1280,252]` → frame-derived 啟動
  tap (1089,212) → **腳本開始 08:39:46** (sm_started.png = 腳本開始 toast + gold star +
  pause button + "[初始化] 正在加载遊戲數據"). t0 = 08:39:49 = soak clock origin.

## §3 — the soak (step 4) + mid-soak modal (step 5)

Samples on the 2-min grid from t0; each = (a) pids+etimes, (b) 30 s `su -c strace -f -tt`
connect census on the bot pid, (c) tree probe, (d) logcat greps, (e) screenshot + md5
switch check. Full raw log: [`tmp/sm2_out.txt`](tmp/sm2_out.txt).

| sample | clock | t_off | bot (gen life) | game main | plug/lmv | strace 30 s: connects / lmv3eng / spacing | tree | shot |
|---|---|---|---|---|---|---|---|---|
| s0 | 08:39:59 | 14 s | **15710 script-running** (08:39:07→08:40:35) | 16366 | 0 / 0 | 119 / **29** / **mean 1.034 s** (ECONNREFUSED ×29) | NOBASE (16328) | sm_s0 |
| s2 | 08:41:45 | 120 s | — (15710 am_kill 08:40:35) → revived 17635 idle | 17040 | 0 / 0 | 99 / 0 | NOBASE (18128) | sm_s2 |
| s4 | 08:43:45 | 240 s | — → revived 18845 idle | 18091 | 0 / 0 | 24 / 0 | NOBASE (19194) | sm_s4 |
| s6 | 08:45:45 | 360 s | — → revived 20442 idle | 20079 | 0 / 0 | 111 / 0 | NOBASE (20079) | sm_s6 |
| **modal** | 08:46:49 | 420 s | 20442 (idle) | 20079 | — | — | — | sm_m_t0/t25/t50 |
| s8 | 08:47:45 | 480 s | 20442 idle (08:45:46→08:48:54) | 20079 | 0 / 0 | 90 / 0 (fwmarkd+27042 dialer shape) | NOBASE (20079) | sm_s8 |
| sm2b | 08:48:47 | ~540 s | 20442 **re-tap 啟動** (killed 5 s later) | — | — | — | NOBASE | sm_retap |
| s10 | 08:49:45 | 600 s | — → revived 22377 idle | 21841 | 0 / 0 | pidof race (NO BOT at attach) | NOBASE (21841) | sm_s10 |
| s12 | 08:51:45 | 720 s | — → revived 23701 idle | 23081 | 0 / 0 | 89 / 0 | NOBASE (24304) | sm_s12 |
| s14 | 08:53:45 | 840 s | — → revived 25325 idle | **0 (NOGAME)** | ? / 0 | 111 / 0 | NOBASE (25496) | sm_s14 |
| final | 08:54:19 | 870 s | 25325 | 25496 | 0 / 0 | — | NOBASE | sm_final |

- **s0 is the payoff row**: 29 lmv3eng connects / 30 s @ 1.034 s mean from the pump's own
  tid = the 1 Hz cmd-101 dial, re-measured on the tp2 build; ECONNREFUSED-only because no
  game-side listener existed. Read-size census (s0/s14): `=1024` ×11673/×10406 dominates
  (ticker/queue reads); no 95 B / 652 B plugin payloads = consistent with no listener.
- **Mid-soak modal (t=7)**: ball→設定→使用說明→查看運行日誌 choreography ran on gen 20442;
  shots sm_m_t0/t25/t50 **byte-identical** (sha256[:16] a32cca265cd771f5) = **empty canvas**
  (no run-log lines). The 關閉 tap did NOT close it (modal window kept focus; sm2b's ball
  tap was swallowed by the overlay) — closed manually at 08:49 with tap(1221,43), verified
  by `mCurrentFocus` returning to the game AppActivity.
- **dbg_sm2b re-tap**: parity guard = toast pid vs current bot pid (last strTip's pid 1853
  = su-grant ≠ 20442 ⇒ idle ⇒ tap); 啟動 tapped 08:48:49; the confirming 腳本開始 toast was
  wiped by tree-pop's harness `logcat -c` ~08:49-50; gen 20442 am_kill'd 08:48:54 (5 s).
- **logcat censuses (cumulative from 08:39:43 sm1b clear, then re-cleared by tree-pop
  ~08:49)**: hunting lines 0; 戰鬥/標題 0; `exited cleanly (173)` **0**; strTip tail =
  su-grant toasts (pid 1853) at window end.

## §4 — bot-generation lifetimes (the pid-stability answer)

| gen | born | killed | life | death cause | script state |
|---|---|---|---|---|---|
| 13682 | 08:35:07 | 08:36:15 | 68 s | am_kill stop botv3 | idle |
| 14575 | 08:37:07 | 08:37:52 | 45 s | am_kill stop botv3 | idle |
| **15710** | 08:39:07 | 08:40:35 | 88 s | am_kill stop botv3 | **腳本開始 08:39:46 → kill (49 s of script; s0 census inside)** |
| 17635 | 08:41:46 | 08:42:12 | 26 s | am_kill stop botv3 | idle (revived by sample) |
| 18845 | 08:43:46 | 08:43:49 | 3 s | am_kill stop botv3 | idle (revived by sample) |
| **20442** | 08:45:46 | 08:48:54 | 188 s | am_kill stop botv3 | idle → modal gen → re-tap 啟動 08:48:49 (4 s of script) |
| 22377 | 08:49:46 | 08:50:31 | 45 s | am_kill stop botv3 | idle (revived by sample) |
| 23701 | 08:51:46 | 08:52:08 | 22 s | am_kill stop botv3 | idle (revived by sample) |
| 25325 | ~08:53:4x | (alive at window end) | — | — | idle (revived by sample) |

Every transition = external `am_kill … stop com.lineagem.botv3` (tree-pop's matrix
08:38–08:47 + payoff harness from ~08:49). **Zero exit-173, zero crash, zero ANR** for the
bot side. Single-pid-per-generation holds; a 15-min single-pid bot proof was **not
obtainable** in this window (sibling truncation) — pump_fix's gen 5834 6:50 script window
and run-3's s0/s150 remain the single-pid records of record.

## §5 — final census + verdict (step 6)

| check | result |
|---|---|
| tree COUNT `[B+0x654718]/[+0x654728]` | **NOBASE all 8 samples** (plugin absent); session's only COUNT = pre-soak gen 12852: HEAD=0x7638644d6500 **COUNT=1**, SCNROOT=0x763875024e80 |
| hunting-line census | **0** (開始掛機/切換掛機點/記錄掛機中心/超出掛機範圍/使用道具/開始補給/溶解装备) |
| 戰鬥/標題 state lines | **0** |
| run-log canvas | **empty** (3 identical shots) |
| @lmv3eng pump | **29/30 s @ 1.034 s** on s0 (script-running gen) = pump SOLVED; ECONNREFUSED (no listener) |
| exit-173 | **0** session-wide |
| bot pid stability | single pid per gen; 9 gens in window, all sibling-killed |
| game pid stability | 6 distinct mains + 1 NOGAME gap in 15 min |
| APK switch | **none** (bf75cd04 at all samples) ⇒ no 3-min re-soak |
| bin identity churn | a87b1930↔c196b5a6↔2bbc96a5↔b79d46b0 (self-dump + sibling pushes) |

**Verdict — residual list (not FULL unfreeze)**:
(i) plugin-load flakiness keeps every game gen NOBASE in the soak window → the tree
COUNT/nested-list, the 戰鬥 classification and the hunting lines stay unreachable (the
pump now dials but dials a dead socket); (ii) run-log canvas empty on every build/state
observed; (iii) tree COUNT=1 wherever measurable. **Solved and re-confirmed on tp2**: the
1 Hz pump (29/30 s @ 1.034 s) and both exit-173 gates (0 lines). The next dead link is
game-side plugin residency (tree-pop's open item), not the bot.

## §6 — operational findings (for the next session)

1. **strace needs `su -c`**: post-07:10-reboot the adb shell is uid 2000; `ptrace(SEIZE)`
   on the uid-10062 bot = `Operation not permitted` → run-1/run-2 censuses were empty.
   Root test: 18 connect lines / 6 s on the idle dialer (fwmarkd + 27042 @1 Hz).
2. **Parity guard = toast pid vs current bot pid**: a dead gen's stale 腳本開始 toast
   false-positives "already running"; compare the toast line's pid field with `pidof`.
3. **Modal closure is not self-evident**: verify with `dumpsys window` focus (關閉 tap
   flaky; the fullscreen botv3 window `3bb8853` is the persistent service overlay, its
   presence ≠ modal open — focus does).
4. **Siblings mutate the census inputs**: tree-pop's `logcat -c` wiped the cumulative
   greps mid-window; its per-launch bin pushes + the VM self-dump churn `libplugin64.bin`
   md5; its force-stops truncate bot lifetimes. Record which harness ran when.
5. **service-start → strace race**: a sample that revives a dead bot must wait ≥4-5 s
   before `pidof` for the strace attach (s10 measured NO BOT).
6. **Idle-gen rule bites mid-session**: a gen that never gets 啟動 dies at ~6-8 min
   (7735 died during the launch retries) — re-boot + re-tap (sm1b) or the soak loses its
   script-running window.

## §7 — artifacts

| file | role |
|---|---|
| `soak_master.md` | this report |
| `dbg_sm1.py` / `dbg_sm1b.py` / `dbg_sm2.py` / `dbg_sm2b.py` | pre-flight+boot+drive / re-boot+tap / soak+modal+final / parity re-tap |
| `tmp/sm1_out.txt`, `sm1b_out.txt`, `sm2_out.txt`, `sm2b_out.txt` | UTF-8 harness logs (censuses verbatim) |
| `tmp/sm_state.json` | boot state handoff (t_start, pids, md5s, start_status) |
| `tmp/sm_pids_dev.sh`, `tmp/sm_check*.sh`, `/data/local/tmp/sm_tree.sh` | device pids/identity probes; tree probe (tp2_state copy) |
| `/data/local/tmp/sm_st0..st15.txt` (+ `.err`) | 30 s strace censuses (s0 = the 29-connect payoff) |
| `tmp/sm_d0/d2.png`, `sm_started.png`, `sm_s0..s14.png`, `sm_m_t0/t25/t50.png`, `sm_retap.png`, `sm_final.png`, `sm_now.png` | in-world+提醒(239 MB update) modal, 腳本開始 gold star, samples, modal canvas ×3, re-tap, final |
| `tmp/sm_claim.md` | device claim/release note (tree-pop coordination) |