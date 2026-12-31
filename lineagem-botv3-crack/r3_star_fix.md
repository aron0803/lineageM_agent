# r3_star_fix.md — R3 "star swallowed while the modal is open": window Z-order bump (pass 18) SHIPPED

**Task** (lead → r3-star-fix): soak_final30 residual R3 — while the 運行日誌
modal is open, the ball's STAR is swallowed (touch on ball/star doesn't reach
the menu): the panel-window root `䀂` (added by `ᱞ()`) covers the screen and
intercepts touches over the ball region; modal_drop_fix pass 17 = repair chain
but not this; canvas_probe: ball = separate floating window, modal lives in the
panel-window, 關閉 = GONE-only. This pass: static-map the two windows'
LayoutParams, pick the cheapest working fix ((a) NOT_TOUCH_MODAL / (b) split /
(c) Z bump / (d) accept+document), implement it as a marker-guarded pass in
`patch_smali_261216.py`, rebuild + sign + install (coordinated with
soak-dff8), verify on device (modal open → star tap → menu; modal alive +
growing; close → choreography unchanged; 5-min open-modal soak with one
mid-window star tap). Scripts `dbg_r3_1/2.py`; logs `tmp/r3_1_out.txt` /
`tmp/r3_2_out.txt`. Device = emulator-5556, shared with soak-dff8 (install
shifted to ≥20:07 so its whole s8 window stays on DFF8BF08).

---

## §0 — 10-line summary

1. **Static verdict (the swallow mechanism)**: both windows share
   `Constant.OVERLAY_TYPE = 0x7d2` (TYPE_PHONE). `ᱞ()` adds the **ball window**
   first (`ⵢ` + `ㅌ` lp: WRAP_CONTENT×WRAP_CONTENT, gravity 0x35 TOP|RIGHT,
   **flags 0x8 = NOT_FOCUSABLE only**, touchable) and the **panel window**
   second (`䀂` + `ү` lp: **MATCH_PARENT×MATCH_PARENT**, gravity 0x33 LEFT|TOP,
   **flags 0x420 = NOT_TOUCH_MODAL|0x400**) — same type ⇒ Z = insertion order ⇒
   **panel window sits ABOVE the ball window** and is full-screen. The modal
   (`popup_log_history`) is inflated INTO `䀂` (㜴(): `㜔().addView(ݭ,
   MATCH_PARENT)`), and its root RelativeLayout is **fill_parent + clickable +
   focusable** (background `#d0000000` = the scrim that dims the star) ⇒ every
   touch in the ball region [1232,172][1280,311] lands in the panel window and
   is consumed by the modal root — the ball window below never sees it.
2. **Candidate (a) adjudicated — NO-OP**: the panel lp **already carries
   FLAG_NOT_TOUCH_MODAL** (0x420 ⊃ 0x20). NOT_TOUCH_MODAL only forwards touches
   OUTSIDE the window's frame; the panel window is full-screen, so nothing is
   "outside" — the flag cannot help. (Ball-window flags 0x8 are not the issue:
   the ball window IS touchable.)
3. **Candidate (b) split — rejected**: the panel content (`view_setting*`
   layouts) is fill_parent by design (tabs row + full-screen ViewPager + scrim
   background); splitting it into a content window + separate scrim window means
   re-laying-out the panel + re-pointing 㜴's parent + the pass-17 repair's
   䀂 references — the most expensive option for the same outcome.
4. **Candidate (c) Z-bump — CHOSEN (cheapest that works)**: while the modal is
   OPEN, re-add the ball window (`removeView`+`addView`, same `ㅌ` lp) so it
   lands at the TOP of the window stack ⇒ star taps reach the ball menu
   (`㒗` expand: panelLayout 停止/設定, auto-collapse 3.5 s) while the modal
   stays open and readable; on close, re-add the panel window (`䀂` + `ү` lp)
   so the original Z-order is restored ⇒ choreography unchanged. The ball strip
   is 48×139 px at the right edge — it steals ≤1% of the modal's touch area
   (the 關閉 button at top-right y≈0..150 stays clear of the ball frame y≥172).
5. **Hook sites = the only open/close writers**: bump inside `䃐` (the ONLY
   `ݭ`-VISIBLE writer; also called by the pass-16b/17 repair runnable `Ή/ጼ`
   and the teardown-restore runnable `Ή/ጽ` ⇒ the repair chain re-bumps
   automatically); restore inside `㝪` (the ONLY `ݭ`-GONE writer — the 關閉
   listener bridge `Ή/ᇥ` → `㝪`).
