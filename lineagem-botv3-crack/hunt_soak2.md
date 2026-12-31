# hunt_soak2.md — the bot-survival + libload-trigger session

**Date**: 2026-12-16, 04:34–05:1x CST. **Device**: emulator-5556 (LDPlayer9, 1280×720@240,
x86_64 + houdini), adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`, root `su -c`.
**Task** (lead delegation): pre-flight → launch strace (libload trigger) → bot survival
(splash→ball→啟動→腳本開始) → payoff (connect@lmv3eng / unix / tree / run-log / 5-min soak)
→ death diagnosis → this report. **Siblings on device**: `text-sens` (04:34–04:45, v5b matrix +
handoff), `hunt-final` (takes device ~05:05 for its §13 phase).

---

## §0 — 10-line summary

1. **Pre-flight clean + two restores**: botv3 enabled=1; force-stop botv3+gamania+ld.appstore;
   `private_dns_mode off`; airplane 0. `libload_x64.so` md5 `971216bb…` ✓ (hunt_final's restore
   held). **`libAKx64.so` was absent** → restored from libload's embedded blob (file off
   0x96060, 176,848 B, machine 62, md5 `df1743d7…`; tmp/hs1_libak.py) and pushed. Device
   `libplugin64.bin` = `ed48ad08…` = **v5/v5b** (text-sens's 04:34 runtime dump; K2-dec → ELF
   `fcb63ae3…` = v5b .so) — kept (v4b AND v5b both SURVIVED text-sens's bot-less matrix).
   Installed APK md5 `9204b646…` = v4b build; **host `天堂M助手+1209_cracked.apk` has drifted**
   (9728c1dc…, 19,419,679 B ≠ installed 19,419,680 B) — the workspace apk is NOT what's installed.
2. **The libload trigger gap (hunt_final §7) is a MEASUREMENT gap, resolved**: four strace
   generations (3464/4876/5615 game-level from birth; 6639 = zygote64 `-f` from pre-fork,
   787 lines) show **zero** /data/local/tmp hits — because **zygote64 (pid 1360) itself maps
   libload_x64.so ×3 + libAKx64.so ×3** @763875e42000–763875f9c000 and **every zygote child
   inherits the mapping by COW** (settings 27652, ld.appstore 3143, gms.unstable 11291, gapps
   11366, calendar, partnersetup, defcontainer, keychain, tts, bluetooth, process.media,
   gallery3d, vending ×2, the game…). The game never opens those files; game-level straces are
   blind to them by construction.
3. **The game-side plugin step = the hooked `native_bridge3_loadLibraryExt`**: logcat `V libnb`
   shows the game's main thread calling it on `/data/local/tmp/libplugin64.so` — 4927 @04:41:29
   → **0x0 twice** (then liblineage_sharedcpp.so + libncgm load fine @04:41:33–34); 6068 @04:43:43
   enter ×2 (no plugin in maps); **3867 (04:38:04–04:39:07) = the generation where the plugin
   LOADED**: fd 66 → socket:[5824818] = `@lmv3eng` in /proc/net/unix (RefCount 2, state 01).
   So plugin load is per-run flaky (text-sens: v4-run1 8 loads; v4-run2/v4a/v4b/v5b-r1 all 0x0) —
   the 0x0 is the houdini load of the 13-phdr ARM64 plugin ELF failing, not a missing trigger.
4. **Bot survival — the activity path still dies, the SERVICE path lives**: MainActivity =
   0.40–0.48 s lifetimes (events 26008→26336 churn; zygote strace: main `exit_group(173)`,
   helpers `exit_group(0)`/`(2)`; logcat `Process 30009 exited cleanly (173)`; no FATAL, no
   tombstone; splash captures 17.8–18.1 KB blank; su-grant toast per instance from pid 27652).
   **BUT `am start-service com.lineagem.botv3/.service.FloatingViewService` produced the first
   surviving bot process of the whole hunt series**: pid 2608 alive 01:14→01:48+ (still alive at
   session end), ServiceRecord `b0d2e54` ACTIVE. The killer gate is on the **activity/splash
   path**, not in libhelper/process init.
5. **The ball overlay still never materialises** (the missing link): 24×5 s poll of
   `dumpsys window windows` for a bot window with a frame = none while the service lives;
   focus stays on the game → menu → 啟動 → 腳本開始 → run-log path still unreached.
6. **Game side stable + in-world**: 6639 held 06:14+ with zero deaths in window; screen =
   快捷鍵 inventory under modal 提醒 (GetConfig Domain 1706 / Code 100104 SSLHandshake
   aborted — the half-dead auth link); 確認 @ (640,533) tapped (hs_e0). 6639 maps = inherited
   libload+libAK ×3 each; **libplugin64 absent, lmv3eng absent** (this generation's plugin
   dlopen = the 0x0 case).
   **End**: 6639 died 04:51:39 by external **SIGKILL** (`Process 6639 exited due to signal (9)`,
   AMS `has died: fore TOP`) after **~7 min single-pid in-world, zero self-exits**; coreservice
   did NOT restart it (focus = com.ldmnq.launcher3 at session end).
7. **connect(@lmv3eng) 30 s strace on the surviving bot (2608, 13 threads) = 0 lines** — no
   connect/send/sendto at all; the prog5 dialer never starts on the service path either
   (run-loop/heartbeat not kicked without the activity/ball).
8. **Tree count not obtained again**: p33_state aborts on empty BASE (no libplugin64 in 6639
   maps); count stays 1-era unverified.
9. **Run-log view / hunting lines not captured** (no ball → no 設定→使用說明→查看運行日誌).
10. **Verdict**: trigger gap closed (zygote inheritance + flaky nativebridge dlopen); bot
    survival half-closed (service lives, activity dies at 173 in <0.5 s); ball overlay is now
    the single top gap; 5-min soak = game-side only (§6).

---

## §1 — pre-flight (step 1)

| item | value | evidence |
|---|---|---|
| adb devices | emulator-5556 `device` (+ idle 5558) | `adb devices` 04:34 |
| bot pkg | enabled=1 after `pm enable`; versionName 261209 | hs2_preflight |
| game pkg | versionName 1.8.68; dir com.gamania.lineagem-QPDdLY4gfYPLFjTYlrzG1w== | hs2_preflight |
| dns / airplane | `off` / `0` | `settings get global` |
| libload_x64.so | md5 `971216bbaaf7cb1ff1879860b4bd4d4a` ✓ present (hunt_final 04:30 restore held) | md5sum |
| libAKx64.so | **absent** → restored: libload embedded blob @file 0x96060, 176,848 B, ELF machine 62, md5 `df1743d71253979a629f0e81a1b3f88b` → `/data/local/tmp/libAKx64.so` | tmp/hs1_libak.py; md5sum |
| libplugin64.bin | present, md5 `ed48ad08448ad5c2dea8ec2527fb78b8` = **v5/v5b** (decrypted/libplugin64_v5.bin == _v5b.bin; K2-dec → ELF `fcb63ae3…`); text-sens 04:34 VM self-dump; kept | md5sum + K2 round-trip |
| installed APK | md5 `9204b646401b3d2d4f41b69f4741f38d` = v4b build (hunt_final §1); /data/app dir `com.lineagem.botv3-HBNRhn5mpCYyWLZn3Nu_Bg==` | md5sum base.apk |
| host apk drift | 天堂M助手+1209_cracked.apk = `9728c1dc…`, 19,419,679 B ≠ installed 19,419,680 B | Get-FileHash |
| mem | MemAvailable ~1.07 GB, MemFree ~792 MB | /proc/meminfo |
| note | game auto-respawns ~0.5–2 s after force-stop (coreservice); am_kill reason `stop com.gamania.lineagem` = force-stop calls | events buffer |

## §2 — launch trace (step 2): who looks for /data/local/tmp/libload*?

| gen | pid | trace | window | instance life | /data/local/tmp hits |
|---|---|---|---|---|---|
| hs3 | 3464 | `-f` from birth (iter 1), openat,open,access,stat,lstat,newfstatat,faccessat | 60 s | **self-died 21 s** (SIGKILL all threads 04:37:50.97; am_proc_died) | **0** (only /data/local/cfg-ynidy/app_xpt ×2) |
| hs6 | 4876 | same + unlink,unlinkat | 75 s | **self-died 28 s** | **0** |
| hs7 | 5615 | light: openat,unlink,unlinkat | 60 s | ~57 s | **0** (app_xpt ×2 only) |
| hs8 | 6639 | **zygote64 `-f` from pre-fork** (787 lines, ~70 procs) | 42 s | survived | **0** — yet 6639 maps libload+libAK ×3 each |

**Resolution — the donor is zygote64**: /proc/1360/maps carries libAKx64.so ×3 +
libload_x64.so ×3 (763875e42000-763875e6e000 / 763875ed9000-763875f9c000); a full
/proc/*/maps scan shows **identical ranges in every zygote child** (settings 27652,
ld.appstore 3143, gms.unstable 11291, e.process.gapps 11366, providers.calendar 1995,
partnersetup 2025, defcontainer 28917, keychain 28980, tts 30208, bluetooth 30303,
process.media 5703, gallery3d 703, vending 823/912, game 6639…). Core 5428 = 0 hits.
⇒ The "who dlopens libload" question inverts: **nobody in the game dlopens it** — the mapping
is inherited from zygote at fork (LDPlayer-side injection into zygote; the live-path mapping in
zygote post-04:30-restore means the injector re-ran after the restore — actor unconfirmed,
candidates core 5428 / ld.appstore). hunt_final's "(deleted)" maps = old inode replaced under
the mapping; the settings-process maps observation = same inheritance.
**The game's own contribution** (the real trigger): logcat `V libnb` on the game main thread —
`native_bridge3_loadLibraryExt /data/local/tmp/libplugin64.so` → **0x0** (4927 ×2 @04:41:29.659/
.675; 6068 enter ×2 @04:43:43.957/.972) or **success** (3867: fd 66 → socket 5824818 =
@lmv3eng). avc `denied {remove_name,unlink} libplugin64.so` (shell_data_file, permissive=1) =
libload's post-dlopen remove — benign. After the plugin attempt, liblineage_sharedcpp.so
(04:41:33.692 → 0x763872297060) and libncgm.so load fine → the 0x0 is plugin-ELF-specific
(houdini, 13-phdr ARM64), not a broken bridge.
**Gap report**: (i) measurement gap closed (inheritance); (ii) real gap = flaky plugin dlopen
(0x0 vs success per run — text-sens §5.3); (iii) traced generations self-die at 21–28 s
(untaced peers live 60 s–6 min+) — strace/ptrace friction on the early game, secondary.

## §3 — bot survival (step 3)

- **Splash polls (hs10a)**: `am start .MainActivity`; t=45/90/135 s → pids 12919/18473/24103,
  each ETIME 00:00 at poll; window list = `Splash Screen com.lineagem.botv3` only;
  mCurrentFocus=null; `dumpsys activity services` = (nothing); captures hs_b1-3 =
  17,851/18,083/18,083 B = blank splash theme (same as hunt_final z1–z3).
- **Churn cadence (hs11)**: events am_proc_start→died pairs 0.40–0.48 s (26008→26061→26120→
  26174→26229→26282); coreservice re-starts MainActivity each death. zygote strace:
  `exit_group(173)` on the main pid (29845), helpers `exit_group(0)`/`exit_group(2)` ×2;
  logcat `Zygote: Process 30009 exited cleanly (173)`; **no FATAL / AndroidRuntime exit /
  tombstone** on bot pids; su-grant toast `超級使用者授予了「天堂M助手+」` from pid 27652
  (com.android.settings) every ~0.5–1.5 s = per-instance su grant immediately pre-death.
- **Bin churn check**: /data/local/tmp/libplugin64.bin md5 ed48ad08 before AND after = no VM
  self-dump (bot instances never reach the plugin VM).
- **Retry trick (hs12/hs13/hs14)**: `am force-stop` + `am start-service
  com.lineagem.botv3/.service.FloatingViewService` → **pid 2608 SURVIVES** (00:48 → 02:54+ at
  session end; ServiceRecord b0d2e54 active, processName=com.lineagem.botv3) — first living bot
  process of the hunt series. **But no bot window with a frame ever appears**: full 24×5 s poll
  (t=5…120 s) = zero bot overlay windows while 2608 aged 01:13→02:54; focus stays on the game
  → ball overlay missing → menu/啟動/腳本開始 unreachable (hs_d0.png = 396 KB game screen,
  no overlay; hs_d1 absent = no ball to tap).
- Verdict: **service path survives, activity path dies at 173 in <0.5 s; ball overlay is the
  missing link between a live service and the 啟動 UI.**

## §4 — payoff matrix (step 4)

| check | result | evidence |
|---|---|---|
| game in-world, stable | **YES** — 6639 held 06:14+, 0 deaths; 快捷鍵 inventory + modal 提醒 (1706/100104 SSLHandshake aborted); 確認 (640,533) tapped | hs_c0.png; hs_e0.png; ps |
| (a) strace 30 s connect(@lmv3eng) on surviving bot | **0 lines** (no connect/send/sendto; 13 threads, futex-only) | hs15_st.txt |
| (b) /proc/net/unix lmv3eng | **absent** on current game gen (present only on 3867, 04:38–04:39) | hs9/hs13/hs15 |
| (c) tree count [B+0x654718]/[+0x654728] | **not obtained** — p33_state ran after 6639's SIGKILL (NOGAME); pre-death probe target also plugin-less | hs15 tail |
| (d) run-log view + hunting lines | **not captured** — no ball → no 設定→使用說明→查看運行日誌 | hs14 |
| (e) 5-min soak | §6 | — |

## §5 — death anatomy & diagnosis (step 5)

- Signature (unchanged from hunt_final §4): main `exit_group(173)`, helpers 0/2, silent (no
  tombstone/FATAL/ART-exit log), su-grant toast immediately before, lifetime 0.4 s.
- **Which gate kills it now**: NOT libhelper/process init (the same process survives when
  started as a **service** — pid 2608). The 173 exit lives on the **MainActivity/splash path**:
  activity start → splash theme window → native VM inline `exit_group(173)` (<0.5 s) → coreservice
  relaunch loop. The smali-side gates (m4402/m4626 focus fix, sha re-encode, patches 27/28/31/32)
  and the p5 gate pair did not move it; the native VM gate that owns code-173 is reached only
  from the activity/run-loop start, and the run-loop never starts on the service path (hence
  also 0 connect@lmv3eng lines: the dialer is downstream of the ball/啟動 state).
- Therefore: **fixing bot survival = keeping the activity path past its first VM gate, or
  getting the ball overlay from a service-only process** (FloatingViewService registers but
  never adds the floating window — its view-add likely waits on the same run-loop/init state).

## §6 — soak (step 4e)

Game-side only (bot dead on activity path; service bot contributes no dialer): 6639 single pid
~7 min (04:44:3x→04:51:39) with zero self-exits, in-world under modal throughout; bot service
2608 alive across the same span (00:48→02:54+) — the longest clean co-resident window of the
hunt series. Ends by external SIGKILL (signal 9), not by the exit-173 loop. Plugin absent this
generation (0x0 case). No bot-driven soak possible (ball missing). Soak verdict = **game stays
in-world ~7 min, no exit loop, with v5b bin + restored libAK/libload**; accumulation of
hunting lines unobserved.

## §7 — verdicts & next steps

1. **Trigger gap CLOSED**: libload/libAK = zygote-inherited mappings (all strace generations
   blind to them); game-side trigger = hooked loadLibraryExt(libplugin64.so), flaky 0x0/success
   per run (3867 = success generation with lmv3eng).
2. **Bot survival HALF-CLOSED**: service-start path = first living bot process; activity path
   still exit-173 <0.5 s. Next: trace/patch the activity-path VM gate (the code-173 emitter),
   or make FloatingViewService add its overlay without the run-loop.
3. **Ball overlay = top open question** (service alive, window absent) — gates 啟動/腳本開始/
   run-log/hunting lines and (via the run-loop) the 1 Hz dial.
4. Plugin dlopen 0x0 (houdini, 13-phdr ELF) = text-sens's open question; v5b descriptor-pair
   fix did not make it deterministic in this session (0x0 on 4927/6068/6639; success on 3867).
5. Re-run p33_state tree probe on a **success generation** (plugin in maps) for the count.

## §8 — artifacts

| file | role |
|---|---|
| hunt_soak2.md | this report |
| tmp/hs1_libak.py, tmp/hs_libAKx64.so | libAK blob extract (md5 df1743d7…) |
| tmp/hs2_preflight.sh … tmp/hs15_payoff_lite.sh | session probes |
| tmp/hs3_strace.txt, hs6_strace.txt, hs7_strace.txt, hs8_strace.txt, hs11_z.txt, hs15_st.txt | strace captures |
| hs_s0.png (black+su toast), hs_s1.png, hs_b1-3.png (blank splash), hs_c0.png (in-world+modal), hs_c1/hs_d0/hs_e0.png | session screenshots |
| tmp/hs_device_libplugin64.bin | pulled device bin (= v5b) |

## §9 — handoff state (for hunt-final, ~05:05)

- Installed APK md5 `9204b646401b3d2d4f41b69f4741f38d` = **v4b build**; device tmp
  libplugin64.bin md5 `ed48ad08448ad5c2dea8ec2527fb78b8` = **v5b** (kept; both survived matrix);
  libload_x64.so 971216bb… + libAKx64.so df1743d7… present.
- **Game: absent** — 6639 SIGKILLed 04:51:39 (~7 min in-world), no coreservice restart,
  focus = com.ldmnq.launcher3 → your §13(b) launch strace starts from a cold game (good).
- Bot service pid 2608 alive (FloatingViewService, no ball overlay); no lmv3eng at handoff;
  host cracked.apk drifted (9728c1dc) vs installed (9204b646).
- Session device scripts live in /data/local/tmp as hs2…hs15; strace captures hs3/hs6/hs7/hs8
  + hs15_st.txt (0 lines) remain on device for re-grep.
