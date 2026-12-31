# pass17_teardown.md — the pass-17b/17c teardown pair DEVICE-FIRED + the 18b/18c-d close bridge; modal = service-lifetime contract pinned

> Subagent `pass17-teardown` (parent `lead`). Workspace `C:\Github\lineageM_agent`.
> Closes modal_drop_fix.md §6 residual (i)/(2): the pass17b (onDestroy Ḃ capture)
> + pass17c (onCreate Ή/ጽ restore) pair was statically-audited-only — no service
> teardown happened in the verify windows (pid stayed 427 through md2/md3/md4).
> This pass device-fires it on **emulator-5556** (build **A8BDE373FC1D418BD43D82B182877D39**
> = sd4 + pass16b + pass17 + pass18; bot pid 8760 → 19771 → 3661 across the run),
> plus the pass18b (㝪 Z-restore) / 18c-d (ḃ mirror) machinery and the five-path
> matrix (停止 / force-stop / in-process recreate / game relaunch / guest reboot).
> Scripts `dbg_p17t1.py` (matrix) + `dbg_p17t2.py` (instrumented stop/start probe)
> + `dbg_p17t3.py` (clean pair) + `dbg_p17t4.py` (z-bump probe) +
> `dbg_p17t5.py` (THE differential); logs `tmp/p17t1..5_out.txt` + `tmp/p17t7_out.txt`.

## §0 — 10-line summary

1. **Static verdict — the trigger conditions**: 17b (onDestroy capture @24384)
   fires on EVERY FloatingViewService.onDestroy (in-process stopService/stopSelf
   OR process death); 17c (onCreate restore @23877) fires on every service
   onCreate **iff the static `Ḃ` is true AT THAT MOMENT** — and `Ḃ` is a
   PROCESS-scoped static (pass17a @91): it survives an in-process
   destroy→create, but RESETS to false on process death. The floating service
   has NO activity → no config-change recreation exists; the panel/ball are
   WindowManager windows owned by the service (ᱞ @2163), rebuilt per generation
   (super.onCreate → ᱭ+ᱞ → ᤑ → 㜴 builds ݭ GONE). The modal is 䀂's child:
   service death = both windows removed (ⶮ/ढ.onDestroy @776) = the modal dies
   with the generation (the 䃐 writer exists only inside a generation).