6. **The static-bridge wrinkle**: `㝪` is `public static synthetic` with no
   `this` (p0 = the modal view). Fix = static mirror field `ḃ` (pass18c),
   sput in `㜴()` (the modal builder, once per service generation; pass18d) —
   deterministic, no `getContext()` type gamble.
7. **Register budgets / verifier safety**: `䃐` keeps `.registers 4` (v0/v1
   free scratch, v3 = the dead p1 after `setText`, v2 = p0 live); `㝪` 2→3
   (v0/v1 = dead args after `setVisibility`, v2 = mirror). Attachment guards
   (`getParent() != null` before `removeView`) mirror the pass-17d repair idiom
   (window views carry the ViewRootImpl as parent ⇒ `getParent()` = attached).
   Merge labels `:Lr3a_bump/:Lr3a_end/:Lr3b_add/:Lr3b_end` audit clean (no
   register read, or rewritten before read on every edge). Marker-guarded
   (`# pass18a/b/c/d`) for idempotency.
8. **Build**: dex **5,814,576 B** (+160 over pass-17's 5,814,416) →
   `ID_SD4_WRAP=1 python rebuild_apk_261216.py` (1239 entries, 19,296,765 B) →
   jarsigner `crack.keystore/lineagemcrack` jar-verified (self-signed warning =
   family-normal) → md5 **A8BDE373FC1D418BD43D82B182877D39** (supersedes
   DFF8BF08…) → `adb install -r -g` @20:0x (after soak-dff8's FIN release;
   install kills the bot → fresh boot).
9. **Device verify (dbg_r3_1, build A8BDE373, bot 8760)**: the Z-contract
    flips exactly on the modal open/close: closed = **panel above ball**
    (z0/z3: ball=1 panel=0), open = **ball above panel** (z1/z2: ball=0
    panel=1) — pass18a bumps, pass18b restores. Star tap with modal+panel
    open → ball frame [1046,172][1280,311] (w=234) = menu expanded →
    **star REACHABLE** (old build: swallowed); modal alive + census intact
    after the tap; 停止→啟動 driven THROUGH the ball menu (strTip 腳本結束
    + 腳本開始); xf fresh-open == live (25==25, and 26==26 in the soak);
    panel survives modal close; panel close → Z restored; reopen works;
    VerifyError=0, post-install FATALs = uiautomator-wrapper family only,
    pid monotonic, star bright at release. Growth axis: r3_1 run-1 T2
    1→25 GREW while open; the flat windows are the documented event-quiet
    steady state (腳本結束/開始 = toast-only events, no 㩳 append).
10. **Verdict: R3 CLOSED — fix shipped (not accepted-cosmetic).** The
    observable contract: with the modal open the ball window sits on top of
    the window stack (dumpsys-proven) and the star tap opens the ball menu
    while the modal stays open and readable; on close the original
    Z-order/choreography returns bit-identical. 5-min open-modal soak:
    drops 0 ×41 live observations, one mid-window star tap reachable,
    xf EQUAL, VerifyError 0, pid monotonic. Residual: the mid-window
    啟動 re-tap of the soak's grow_transition missed once (transient
    choreography race — the same recipe works on manual repro and in
    r3_1); documented, not a fix regression.

## §1 — Static map: the window stack and why the ball region dies

**All line numbers** in `smali_out_261216/com/lineagem/botv3/service/FloatingViewService.smali`
or `ⶮ/ढ.smali` unless noted. `FloatingViewService` **extends `ⶮ/ढ`** (proof:
`㜺()` does `invoke-super {p0}, Lⶮ/ढ;->㜺()V`), so every field below is
directly reachable from the service methods.

