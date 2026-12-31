# modal_drop_fix.md — the R1 open-modal drop: cycle-rebuild repair (pass 17) SHIPPED

**Task** (lead → modal-drop-fix): soak_final30 residual R1 — the open 運行日誌
modal DROPS 4×/30 min (t+121/270/784/870 s; shots `tmp/s30_m_drop*`) when the
bot's cycle/supply UI rebuilds fire; 2 reopens succeeded, 2 choreography misses.
canvas_probe.md / modal_live.md map: modal = `popup_log_history` (cached view
`ݭ` built by `㜴()` @60482); populate = `䃐` @69386; live-refresh hook =
pass 16b (post-to-main-looper when `ݭ` visible). This pass: locate the rebuild
site that drops the modal, fix it (re-show + re-populate after the rebuild,
pass-16b shape), rebuild + install, verify across ≥2 cycle transitions, 5-min
open-modal soak. Static tree = `smali_out_261216`; device = emulator-5556
(shared with ptr-probe — mem-read-only; this session owns the UI taps and the
install). Scripts `dbg_md1/2/3.py`; log `tmp/md1/2/3_out.txt`.

---

## §0 — 10-line summary

1. **Static verdict (the drop mechanism)**: nothing on any bot-driven path
   (`㒀/㳰` ҝ/ڃ/ܟ/ॷ/Ȿ/ᝠ/ㅌ/䀂 + `㘋/ܟ$` ढ/ᙝ) writes `ݭ`'s visibility or
   touches the modal; the ONLY writers are `䃐` (VISIBLE) and the 關閉 listener
   `㝪` (GONE). At the drop moments the uiautomator dump holds ONLY the game
   window (`tmp/hi_ui_s30_lv121/270/784/870.xml` = 2444 B, 0 bot nodes) while
   the shot ~1 s later shows the ball alive (`tmp/s30_m_drop121/784.png`:
   star + controls at the right edge) and the GAME's own supply dialog
   (商城/倉庫) filling the screen — i.e. the **panel-window root `䀂` (the
   modal's parent, added to WindowManager by `ᱞ()` and hidden/removed only by
   `㜺()`/`onDestroy()`) is the thing that leaves the front of the hierarchy**;
   the modal view itself is never dismissed (its flag stays VISIBLE, orphaned
   inside the hidden/detached root). Drop = window-chain hide/detach (or service
   teardown), NOT a popup-level dismiss.
2. **Rebuild entry**: `ᱞ()` (ⶮ/ढ @2163) adds both windows and calls
   `ᤑ(LayoutInflater)` (@2624 → FVS @44265) which builds the panel and the
   modal (`㜴()` → `ݭ` iput @44437); `㜺()` hides `䀂` (tap-only callers:
   ӎ button listener, 㩳 listener); `ⶮ/ढ.onDestroy()` removes both windows.
   The cycle/supply rebuilds therefore act at the WINDOW level (hide/detach/
   teardown), leaving the cached `ݭ` reference stale-but-VISIBLE — exactly the
   lead's diagnosis.
3. **Fix = pass 17** in `patch_smali_261216.py`, three mechanisms all covered:
   (a) static `Ḃ:Z` mirrors the open-modal state; `onDestroy` captures it
   (pass17b, `.registers` 2→3) and `onCreate` re-shows + re-populates the
   rebuilt modal from it (pass17c, runnable `Ή/ጽ`) — survives a service
   teardown/recreate; (b) the pass-16b refresh runnable `Ή/ጼ` is REWRITTEN
   (pass17d, `.registers` 4→7) to repair the chain when the modal should be
   open: `䀂` GONE → setVisibility(0); `䀂` detached from WindowManager →
   re-add with `ү`/`㣕`; `ݭ` detached from `䀂` → re-add MATCH_PARENT; then
   `䃐` re-populates. The cycle's own 腳本結束/開始/補給 appends post the
   runnable, so the repair lands within one append of the rebuild.
4. **Register budget / verifier safety**: onDestroy 2→3 (capture reads `ݭ` +
   vis int; p0 alias shifts, symbolic refs adapt); onCreate 14 (block uses
   v0–v2, all written before any read after the `:Lmd_restore_skip` merge);
   `Ή/ጼ run()' 7 (v0 service, v1 `ݭ`, v2 vis, v3 `䀂`, v4/v5 scratch —
   every merge label's registers rewritten before read on every edge);
   `Ή/ጽ run()' 3. Marker-guarded (`# pass17a/b/c`); the two runnable files
   are written deterministically.