2. **The stoppath was shell-denied**: the manifest declares
   `<service .../>` with NO exported attr → the service is NOT exported →
   plain `am stopservice` / `am start-foreground-service` from uid 2000 (shell)
   are **Permission-Denied no-ops** ("Accessing service ... not exported from
   uid 10062", 4× in the p2/p2ctl logcat window). The FIRST run's p2/p2ctl were
   therefore vacuous. `su -c "am stopservice ..."` (root) WORKS → the in-process
   pair is device-fireable without a rebuild.
3. **Path (a) 停止 via ball menu (腳本結束)**: script-only stop — the service
   SURVIVES (pid 8760 unchanged, ball window present via dumpsys, star
   dim→bright on 啟動, strTip 腳本結束 @20:34:21 + 腳本開始). 17b/17c do NOT
   fire (no destroy). Modal: 124-line census → xf fresh-open **124 == 124
   EQUAL**; VerifyError 0.
4. **Path (b) force-stop (process death)**: pid 8760 → [] → ball + modal GONE
   (super.onDestroy removes both windows) → boot (7 attempts ≈ 2 min — the
   shell-start no-op + MainActivity dialog flow) → ball back, **modal NOT auto
   re-shown** (Ḃ reset with the process) → MANUAL reopen = 1 line (new-gen
   啟動遊戲); xf 1 == 1 EQUAL. Contract pinned: **modal = service-lifetime-bound;
   post force-stop = manual reopen**.
5. **Path (b′) in-process service stop/recreate (THE 17b+17c fire)** —
   `su -c am stopservice` with the modal open (pre-stop dump pin
   modal=True panel=True → ݭ VISIBLE via 䃐): service record gone + ball
   window gone + **pid SAME (3661)** → 17b captured Ḃ=TRUE in-process.
   `su -c am start-foreground-service` → new generation (BALL3P "onCreate:
   init TRUE → continue" / "m7051 enter" / "super.onCreate returned" /
   "guard: reached ball_present" @21:06:05, same pid) → 17c sees Ḃ → posts
   ጽ → 䃐(ݭ) → **route-1 CONFIRMED: ball window jumps ABOVE the panel
   window immediately after onCreate (dumpsys z: ball=1 panel=3 = the pass18a
   bump = 䃐's signature) + the modal is INSIDE the opened panel with NO
   查看運行日誌 tap** (p17t5). Control (modal closed at stop): no bump, no
   modal — the Ḃ differential holds. The restored modal re-populates from the
   new generation's 㩳 and grows live: **1 → 5 → 32 lines** (p17t7, fresh
   generation 3607 post-emulator-restart).
6. **Path (c) guest reboot (adb reboot)**: boot_completed=1, bot pids EMPTY
   (no autostart — no BOOT_COMPLETED receiver), ball absent → boot → ball
   back, modal manual reopen = **5 lines (SYS 1 + INIT 4** — the new generation's
   own boot log); star bright; VerifyError 0. Same contract as force-stop.
7. **Path (d) game relaunch (kill game pid)**: bot pid unchanged (service
   SURVIVED) → the bot window chain recedes behind the game relaunch UI
   (dump 2444 B, 0 bot nodes = the R1 drop shape) → the 17d repair (pass-16b
   hook → Ή/ጼ) resurrects panel+modal on the relaunch appends (panel back in
   the dump one poll later) → xf fresh-open **22 lines (1 → 22 growth across
   the relaunch)**; VerifyError 0. The 17d chain fires on rebuilds as designed.
8. **18b/18c-d (close-bridge Z)**: 㝪's sole trigger = the modal 關閉 button
   listener Ή/ᇥ (wired per-generation in 㜴 @60654-60680); ḃ mirror sput =
   㜴's first instruction (every generation). Z contract observed: modal open
   → **BALL-ON-TOP** (pass18a bump inside 䃐; FINAL z = ball idx 1 < panel
   idx 2); modal closed → panel-on-top (default ᱞ order; 㝪 restores on close).
9. **Residuals**: (i) the shell-am denial means the in-process pair is only
   reachable via `su -c` or the in-app paths (MainActivity 㧔 dialog / onCreate
   startService) — a rebuild with `android:exported="true"` would make it
   scriptable from plain adb (deferred); (ii) boot after service death is slow
   (~2 min, 7-8 attempts) — the manage-loop/monkey path, not the fix; (iii)
   the 保存設定 (panel-save) flow DROPS the open modal (ݭ GONE) — the p17t4
   pair trap (keep the panel open for pair tests); R2 side-effect re-confirmed;
   (iv) strip windows accumulate across generations (8× [0,693][1280,720]
   after the run — the strip stop ᮄ.ⵢ() doesn't removeView; cosmetic);
   (v) LDPlayer-1 crashed once at ~21:11 under load (relaunched via
   ldconsole; post-dates all pair evidence; §4.3).
10. **Verdict**: residual (i) CLOSED — 17b device-fired (in-process capture,
    pid-same proof, pre-stop pin modal=True), 17c device-fired (ball bump +
    modal-in-panel with NO tap on the recreated generation; control
    differential clean; restored modal grows live 1→5→32), 18b/18c-d exercised
    on every generation + close, and the service-lifetime contract documented
    for the force-stop/reboot paths. The pair's register-budget audit
    (modal_drop_fix §2) now has device backing on all reachable trigger
    classes.

## §1 — Static recap: the exact trigger conditions

All line numbers in `smali_out_261216/com/lineagem/botv3/service/FloatingViewService.smali`
unless noted. Build = A8BDE373 (pass17 + pass18 present: markers `# pass17a/b/c`
@91/23873/24384, `# pass18a/b/c/d` @69585/18399/95/60579).

### 1.1 17b — onDestroy capture (@24351-24438, `.registers` 3)

```
onDestroy: cancel ᤄ/ᱭ timers → ᮄ.ⵢ() (strip stop) → invoke-super ⶮ/ढ.onDestroy
  (removeView ⵢ ball @793 + removeView 䀂 panel @806 — BOTH windows leave)
→ pass17b: Ḃ = (ݭ != null && ݭ.getVisibility() == 0)   (@24387-24406)
```

Fires on EVERY service destroy. The destroy triggers that exist on-device:

| trigger | mechanism | in-process? |
|---|---|---|
| `stopService` | MainActivity.ㅌ() @2206-2223 — **NO caller in the tree** (dead legacy path) | yes |
| `su -c am stopservice` | root bypasses the not-exported denial (§3.2) | yes |
| plain `am stopservice` | shell uid 2000 → **Permission-Denied no-op** (not exported) | — |
| `stopSelf()` | onCreate init-FALSE branch @23804 (init failure) | yes |
| `am force-stop` / LDPlayer kill / guest reboot | process death; onDestroy best-effort, then the STATIC Ḃ dies with the process | no |

**No config-change path exists**: the floating service has no activity; the
ball/panel/modal are WindowManager windows (ᱞ @2163) owned by the service —
"recreation" = service destroy + create, nothing else.

### 1.2 17c — onCreate restore (@23871-23895, `.registers` 14)

```
onCreate: ... → invoke-super ⶮ/ढ.onCreate (ᱭ strip + ᱞ windows + ᤑ → 㜴 builds ݭ GONE)
→ pass17c: if (Ḃ) post Ή/ጽ(this) on the main looper   (@23877-23893)
→ ጽ.run(): if (Ḃ && ݭ != null) 䃐(ݭ)   (ㅌ/ጽ.smali)
→ 䃐: addAll(㩳)→reverse→join→edt_log_history.setText→ݭ.setVisibility(0)
      → pass18a: ball window ⵢ remove+add = TOP of the window stack
```

Two gates decide whether the restore is OBSERVABLE:
1. **`Ḃ` at onCreate time** — process-scoped: true only after an in-process
   destroy that captured a VISIBLE ݭ (§1.3). After process death: false.
2. **`䀂` visibility** — the fresh 䀂 starts GONE (ᱞ @2399 `setVisibility(8)`;
   v2 = 0x8 leftover from the ball-lp flags block @2234). A ጽ-restored ݭ
   (VISIBLE child) is therefore invisible-in-dump until either (a) the user
   opens the panel (設定 → ጩ → ᇠ → 䀂 VISIBLE), or (b) the next append fires
   the pass-16b hook → Ή/ጼ repair (䀂 GONE→0 + re-adds + 䃐). The restored
   modal's CONTENT = the new generation's 㩳 (instance field — starts empty;
   the 初始化/啟動遊戲 appends fill it).

### 1.3 18b/18c-d — the close bridge + Z mirror

- **18c/d**: `.field public static ḃ` (@95-98) + `sput-object p0` at 㜴()'s
  FIRST instruction (@60579-60581) — fires on EVERY modal build = every
  service generation (ᱞ → ᤑ → 㜴). The mirror lets the static close bridge
  find the current generation.
- **18b**: 㝪 (@18389, static synthetic) = ݭ GONE + `ḃ → 䀂 getParent →
  removeView + addView(ү)` (panel back above the ball). **Sole trigger** = the
  modal 關閉 button (0x7f09007b) listener `Ή/ᇥ.onClick` (@33) wired in 㜴
  (@60654-60680) — i.e. every 關閉 tap, per generation.
- **18a** (for context): the bump inside 䃐 (@69585-69616) — ball window to
  the TOP while the modal is open; 㝪 restores on close. Callers of 䃐:
  䌒 (查看運行日誌 button), Ή/ጼ (17d repair), Ή/ጽ (17c restore).

## §2 — The modal lifecycle contract (pinned by this pass)

```
service generation N:
  onCreate → super → ᱭ (strip) + ᱞ (ball ⵢ + panel 䀂 GONE + 㜴 → ݭ GONE)
           → 17c: Ḃ? → post ጽ → 䃐(ݭ) → ݭ VISIBLE + ball bump
  runtime:  䃐 appends (live) | 㝪 close (ݭ GONE + Z restore)
            | 17d repair on every append while ݭ VISIBLE (䀂 re-show + re-adds)
  onDestroy → timers + strip stop → super (remove ⵢ + 䀂 windows)
            → 17b: Ḃ = (ݭ != null && VISIBLE)          [in-process capture]
  process death → Ḃ resets (static) → next generation's 17c = no restore
            → modal = MANUAL reopen (panel → 使用說明 → 查看運行日誌)
```

**The modal is service-lifetime-bound**: ݭ lives inside 䀂; 䀂's window is
removed only by onDestroy; the 䃐 writer exists only inside a generation.
Post force-stop/reboot the reopen is manual (1/5-line new-gen censuses §3).

## §3 — Device-fire matrix (emulator-5556, build A8BDE373)

| # | path | trigger | service | 17b | 17c | modal result | xf | VerifyError |
|---|---|---|---|---|---|---|---|---|
| a | 腳本結束 via ball menu (停止) | script-only stop | **SURVIVES** (pid 8760) | no | no | unaffected (124 → xf 124 EQUAL) | 124==124 | 0 |
| b | force-stop bot package | process death | gone (pid 8760→[]) | capture transient | **no** (Ḃ resets) | GONE → boot → manual reopen (1 line) | 1==1 | 0 |
| b′ | in-process stop+start (`su -c` am) | service destroy+create, pid SAME | **recreated** (3661) | **YES** (pre-stop pin modal=True → Ḃ=TRUE) | **YES** — ball bump @21:06:06 + modal-in-panel, NO tap (§4) | auto-restored (empty 㩳) → grows live 1→5→32 (p17t7) | — | 0 |
| b″ | plain shell `am stopservice`/`am start-foreground-service` | shell uid 2000 | unchanged | no | no | no-op (Permission Denial ×4) | — | 0 |
| c | guest reboot (adb reboot) | full death | gone → manual boot | no | no | GONE → boot → manual reopen (5 lines SYS1+INIT4) | — | 0 |
| d | game relaunch (kill game pid) | game death only | **SURVIVES** (pid same) | no | no | chain recedes (2444 B dump) → 17d repair resurrects on appends → 1→22 growth | 22 fresh-open | 0 |

Supporting evidence:
- **(a)** strTip `腳本結束` @20:34:21 + `腳本開始` (s30.collect_cycle); star
  0 → 56-57 yellow px (dim → bright); ball window present via dumpsys after
  停止; post-停止 uiautomator dump = 2444 B game-only (the dump-granularity
  shape — the dumpsys window list is the ball's authority).
- **(b)** `p17t_p3_stopped.png` (ball+modal gone) → 7-attempt boot →
  `p17t_p3_booted.png` (ball back) → manual census 1 line `[20:40:51] 啟動遊戲`
  (`p17t_m_p17t_p3_manual`); xf 1 == 1 EQUAL.
- **(b′)** p17t5 log: `pre-stop dump pin: modal=True panel=True` →
  `[pair] AFTER su stop: svc=False ball=False pids=['3661'] (SAME process)` →
  BALL3P 4-line onCreate sequence @21:06:05 (init TRUE / m7051 enter /
  super.onCreate returned / guard ball_present) → `[pair_t0 z] ball=1 panel=3
  -> BALL-ON-TOP (䃐 bump FIRED -> 17c restore ran)` → `panel opened: modal
  inside = True` (NO 查看運行日誌 tap). Control (modal closed at stop):
  `[ctl_t3 z] panel-on-top (no bump)` + `modal inside = False` — the Ḃ
  differential holds. Growth on a fresh generation: p17t7 trend
  `[(0,1),(9,5),(28,5),(47,32),(84,32)]` (初始化/啟動遊戲/更新檢查 appends).
- **(c)** `boot_completed=1, bot pids=[]` (no autostart — no BOOT_COMPLETED
  receiver in the manifest); manual census 5 lines (SYS 1 啟動遊戲 + INIT 4);
  star bright at release.
- **(d)** `hi_ui_p17t_p4_post.xml` = 2444 B / 0 bot nodes (the R1 drop shape
  mid-relaunch) → one poll later the panel is back (`hi_ui_p4_xf.xml` 16.7 KB,
  58 bot nodes) → xf fresh-open 22 lines incl. the relaunch window
  (`[20:42:23] 正在檢查遊戲更新`).

## §4 — The 17c restore route (z-bump + repair probes)

The fresh 䀂 starts GONE (§1.2), so a ጽ-restored ݭ is invisible-in-dump until
the panel opens or an append repair fires. Two direct observables:

- **route-1 (17c direct)**: 䃐's pass18a bump = the ball window jumps ABOVE
  the panel window immediately after the new generation's onCreate (dumpsys
  z-order, no panel open) — the bump is 䃐's signature (only 䃐 re-adds ⵢ).
- **route-2 (16b hook + 17d repair)**: an append (腳本開始 lines via
  start_script) → hook (ݭ VISIBLE gate) → Ή/ጼ → 䀂 re-show → panel+modal
  AUTO-resurrect without any panel tap.

### 4.1 Verdict — route-1 FIRED (p17t5, the clean differential)

| run | ݭ at stop | new-gen z (immediately after onCreate) | modal in panel (no tap) | verdict |
|---|---|---|---|---|
| p17t4 pair (close_panel before stop) | **GONE** (保存設定 flow drops it — §5 residual 3) | panel-on-top (no bump) | — | restore skipped (Ḃ=FALSE) |
| **p17t5 pair (NO close_panel; pre-stop pin modal=True)** | **VISIBLE** | **BALL-ON-TOP (ball=1 panel=3)** | **TRUE** | **17c FIRED** |
| p17t5 control (modal closed at stop) | GONE (關閉 → 㝪) | panel-on-top (no bump) | FALSE | control OK |

The p17t4/p17t3 no-restore runs are explained by the **close_panel step**:
the 保存設定 (panel-save) flow drops the open modal (ݭ GONE) before the
stop, so 17b captured FALSE — the R2 side-effect ("保存設定 drops the open
modal", s30.fresh_census note) re-confirmed as the pair-test choreography
trap. With the panel KEPT open (md2/md3 shape) the pair fires cleanly:
bump + modal-in-panel + (p17t7) live growth 1→5→32.

Route-2 (repair auto-resurrect) stayed event-quiet in the windows (no
append landed while 䀂 GONE — the manage loop's update-check appends are
bursty); it is the same Ή/ጼ machinery p4 already fired on the game-relaunch
appends, so no separate verdict needed.

### 4.2 Installed-build verification (the mechanism IS in the apk)

`tmp/p17t_installed.apk` (pulled base.apk) → classes.dex → baksmali →
`tmp/p17t_installed_smali/…/FloatingViewService.smali`:
`.field public static Ḃ:Z` @19, `.field public static ḃ:…` @21,
`new-instance v0, LΉ/ጽ;` @23865 (17c post), `sput-boolean …Ḃ:Z` @24379+@24386
(17b TRUE/FALSE branches), `Ή/ጼ.smali` + `Ή/ጽ.smali` + `Ή/ᇥ.smali` present.
The no-restore runs were therefore NOT a missing-mechanism artifact.

### 4.3 Environment event — LDPlayer-1 crash (not a fix regression)

At ~21:11 (right after a 腳本開始 under load: 4 service generations + 8 strip
windows + game relaunch) **LDPlayer-1 crashed** (adb devices empty). Recovery:
`ldconsole.exe launch --index 1` → boot → fresh generation (pid 3607) →
p17t7 boot + growth watch (1→32) on the stable device. The crash post-dates
all pair evidence (p17t5 @21:06) and touches no contract line.

## §5 — Verdict table + residuals

| piece | static | device-fired? | path(s) |
|---|---|---|---|
| 17a Ḃ field | pass17a | exercised (write+read across the pair) | b′ |
| 17b onDestroy capture | pass17b | **YES** — in-process capture, pid-same proof | b′ (su -c stop) |
| 17c onCreate restore | pass17c | **YES** — ball bump + modal-in-panel (NO tap) on the recreated generation; control differential clean; grows live 1→5→32 (§4.1) | b′ |
| 17d repair runnable | pass17d | **YES** — game-relaunch resurrect (1→22 growth) | d |
| 18a ball bump | pass18a | YES — ball-on-top while modal open (FINAL z) | a/c/d modal-open states |
| 18b 㝪 Z restore | pass18b | YES — 關閉 taps throughout (close → panel-on-top) | every modal close |
| 18c ḃ mirror | pass18c | YES — every generation (㜴 build) | all |
| 18d sput in 㜴 | pass18d | YES — every generation | all |

**New residuals**:
1. **Not-exported service** → plain-adb stop/start are no-ops; the in-process
   pair needs `su -c` (or the in-app 㧔/onCreate startService paths). A
   rebuild with `android:exported="true"` on the service would make it
   scriptable from plain adb — deferred (no behavior change expected).
2. **Slow post-death boot** (~2 min / 7-8 attempts: shell-start denial +
   MainActivity dialog flow + monkey fallback) — choreography, not the fix.
3. **保存設定 drops the open modal** (ݭ GONE at the panel-save flow) — the
   p17t4 pair trap: a close_panel before the stop made 17b capture FALSE.
   Keep the panel OPEN (md2/md3 shape) for pair tests; the census
   choreography (panel-first + reopen) stays the reliable observable.
4. **Strip-window accumulation**: 8× [0,693][1280,720] strips after the run —
   the strip stop (ᮄ.ⵢ()) doesn't removeView; cosmetic (NOT_TOUCHABLE,
   bottom-edge).
5. **LDPlayer-1 crash** at ~21:11 under load (4 generations + 8 strips + game
   relaunch) — relaunched via `ldconsole launch --index 1`; post-dates all
   pair evidence (§4.3); not a fix regression.

## §6 — Artifacts

| file | role |
|---|---|
| `pass17_teardown.md` | this report |
| `dbg_p17t1.py` / `tmp/p17t1_out.txt` | the matrix (pre/p1/p2/p2ctl/p3/p4/p5/final) |
| `dbg_p17t2.py` / `tmp/p17t2_out.txt` | instrumented stop/start probe (su -c discovery) |
| `dbg_p17t3.py` / `tmp/p17t3_out.txt` | clean pair + control (no murky generations) |
| `dbg_p17t4.py` / `tmp/p17t4_out.txt` | decisive z-bump + repair-route probe |
| `dbg_p17t5.py` / `tmp/p17t5_out.txt` | THE clean differential (pair WITHOUT close_panel) — 17c FIRED |
| `tmp/p17t7_out.txt` | fresh-generation growth watch (1→5→32, post emulator restart) |
| `tmp/p17t_installed.apk`, `tmp/p17t_installed_classes.dex`, `tmp/p17t_installed_smali/` | installed-build mechanism verification (§4.2) |
| `tmp/p17t_claim.md` | device claim (5556 coordination) |
| `tmp/p17t*.png` (p17t/p17t2..p17t7 variants) | phase shots |
| `tmp/hi_ui_p17t*.xml` (+ 2/3/4/5/6/7 variants) | dump evidence |
| `smali_out_261216/…/FloatingViewService.smali` | 17a @91 / 17c @23873 / 17b @24384 / 18a @69585 / 18b @18399 / 18c @95 / 18d @60579 |
| `smali_out_261216/ㅌ/ጼ.smali`, `ㅌ/ጽ.smali`, `Ή/ᇥ.smali`, `Ή/ზ.smali` | repair + restore runnables, close bridge, save handler |

## §7 — Repro

```powershell
$env:PYTHONIOENCODING='utf-8'
python dbg_p17t1.py            # matrix: pre/p1/p2/p2ctl/p3/p4/p5/final (~15 min)
python dbg_p17t2.py            # instrumented stop/start probe (~6 min)
python dbg_p17t3.py            # clean pair + control (~5 min)
python dbg_p17t4.py            # decisive z-bump + repair probe (~5 min)
python dbg_p17t5.py            # THE clean differential (pair without close_panel)
# the in-process pair by hand:
adb -s emulator-5556 shell "su -c 'am stopservice com.lineagem.botv3/.service.FloatingViewService'"
adb -s emulator-5556 shell "su -c 'am start-foreground-service com.lineagem.botv3/.service.FloatingViewService'"
# NOTE: keep the panel OPEN for the pair — 保存設定 drops the modal (§5 residual 3).
```