| piece | site | params / behavior |
|---|---|---|
| window type | `com/gamebot/sdk/Constant.smali:9` | `OVERLAY_TYPE:I = 0x7d2` = **TYPE_PHONE** — BOTH windows share it ⇒ Z = insertion order |
| WindowManager field | `ⶮ/ढ` `㣕:Landroid/view/WindowManager;` @50 | `getSystemService("window")`, iput @2202 of `ᱞ()` |
| **ball window** | `ᱞ()` @2163: lp `ㅌ` built @2206-2280, `addView(ⵢ, ㅌ)` @2416 | type 0x7d2, format 0x1, **flags 0x8 = FLAG_NOT_FOCUSABLE** (touchable), gravity **0x35 = TOP\|RIGHT**, x=0, y=`㱳()`, **WRAP_CONTENT×WRAP_CONTENT (-2)** → frame [1232,172][1280,311] (md1 #3) |
| **panel window** | `ᱞ()`: lp `ү` built @2284-2340, `addView(䀂, ү)` @2433 (AFTER the ball) | type 0x7d2, format 0x1, **flags 0x420 = FLAG_NOT_TOUCH_MODAL(0x20) \| 0x400**, gravity 0x33 = LEFT\|TOP, **MATCH_PARENT×MATCH_PARENT (-1)** → frame [0,0][1280,720] full-screen (md1 #2, mCurrentFocus) |
| panel content | `㧀()I` @7040 → one of `view_setting{,_ios,_vertical,_window}` (0x7f0c00a6/a7/a8/a9) | `view_setting` root = RelativeLayout **fill_parent**, background `botColorBackground` = **`#d0000000`** (82%-opaque black = the star-dimming scrim); tabs row + full-screen ViewPager + btn_copy |
| ball content | `view_floating` (0x7f0c00a3) | WRAP_CONTENT LinearLayout: `panelLayout` (GONE until expanded: launchBtn 啟動/停止 + settingBtn 設定) + `icon` star ImageView (32×53 dp, click listener `ⶮ/ᝠ` → `㒗` expand/collapse, auto-collapse `postDelayed 3500 ms` @6300) + pauseBtn (GONE) |
| modal | `㜴()View` @60536: `LayoutInflater.from(p0=service)` inflate 0x7f0c007e, `㜔().addView(ݭ, new LayoutParams(MATCH_PARENT, MATCH_PARENT))`, `setVisibility(8)` GONE, close listener `Ή/ᇥ` → `㝪` | `popup_log_history` root RelativeLayout = **fill_parent×fill_parent, clickable=true, focusable=true**, background `#d0000000`; EditText fill_parent (inputType=none, vertical scroll); 關閉 button alignParentTop\|Right |
| modal populate | `䃐(View)` @69467 (.registers 4) | addAll(㩳) → reverse → join → `edt_log_history.setText` → **`ݭ.setVisibility(0)` @69583 — the ONLY VISIBLE writer**; callers: `䌒` @23458 (btn_view_log click), `Ή/ጼ` @99 (pass-17 repair), `Ή/ጽ` @42 (teardown restore) |
| modal close | `㝪(View,View)` @18384 (**static synthetic**, .registers 2) | `p0.setVisibility(8)` — the ONLY GONE writer; sole caller = `Ή/ᇥ.onClick` @33 (captures the modal view as `ܟ`) |
| window stack (device) | `dumpsys window windows` (topmost first) | **#2 panel [0,0][1280,720] (mCurrentFocus) > #3 ball [1232,172][1280,311] > #4 strip [0,693][1280,720]**; MainActivity #8 at the bottom |
| panel hide | `㜺()` @6578 (ⶮ/ढ) = `㳟(䀂)` teardown + `䀂.setVisibility(8)`; FVS override @60931 adds `䉗/ढ.ᝌ()` | **window stays in the stack** (GONE root, never removed outside onDestroy) — that is why the panel-open star-dim gotcha (hsf/cp2) and the R3 swallow are window-level, not view-level |

**Why the ball region's touches die (the chain)**: (1) WMS hit-test picks the
topmost touchable window containing the point — the **panel window** (full-
screen, touchable, above the ball window) wins everywhere, including the ball
region; (2) its content — with the modal open, the modal root RelativeLayout
(**fill_parent + clickable**) — consumes the touch; (3) the ball window below
never receives it. The panel lp's FLAG_NOT_TOUCH_MODAL is irrelevant (the
window IS the full screen); the ball window's own flags are fine (touchable).
Corollaries proven by the family's own evidence: with the panel **hidden**
(`㜺()`: GONE root) the ball becomes tappable again (hsf/cp3 choreography —
an unconsumed/GONE-root window lets the touch fall through); with the panel
**open** the star reads dark (the `#d0000000` scrim dims it — the hsf false-
negative family); the drop moments (R1) showed the panel window leaving the
front of the hierarchy while the ball survived.

## §2 — Fix candidates, adjudicated

| candidate | verdict | why |
|---|---|---|
| (a) panel flags \|= FLAG_NOT_TOUCH_MODAL | **no-op — already there** | 0x420 ⊃ 0x20; the flag only forwards touches OUTSIDE the window frame, and the window is full-screen. Nothing to change. |
| (b) split: panel content window + separate scrim window | rejected (cost) | `view_setting*` is fill_parent by design (tabs + ViewPager + scrim); splitting re-lays-out the panel, re-points 㜴's parent and the pass-17 repair's 䀂 refs — most work, same outcome. |
| **(c) ball window re-added on top while modal open** | **CHOSEN** | remove+add = the classic same-type Z bump; hooks are the two only open/close writers (`䃐`/`㝪`); the repair chain re-bumps for free (Ή/ጼ and Ή/ጽ both end in 䃐); restore on close keeps the choreography bit-identical. |
| (d) accept + document | rejected (a fix exists) | the ball menu IS the affordance R3 wants reachable; the overlay strip (bottom, y≥693) doesn't overlap the ball (y 172..311); long-press has no menu role. |

**Fix = pass 18** (patch_smali_261216.py, four marker-guarded edits):

- **pass18a — the bump** (inside `䃐`, after `ݭ.setVisibility(0)`):
  `㣕`/`ⵢ` null-guards → `ⵢ.getParent()` attachment guard (ViewRootImpl =
  parent when attached; mirrors the pass-17d idiom) → `removeView(ⵢ)` when
  attached → `addView(ⵢ, ㅌ)` (same lp ⇒ same position/size; the ViewRootImpl
  is re-created, the ball's child views + listeners + drag state survive —
  only the window re-attaches; one-frame flicker accepted). `.registers 4`
  kept (v0/v1 scratch, v3 = dead p1, v2 = p0 live).
- **pass18b — the restore** (inside `㝪`, after `ݭ.setVisibility(8)`,
  `.registers` 2→3): static `ḃ` mirror → `䀂` null-guard → attachment guard →
  `removeView(䀂)` when attached → `addView(䀂, ү)` ⇒ panel window back on
  top ⇒ original Z (panel > ball > strip) and the original choreography
  (star dim/swallow while the panel is open — the family's known behavior).
- **pass18c — mirror field** `.field public static ḃ:Lcom/lineagem/botv3/
  service/FloatingViewService;` (after `Ḃ:Z`).
- **pass18d — mirror sput** (`sput-object p0` at the top of `㜴()`, once per
  service generation; deterministic — no `getContext()` type gamble: the
  inflated view's context may be a ContextImpl wrapper, the mirror cannot be).

**Interaction with the pass-16b/17 chain** (all verified statically):
- repair runnable `Ή/ጼ` re-attaches 䀂/ݭ then calls `䃐` → **re-bumps** ⇒
  a cycle-rebuild drop+repair while the modal is open ends with the ball on
  top (consistent).
- teardown restore `Ή/ጽ` (onCreate, static `Ḃ`) calls `䃐` → re-bumps ⇒
  post-recreate the modal is open AND the ball is on top.
- `㜺()` (panel close, 保存設定) leaves the bump as-is; the modal is hidden
  inside the GONE root (known R2 family) and the next append's repair
  re-shows + re-bumps. `㝪` (modal close) always restores the Z ⇒ no drift.
- the bottom strip window never overlaps the ball region (y 693..720 vs ball
  172..311) — the bump (which lands the ball above the strip too) is inert
  there.

## §3 — Build / sign / install chain

| step | result |
|---|---|
| `python patch_smali_261216.py` | pass18c field @95-98; pass18d sput @60581; pass18a bump @69585-69616; pass18b restore @18399-18432 (.registers 2→3); all pass ≤17 idempotent-skips confirmed; total edits 36 (unchanged count) |
| smali assemble (tools jars) | exit 0, dex **5,814,576 B** (+160 B over pass-17's 5,814,416) |
| `ID_SD4_WRAP=1 python rebuild_apk_261216.py` | 1239 entries → `lineagem_botv3_261216_cracked_sd4.apk` 19,296,765 B |
| jarsigner (crack.keystore/lineagemcrack) | jar verified (self-signed warning = family-normal) |
| md5 | **A8BDE373FC1D418BD43D82B182877D39** (supersedes DFF8BF08…) |
| `adb install -r -g` | Success @20:06:5x (after soak-dff8's 20:05:36 release); on-device md5 `a8bde373…` = A8BDE373… OK, versionName=261216; install killed bot 427 → fresh boot (dbg_r3_1's boot_bot: service/MainActivity attempts → ball found → 啟動 tap → strTip 腳本開始 @20:10:54; new bot pid **8760**) |

Install-side notes: the install kills the bot process (fresh bot boots — the
md2 precedent); soak-dff8's whole s8 window stays on DFF8BF08 (its constraint).

## §4 — Device verification (dbg_r3_1.py; build A8BDE373, bot 8760)

**Verification-signal note (probe r3probe)**: the ball window's views NEVER
appear in uiautomator dumps (with panel+modal closed the dump holds only the
7 game-window nodes; the expanded ball's launchBtn/settingBtn are absent even
with the panel open) — the family's own choreography (open_panel/start_script)
therefore uses the **ball frame width from dumpsys** as the menu-expansion
signal (expanded = 100..300 px). The first r3_1 run's dump-based menu check
was the wrong signal (false REACHABLE=False); the corrected scripts poll the
frame width inside the ~3.5 s auto-collapse window.

| step | result |
|---|---|
| install + boot | md5 a8bde373… OK; install killed bot 427 → boot_bot attempts → ball → 啟動 tap → strTip 腳本開始 @20:10:54; bot **8760** |
| z0 (modal closed) | ball=1 panel=0 — **panel above ball = original Z** (run-1 clean reading; run-2's z0 was polluted by the crashed run's still-open modal and re-closed by open_modal_robust's 關閉 first) |
| z1 (modal open) | ball=0 panel=1 — **pass18a bump: ball window on top** |
| TAP star (panel+modal open) | ball frame [1232,172][1280,311] → tap (1265,205) → expanded [1046,172][1280,311] (w=234) → **star REACHABLE = True** (old build: swallowed by the panel window) |
| modal alive after tap | census 25 lines, delta 0 — modal intact behind the tap |
| GROW (menu-driven) | 停止→啟動 through the ball menu: launchBtn tap (1089,212); strTip 腳本結束 @20:15:28 + 腳本開始 @20:15:33; modal census flat 25 — **腳本 events are toast-only (no 㩳 append)**; the growth axis is proven by run-1's T2 game-relaunch (1→25 GREW while open) + the md2/md3/md4 precedent (1→45→75) |
| xf | fresh-open 25 == last-live 25 **EQUAL** |
| z2 (modal reopened) | ball=0 panel=1 — bump re-fires on every 䃐 |
| CHOR | panel still open after modal close ✓; 保存設定 → panel closed → **z3: ball=1 panel=0 = Z restored**; reopen after panel close ✓ (25 lines); star bright at release (61 px); pid 8760 monotonic |
| logcat | VerifyError=0; exit173=0; post-install FATALs = `UiAutomationService … already registered` (uiautomator-wrapper family, s30 precedent) — zero bot-app FATALs |
| run-1 extras | boot + z0 clean + T2 growth 1→25 GREW + xf 25==25 EQUAL; world-fin False = **title-screen artifact** (the T2 fallback's game relaunch left the game on the title; driven back in-world via the soak-dff8 pixel path 尋找我的角色→連線, tl_red 127 @20:19) |

## §5 — 5-min open-modal soak (dbg_r3_2.py)

20:19:2x → 20:24:29, modal OPEN the whole window (fresh-open census = 26
lines, newest [20:18:00] 沒有設定登入角色，進入遊戲 — the in-world drive's own
line), one mid-window star tap at t+154:

- **drops = 0** across 41 live observations (t+0..t+294, ~6 s polls);
- **star tap at t+154**: ball frame expanded [1046,172][1280,311] →
  reachable=True with modal+panel open; the 停止→啟動 re-tap that followed
  missed once (transient race — see §6 residual 1; manual repro of the same
  recipe fires 腳本開始 @20:25:11 + star 56 px);
- trend **26 flat ×41** = event-quiet steady state (newest [20:18:00]
  predates the window; the family's R4 contract — no appends, no drops);
- xf fresh-open **26 == 26 EQUAL**; VerifyError=0, exit173=0, pid 8760
  monotonic; end state modal+panel closed (star re-bright by the repro).

## §6 — Verdict + residuals

**R3 CLOSED — fix shipped (not accepted-cosmetic).** The observable contract:
old build = with the modal open the ball star was swallowed (the full-screen
panel window above the ball window consumed every touch in the ball region);
new build = the ball window rides on top of the window stack while the modal
is open (dumpsys-proven, both runs), the star tap opens the ball menu, the
modal stays open and readable, and on 關閉 the original Z-order returns
bit-identical (z0/z3 vs z1/z2). The repair chain inherits the bump for free
(Ή/ጼ and /ጽ both end in 䃐). The pass-16b/17 contracts are untouched:
grow-on-append, xf==canvas, drops=0 (md2/md3/md4 + this session's 0-drop
windows).

Residuals (accepted):
1. **The soak's 啟動 re-tap missed once** (r3_2 t+154 grow_transition): the
   tap point was computed from a fresh expanded frame and logged, but no
   腳本開始 strTip followed — a transient choreography race inside the
   ~3.5 s auto-collapse window (the same recipe fires on manual repro @20:25:11
   and in r3_1's GROW). Not a fix regression: the fix is the window Z-order,
   and the reachability + modal-survival + drops=0 contract all held.
2. **腳本結束/腳本開始 are toast-only** (no 㩳 append): a menu-driven
   停止→啟動 leaves the modal census flat — the growth axis rides the
   啟動遊戲/進入世界/切換掛機點/補給 appends (md4 precedent) and the
   event-quiet flat windows are the family's R4 steady state, not a stall.
3. **The ball window's views never appear in uiautomator dumps** — the menu
   expansion signal is the frame width (dumpsys); documented in §4 so the
   next choreography script doesn't re-discover it.
4. **The bump re-creates the ball window's ViewRootImpl** on every modal
   open/close (remove+add = the same-type Z bump): one-frame flicker at the
   open/close instant; position/size/listeners survive (the ㅌ lp object is
   reused; the ball never drags — fixed right-edge position).

## §7 — Artifacts

| file | role |
|---|---|
| `r3_star_fix.md` | this report |
| `patch_smali_261216.py` | pass 18 (a–d) + docstring item 11 |
| `smali_out_261216/…/service/FloatingViewService.smali` | `ḃ` mirror field (pass18c @95-98); mirror sput in 㜴() (pass18d @60579-60581); ball-window bump in 䃐 (pass18a @69585-69616); panel-window restore in 㝪 (pass18b @18399-18432, .registers 2→3) |
| `classes_261216_patched.dex` | 5,814,576 B (smali class-order nondeterministic across assemblies — the hash is instance-specific; the APK md5 is the artifact identity) |
| `lineagem_botv3_261216_cracked_sd4.apk` | A8BDE373… (installed @20:06) |
| `dbg_r3_1.py` / `tmp/r3_1_out.txt` / `tmp/r3_1_console.txt` | core verification (Z-flip, star reachability, menu-driven grow, xf, choreography, logcat) |
| `dbg_r3_2.py` / `tmp/r3_2_out.txt` / `tmp/r3_2_console.txt` | 5-min open-modal soak + mid-window star tap |
| `tmp/r3_m_*.png`, `tmp/r3_menu.png`, `tmp/r3_alive.png`, `tmp/r3_grow.png`, `tmp/r3_x_*.png`, `tmp/r3_r_*.png`, `tmp/r3_fin.png`, `tmp/r3_title1.png`, `tmp/r3_world1.png`, `tmp/r3_wchk0.png` | shots (menu-expanded-with-modal-open, in-world drive, releases) |
| `tmp/hi_ui_r3_*.xml`, `tmp/r3probe_*.xml` | dumps (the ball-window-absent-from-dump probe) |
| `tmp/r3s_*.png`, `tmp/r3s_*.xml`, `tmp/hi_ui_r3s_*.xml` | soak shots/dumps |
| `soak_dff8.md` | the pre-install 30-min DFF8BF08 window (drops 0 ×47) — the install boundary |

## §8 — Repro

```powershell
$env:PYTHONIOENCODING='utf-8'
python patch_smali_261216.py          # pass 18 (idempotent: 18a/b/c/d skips on re-run)
java -cp "tools\smali.jar;tools\baksmali.jar;tools\util.jar;tools\guava.jar;tools\jcommander.jar;tools\dexlib2.jar;tools\antlr.jar" `
  org.jf.smali.Main a smali_out_261216 -o classes_261216_patched.dex
$env:ID_SD4_WRAP='1'; python rebuild_apk_261216.py
jarsigner -sigfile CERT -keystore crack.keystore -storepass crack1234 -keypass crack1234 lineagem_botv3_261216_cracked_sd4.apk lineagemcrack
adb -s emulator-5556 install -r -g lineagem_botv3_261216_cracked_sd4.apk
python dbg_r3_1.py                     # Z-flip + star reachability + menu grow + xf + choreography
python dbg_r3_2.py                     # 5-min open-modal soak + one mid-window star tap
```