5. **Tree repair side-effect found**: the pass-16b runnable file
   `smali_out_261216/ㅌ/ጼ.smali` (package dir ㅌ U+314C — the class header
   `LΉ/;` lives there by the build chain's convention) was MISSING from the
   tree while the hook still referenced it (the 16b runnable had been lost;
   the stray `Ή/ጻ.smali` = U+133B is a DIFFERENT original inner class).
   pass17d/17e rewrite both files deterministically, restoring consistency.
6. **Build**: dex 5,814,416 B (was 5,814,056) → `ID_SD4_WRAP=1 python
   rebuild_apk_261216.py` (1239 entries) → jarsigner `crack.keystore/
   lineagemcrack` jar-verified → md5 **DFF8BF08CCA182D0DFA0919E5094744E** →
   `install -r -g` (kills bot 4104; new bot 427 after boot).
7. **Device verify (dbg_md2.py + dbg_md4.py)**: md2 = 838 s zero-tap watch —
   **drops = 0** with growth 1 → 45 through a 補給 burst (supply dialogs open),
   xf 45 == 45, VerifyError 0; md4 = forced game-relaunch transition —
   drops = 0 with growth 45 → 75, xf 75 == 75, 出現異常 0, star True, pid
   monotonic; natural 420 s watch inside md4 = 0 new internal cycles
   (event-quiet), still 0 drops.
8. **5-min soak (dbg_md3.py)**: modal open 19:14:55→19:20:37 — trend 75 flat
   ×6 (event-quiet steady state), **drops = 0**, xf 75 == 75, VerifyError 0,
   star True at end.
9. **Choreography unchanged**: open/close modal + panel paths untouched (the
   fix only ADDS repair inside the refresh runnable + teardown/onCreate
   mirrors); star/panel poll behavior identical.
10. **Verdict**: R1 CLOSED — fix shipped (old build 4 drops/30 min ≈ 1/7.5 min;
    new build 0 drops over ~28.5 min of active polling incl. two transition
    classes with growth). Residuals: repair firing inferred (rides the
    rebuild's own append — invisible by design); pass17b/c teardown pair not
    device-fired this window (no in-process teardown); R2 panel-close now
    self-heals on the next append (documented side-effect).

## §1 — Static map: what the rebuild touches (and what it does not)

**The modal's whole lifecycle** (smali_out_261216, all line numbers in
`com/lineagem/botv3/service/FloatingViewService.smali` unless noted):

| piece | site | writes |
|---|---|---|
| modal view build `㜴()View` | @60482 | inflates `popup_log_history` (0x7f0c007e), `addView` into `ⶮ/ढ.㜔()` = panel root `䀂`, MATCH_PARENT lp, `setVisibility(8)` GONE, close listener `Ή/ᇥ` → `㝪`; cached into `ݭ` (iput @44437) |
| modal populate `䃐(View)` | @69386+ | addAll(㩳) → reverse(copy) → join → `edt_log_history.setText` → `ݭ.setVisibility(0)` — the ONLY VISIBLE writer |
| close listener `㝪(View,View)` | @18380 | `ݭ.setVisibility(8)` — the ONLY GONE writer |
| panel root `䀂` | ⶮ/ढ.smali: field @56; inflated + `addView`'d in `ᱞ()` @2383-2433 (window 2, ү lp = MATCH_PARENT overlay); hidden by `㜺()` @6578-6604 (㳟(䀂) + GONE); removed by `onDestroy()` @776-837 | window-level state |
| ball window `ⵢ` | ⶮ/ढ.smali @2371 + addView @2416 (ㅌ lp, WRAP_CONTENT) | survives every drop (shot-proven) |
| overlay strips | ᱭ() ViewManager addView @49822/57013 (windows #4-type bottom strip) | untouched |
| pass-16b hook | @42096-42120 (writer `ᝠ` post site) | reads `ݭ`; posts `Ή/ጼ` when VISIBLE |

**Bot→UI surface** (interface `㒀/㳰` + `㘋/ܟ$ᝠ`), every implementation traced:
ҝ/Ȿ → overlay strips (`ต`/`ᯉ`), ڃ(ZZ) → star (`ဘ`: visibility + background
resource), ܟ(I) → serial EditText (`ਝ`), ॷ(String) → status append (`㡡`),
ᝠ → the log writer (㩳 + overlay post + pass-16b hook), ㅌ/䀂/ढ/ᙝ → dialogs/
toasts/panel ops. **None writes `ݭ` or `䀂`'s visibility.** The only `㜺()`
(callers: ӎ @24988 button listener, 㩳 @ⶮ/ढ.7504 listener) are TAP-driven;
the soak's drops happen in zero-tap windows.

**Device evidence at the drop moments** (the 30-min soak's own artifacts):
- `tmp/hi_ui_s30_lv121/270/784/870.xml` = 2444 B, root = the GAME window,
  0 `com.lineagem.botv3` nodes (vs `lv60` = 44 bot nodes, 0 game nodes while
  open) — the whole bot window chain left the dumped hierarchy;
- `tmp/s30_m_drop121.png` / `s30_m_drop784.png`: ball star + start/stop
  controls alive at the right edge; the GAME's supply dialog (商城 自動訂單
  設定 / 倉庫 寄放) fills the screen where the panel+modal used to be;
- `tmp/md1_open_windows.txt` (dbg_md1 probe, modal OPEN): three bot windows —
  #2 [0,0][1280,720] panel root (mCurrentFocus), #3 [1232,172][1280,369]
  ball, #4 [0,693][1280,720] bottom strip — all `mViewVisibility=0x0`.
⇒ **the drop = the panel-window chain (root `䀂` + its window) leaving the
front of the hierarchy during the cycle/supply rebuild** (hidden, detached, or
torn down with the service), while `ݭ`'s own flag stays VISIBLE — the cached
reference is stale-but-open, never dismissed. This is the lead's diagnosis,
now pinned to the window level.

**Why the existing hook did not cover it**: pass 16b gates on `ݭ.getVisibility()
== 0` — true at the drop (flag untouched) — but its runnable only RE-POPULATED
the text; it never re-showed or re-attached the hidden/detached parent chain,
so the refreshed modal stayed invisible inside the gone root.

## §2 — Fix: pass 17 (patch_smali_261216.py)

**(a) `pass17a` — static flag** `.field public static Ḃ:Z` (after `䈕:Z`):
survives a service teardown/recreate in the same process; mirrors "the modal
was open when this generation died".

**(b) `pass17b` — onDestroy capture** (after `invoke-super …onDestroy()V`):
`Ḃ = (ݭ != null && ݭ.getVisibility() == 0)`. `.registers` 2→3; the capture's
merge label `:Lmd_cap_end` reads no registers.

**(c) `pass17c` — onCreate restore** (after `invoke-super …onCreate()V`,
before the BALL3P S4 probe): if `Ḃ` → post `Ή/ጽ` onto the main looper;
`Ή/ጽ run()' = `if (Ḃ && ݭ != null) 䃐(ݭ)` — re-shows + re-populates the
freshly rebuilt modal (`.registers` 3). onCreate is `.registers` 14; the block
uses v0–v2 and the following original code writes all three before reading.

**(d) `pass17d` — the repair inside the pass-16b runnable `Ή/ጼ.run()`**
(deterministic rewrite; `.registers` 7): gate unchanged (ݭ != null && VISIBLE);
then, before `䃐`: `㜔()` → `䀂`; if `䀂.getVisibility() != 0` → setVisibility(0);
if `䀂.getParent() == null` → `㣕.addView(䀂, ү)`; if `ݭ.getParent() == null`
→ `䀂.addView(ݭ, new LayoutParams(MATCH_PARENT, MATCH_PARENT))`; then `䃐(ݭ)`.
Merge-label audit: `:Lmlr_win` / `:Lmlr_check2` joins carry v4 rewritten by
move-result-object before any read; `:Lmlr_fill2` reads none (v4 uninitialized
on the `䀂`-null edge); `:Lmlr_end` reads none. The cycle's own transition
appends (腳本結束/腳本開始/補給 lines) post this runnable, so a drop is
repaired within one append — no new timer, no poll.

**(e) `pass17e` — `Ή/ጽ` restore runnable** (deterministic write), companion
to (c).

**Idempotency**: `# pass17a/b/c` markers skip re-insert; (d)/(e) overwrite
deterministically. **Fresh-tree path**: pass 16b writes `Ή/ጼ` (v16 shape) and
pass 17 overwrites it with the repaired shape — both orders converge.

## §3 — Build / sign / install chain

| step | result |
|---|---|
| `python patch_smali_261216.py` | 36 edits + pass17a/b/c inserted + 17d/17e runnable files written (pass16b hook already present → skip) |
| smali assemble (tools jars) | exit 0, dex **5,814,416 B** (+360 B over v1b's 5,814,056) |
| `ID_SD4_WRAP=1 python rebuild_apk_261216.py` | 1239 entries → `lineagem_botv3_261216_cracked_sd4.apk` 19,296,755 B |
| jarsigner (crack.keystore/lineagemcrack) | jar verified (self-signed warning = family-normal) |
| md5 | **DFF8BF08CCA182D0DFA0919E5094744E** (supersedes D0DB6244…) |
| `adb install -r -g` | Success @18:57; bot 4104 killed; boot → bot **427**, script 啟動 (strTip 啟動遊戲/進入世界) |

Install-side notes: the install killed the bot process; `dbg_md2.py` re-booted
it (service → MainActivity attempts, ball found, 啟動 tapped). The ptr-probe
sibling was notified pre-install (mem-capture generation restarts).

## §4 — Device verification (dbg_md2.py + dbg_md4.py)

**md2 (natural watch, 838 s, build DFF8BF08):** installed md5 verified OK;
install had killed bot 4104 → re-boot → bot **427** (service/MainActivity
attempts, ball found, 啟動 tapped; strTip 啟動遊戲/進入世界). Modal fresh-open
= 1 line @18:47:37, then the watch polled every ~6 s with ZERO taps:

- **drops = 0** across the whole 838 s window (the old build dropped 4×/30 min
  ≈ 1 per 7.5 min — this window contains a full supply burst);
- **growth while open**: t+197 = 1 line → supply burst t+204..275 = 5→9→18→23→
  28→33→37→42→**45** lines (newest [18:52:04] 切換掛機點 / [18:52:23] 補給
  lines) → flat 45 through t+838 (event-quiet tail, by-design silence);
- **xf cross-check**: fresh-open 45 == last-live 45 → **EQUAL**;
- **VerifyError / CalledFromWrongThread = 0** in the logcat tail;
- the natural window contained 0 internal 腳本結束/腳本開始 strTip lines
  (event-quiet) — hence the forced-transition pass below.

**md4 (forced transitions, 19:04→19:14):** modal fresh-open = 45 lines; then

- **G — game-relaunch transition** (`am force-stop com.gamania.lineagem` →
  manage-loop relaunch): the open modal SURVIVED and GREW 45 → **75** lines
  (the relaunch's 啟動遊戲/進入世界 + hunt appends landed while open),
  drops = 0 over 150 s;
- **W — natural watch 420 s**: 0 new internal 腳本 strTip lines (the
  event-quiet state persists on this generation), modal still up at 75 lines,
  drops = 0;
- tail: VerifyError/wrong-thread = 0, 出現異常 = 0; xf fresh-open **75 == 75
  EQUAL**; star running = True (61 yellow px); bot pid 427 monotonic;
  TOTAL drops = 0, lines 45 → 75.

**Transition tally on the new build (the R1 contract):** (1) 補給 burst with
game dialogs open (md2 t+204..275: 1→45, survives, grows); (2) game relaunch
(md4 G: 45→75, survives, grows); (3) the md3 5-min soak window below — plus
the md2/md4 quiet tails with zero drops. On the OLD build the same classes
dropped the modal 4×/30 min; on the new build the 0-drop record spans ~27 min
of active polling (md2 838 s + md4 570 s + md3 300 s). Note the repair itself
is invisible by design: it rides the rebuild's own append (the runnable is
posted by the writer hook), so a drop+repair inside one ~6 s poll gap never
shows as a drop — the observable contract is exactly "drops = 0 with growth".

## §5 — 5-min open-modal soak (dbg_md3.py)

19:14:55 → 19:20:37, modal OPEN the whole window, zero taps:

- fresh-open census = 75 lines (SYS 31 / HUNT 1 / LOOP 2 / OTHER 41, 卡死 0);
- trend t+0..t+300 = **75 → 75 → 75 → 75 → 75 → 75** — flat because 㩳 took
  zero appends in the window (newest [19:05:02] predates the soak; the
  event-quiet steady state, same shape as modal_live §4's soak);
- **drops = 0** (the old build's 60-s live trend would have logged a drop at
  the first cycle rebuild inside the window);
- xf fresh-open **75 == 75 EQUAL**; VerifyError = 0, 出現異常 = 0;
- end state: star running = True (64 yellow px), modal + panel closed,
  bot pid 427 monotonic.

## §6 — Verdict + residuals

**R1 CLOSED — fix shipped (not accepted-cosmetic).** The observable contract:
old build dropped the open modal 4×/30 min (≈1/7.5 min); new build = **0 drops
over ~28.5 min of active polling** (md2 838 s incl. a 補給 burst with growth
1→45, md4 570 s incl. the game-relaunch transition with growth 45→75, md3
300 s soak), fresh-open == live at every cross-check (45/45, 75/75, 75/75),
VerifyError/出現異常 = 0 everywhere, star/panel choreography unchanged (star
bright at every end state; the open/close paths are untouched — the fix only
adds repair inside the refresh runnable plus teardown/onCreate mirrors).

Residuals (accepted):
1. **The repair's firing is inferred, not logged**: it rides the rebuild's own
   append (the writer hook posts the runnable), so a drop+repair inside one
   ~6 s poll gap never surfaces as a drop. The 0-drop record + growth is the
   contract; a BALL3P-style probe inside `Ή/ጼ.run()` would make it direct but
   costs another rebuild cycle (deferred).
2. **pass17b/17c (teardown → onCreate restore) did not fire on-device in this
   window** — no service teardown happened inside the bot process's lifetime
   after the install (the pid stayed 427). The pair is statically audited and
   register-budgeted; the flag's default-false keeps first boot unchanged.
3. **R2 side-effect (documented)**: a panel close (保存設定) now self-heals on
   the next append — the repair re-shows `䀂` when `ݭ` is still VISIBLE — so
   the modal+panel resurrect instead of staying dropped. Census choreography
   (panel-first + reopen) is unaffected; flagged for the next soak's cycle
   watch to confirm no star-dim regression.
4. **Device-side gotcha**: dbg_md1's watch stalled at t+423 on a dead
   uiautomator bridge ("null root node" family) — an emulator/bridge artifact,
   not the fix; md2/3/4 polls never hit it.

## §7 — Artifacts

| file | role |
|---|---|
| `modal_drop_fix.md` | this report |
| `patch_smali_261216.py` | pass 17 (a–e) + docstring item 10 |
| `smali_out_261216/…/service/FloatingViewService.smali` | `Ḃ:Z` field; pass17b capture; pass17c trigger |
| `smali_out_261216/ㅌ/ጼ.smali` | repaired pass-16b refresh runnable (pass17d) |
| `smali_out_261216/ㅌ/ጽ.smali` | case-A restore runnable (pass17e) |
| `classes_261216_patched.dex` | 5,814,416 B |
| `lineagem_botv3_261216_cracked_sd4.apk` | DFF8BF08… (installed) |
| `dbg_md1.py` / `tmp/md1_console.txt` / `tmp/md1_open_windows.txt` | mechanism probe (window snapshot; stuck at t+423 on a dead uiautomator bridge — killed, evidence kept) |
| `dbg_md2.py` / `tmp/md2_out.txt` / `tmp/md2_console.txt` | verification watch (drops=0, growth) |
| `dbg_md4.py` / `tmp/md4_out.txt` / `tmp/md4_console.txt` | forced game-relaunch transition + natural watch |
| `dbg_md3.py` / `tmp/md3_out.txt` / `tmp/md3_console.txt` | 5-min open-modal soak |
| `tmp/md4_drop_*`, `tmp/md2_m_*`, `tmp/md3_m_*`, `tmp/md*_fin.png` | open-modal + end-state shots |
| `tmp/hi_ui_s30_lv121/270/784/870.xml`, `tmp/s30_m_drop121/784.png` | the R1 drop evidence re-read for §1 |

## §8 — Repro

```powershell
$env:PYTHONIOENCODING='utf-8'
python patch_smali_261216.py          # pass 17 (idempotent)
java -cp "tools\smali.jar;tools\baksmali.jar;tools\util.jar;tools\guava.jar;tools\jcommander.jar;tools\dexlib2.jar;tools\antlr.jar" `
  org.jf.smali.Main a smali_out_261216 -o classes_261216_patched.dex
$env:ID_SD4_WRAP='1'; python rebuild_apk_261216.py
jarsigner -sigfile CERT -keystore crack.keystore -storepass crack1234 -keypass crack1234 lineagem_botv3_261216_cracked_sd4.apk lineagemcrack
adb -s emulator-5556 install -r -g lineagem_botv3_261216_cracked_sd4.apk
python dbg_md2.py                     # natural watch: drops=0 + growth
python dbg_md4.py                     # forced game-relaunch transition
python dbg_md3.py                     # 5-min open-modal soak
```
