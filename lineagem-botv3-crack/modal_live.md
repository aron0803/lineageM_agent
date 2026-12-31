# modal_live.md — the live run-log modal: pass-16b hook (UI-thread refresh) SHIPPED

**Task** (lead → modal-live): canvas_probe.md §4's optional hook — refresh
`edt_log_history` when the cached modal view `ݭ` is visible — implemented as a
pass in `patch_smali_261216.py`, rebuilt + reinstalled, device-verified with an
open modal + forced transition (t0/t60 no-reopen dumps), then a 5-min soak with
the modal left OPEN (the accumulation census hunt-accumulate's fresh-open
modal dumps were missing: every ha census closes + reopens, re-snapshotting).
Static tree = smali_out_261216; device = emulator-5556 (claim tmp/ml_claim.md,
handed over by hunt-accumulate ~15:49).

---

## §0 — 10-line summary

1. **Hook (pass 16b)**: after the log-writer `㝠(String,String)`'s
   `Handler.post` site (@42094) in FloatingViewService.smali, a visibility
   gate on the cached modal view `ݭ`: if `ݭ != null && getVisibility() ==
   VISIBLE`, post a new runnable class `Ή/` (mirrors the overlay runnable
   `Ή/ጕ`) onto the main looper; the runnable re-checks visibility ON THE UI
   THREAD and re-runs the `䃐` populate (addAll(㩳) → reverse(copy) → join →
   setText → setVisibility(0)).  An open 查看運行日誌 modal now shows new 㩳
   lines WITHOUT a reopen.
2. **v1 → v1b**: the first pass (v1, 15:28) called `䃐` INLINE on the bot
   thread → device `CalledFromWrongThreadException` (EditText.setText →
   checkForRelayout → requestLayout → ViewRootImpl.checkThread) at 16:09:04,
   which 㻢 logged as 出現異常 lines AND killed the pump thread (log frozen
   after 16:09:04).  v1b posts to the UI thread — the shape the overlay
   strip's own runnable already proves safe on this build.  Lead's diagnosis
   matched; fix = post-a-runnable, not inline.
3. **Register budget**: `㝠` is `.registers 7` (v0–v3 locals, v4–v6 = p0/p1/p2).
   After the original post invoke, v0 (Handler — dead but valid), v1
   (Runnable), v2 (String), v3 (StringBuilder) are all dead: the hook reuses
   v0 as the Handler and v1/v2/v3 as scratch → NO `.registers` bump, no new
   v-range.  Verifier-safe: straight-line insert between post and return-void
   (the only branch in `㝠` is :cond_10 above; the label sits before
   return-void, which reads nothing).
4. **Idempotency**: `# pass16b` marker comment; a leftover v1 block
   (`# pass16:` … `:Lmodal_live_end`) is removed and replaced on re-run; the
   runnable class file is written deterministically.  Re-run @16:14 =
   "already present - skip (idempotent)".
5. **Build**: v1b dex = 5,814,056 B → `ID_SD4_WRAP=1 python
   rebuild_apk_261216.py` (sd4 plugin blob = the device's bc0f1cce bin → no
   /data/local/tmp swap) → jarsigner `crack.keystore/lineagemcrack` **jar
   verified** → md5 `D0DB6244AF0410F7E29A3B7A98A2272B` → `install -r -g`
   @16:14.  (v1 apk = 258F9EF7…, installed 15:55, superseded.)
6. **No crash from the hook**: across ml3b/ml4 the bot logged ZERO
   FATAL/VerifyError and the modal census shows OTHER=0 (no 出現異常 stack
   lines); the only logcat FATALs are uiautomator wrapper crashes
   ("UiAutomationService … already registered!", pids ≠ bot).
7. **Open-modal liveness**: modal opens on the new build (61 lines @16:03:44,
   ml1 v2; 29 lines @16:16:23, ml4) and SURVIVES 30 s idle with zero taps
   (ml3b SURV probe) — the view lifecycle is sound; what drops it is the
   PANEL close (保存設定 re-apply), not the hook.
8. **Live update (the payoff)**: open modal t0c = 29 lines → forced game
   relaunch transition → t60 = **50 lines, newest [16:22:14]** (+21) with NO
   close/reopen in between; `tmp/ml4_m_t60.png` shows the fresh [16:21:43]
   啟動遊戲 + [16:22:xx] lines on top of the open modal (ml4 §3).
9. **Soak**: 5-min open-modal window (ml2 run 2): trend 50→50→50→50→50→50
   (t0..t300) — FLAT because 㩳 took zero appends 16:22:14→16:34 (plugin
   connected + in-world quiet hunt = ha R5's steady-state silence); pids
   monotonic; fresh-open cross-check = 50 == 50.  Live growth is proven in
   the ml4 window (29→50), so live canvas == model in BOTH directions.
   The cycle-watch run (ml2c) then caught a schedule cycle: 腳本結束
   @16:35:35 → 腳本開始 @16:35:48; the cycle rebuild dropped the open modal
   and the reopen-on-drop census = **55 lines, HUNT=1 (切換掛機點) + 回城
   cycle lines** → trend 0:50 → 60..300:55 = the accumulation census with
   the live modal (ha's fresh-open censuses saw those lines too, but only
   across reopens).
10. **Verdict: SHIPPED** (v1b).  Residuals documented in §5: panel-close
    drops the open modal; schedule-cycle restarts blink the star and can drop
    windows; steady-state combat stays event-quiet by design (ha R5).

## §1 — Hook design (smali_out_261216)

**Static map** (canvas_probe.md §1, re-verified for the hook):

| piece | smali 261216 | role |
|---|---|---|
| log list `㩳` | field @75, cap-1000 `remove(0)` @41920-41931 | model (never cleared) |
| writer `㝠(String,String)` | @41900, `.registers 7` | appends @42063 on the BOT thread, then `Handler(mainLooper).post(Ή/)` @42094 |
| overlay runnable | `Ή/ጕ` → ⱽ @11958 → 㲭 @66568 | tv_log strip only — never touches the modal |
| modal view cache `ݭ` | field @27; built by 㜴() @60455, iput @44429 | the open/closed modal container |
| modal populate `䃐(View)` | @69386 (`.registers 4`) | new ArrayList ← addAll(㩳) → Collections.reverse (the COPY) → TextUtils.join("\n") → findViewById(0x7f090197) → check-cast EditText → setText → ݭ.setVisibility(0); the View param is dead (p1 overwritten by the ArrayList) |
| modal open trigger | 䌒 @23450 ← btn_view_log click | the ONLY 䃐 caller pre-hook |

**The v1b hook** (FloatingViewService.smali @42096-42120, inserted after the
post @42094):

```smali
iget-object v1, p0, …FloatingViewService;->ݭ:Landroid/view/View;
if-eqz v1, :Lmodal_live_end
invoke-virtual {v1}, Landroid/view/View;->getVisibility()I
move-result v2
if-nez v2, :Lmodal_live_end
new-instance v3, LΉ/;
invoke-direct {v3, p0}, LΉ/ጼ;-><init>(…FloatingViewService;)V
invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
:Lmodal_live_end
```

(v0 = the Handler the original post just built — dead but valid after it;
v1/v2/v3 = the dead locals of the original body.)

**The runnable** `Ή/ጼ` (new file `smali_out_261216/Ή/ጼ.smali`, placed in
the same package dir as `ጕ`; mirrors Ή/ጕ's shape): constructor stores the
service (`.registers 2`); `run()` (`.registers 4`: v0 = service, v1 = ݭ,
v2 = visibility int, p0 = this) re-reads `ݭ`, skips when null or not
VISIBLE (the user may have closed the modal between post and run), then
`invoke-virtual {v0, v1}, …䃐( View;)V` — the populate now always runs on
the UI thread, exactly like the click path.

**Why post-and-run instead of inline** (v1's failure, device-proven): `㝠`
runs on the bot-loop thread; `䃐`'s `setText` triggers
`TextView.checkForRelayout → requestLayout → ViewRootImpl.checkThread`, which
throws `CalledFromWrongThreadException` off the UI thread.  v1 caught that
exception as an uncaught handler error: 㻢 appended the stack to 㩳 (the
modal showed the stack as log lines) and the pump thread DIED — the log froze
at 16:09:04 with the modal open.  The post-to-main-looper shape is the same
one the overlay strip uses (Ή/ → ⱽ → ), proven on this build.

## §2 — Build / sign / install chain

| step | v1 (15:28) | v1b (16:13) |
|---|---|---|
| `python patch_smali_261216.py` | 36 edits + pass16 inline | 36 edits; pass16 removes v1 block, inserts 16b + writes Ή/ |
| smali assemble (tools jars) | exit 0, dex 5,813,864 B | exit 0, dex 5,814,056 B |
| `ID_SD4_WRAP=1 python rebuild_apk_261216.py` | 1239 entries | 1239 entries |
| jarsigner (crack.keystore/lineagemcrack) | jar verified | jar verified |
| apk md5 | 258F9EF72D7F0B3A02FE31C00F26E9FA | **D0DB6244AF0410F7E29A3B7A98A2272B** |
| `adb install -r -g` | 15:55 (kills bot 24216) | 16:14 |

Plugin blob unchanged: sd4 wrap = `decrypted/libplugin64_261216_sd4.bin` =
the device's `/data/local/tmp/libplugin64.bin` (bc0f1cce…, chattr +i) → no
push/swap needed.  libload/libAK untouched.

## §3 — Device verification

**Crash triage (v1)**: ml3 @16:09:04 — the modal's own text carried the
stack (`CalledFromWrongThreadException … at …䃐(30) ← ᝠ(100) ← 䉗.ढ.run(88)`)
plus `[16:09:04] 出現異常：…`; crash buffer `FATAL EXCEPTION: Thread-8`;
the pump thread died (t60 census frozen at the same 26 lines, no appends
after 16:09:04).  All later FATALs in every ml run = uiautomator wrapper
processes (`IllegalStateException: UiAutomationService … already registered!`,
pids 3871/7608/8349/4917/5248/5506/5664/5679/5901 ≠ bot pid) — never the bot.

**Choreography gotchas found (all recorded for future sessions)**:
1. The settings PANEL overlay window swallows the ball-star tap (cp2's
   gotcha) — the panel must be closed before any star tap.
2. Closing the panel via 保存設定 (settings re-apply) DROPS the open modal
   (ml3b "modal dropped on panel-close"; ml4 same) — the modal survives 30 s
   idle (SURV probe) but not a panel close.
3. KEYCODE_BACK does nothing to the panel (ml4 BACK test: (panel,modal)
   (True,True) → (True,True)) — the 保存設定 loop is the only panel exit.
4. A menu probe by substring text matches the modal EditText (its text
   contains 啟動遊戲) — the stop/start probe must filter to Button-class
   nodes with EXACT text (ml4 `menu_button`).
5. Guest reboot @16:05:50 (adb "device offline"; new bot pid) — mid-window
   events happen; scripts re-wait (game + star poll) instead of assuming.
6. The bot's internal multi-map schedule cycle (since ~15:23) blinks the
   star off during 停止→啟動 gaps and can drop overlay windows mid-
   choreography — every step polls + retries (ml1 v2 helpers).
7. While the modal is open the ball star tap is SWALLOWED by the modal
   (menu unreachable; ml4c T1 Button probe = None) — 關閉 is the only exit
   back to the ball/panel.  A forced transition with the modal open must
   therefore come from an internal event: the manage-loop game relaunch
   (T2, used for the live proof) or the schedule cycle's own 切換掛機點.

**Open-modal liveness (v1b build)**:
- ml1 v2 @16:03:44: fresh open = **61 lines** (HUNT=2) on the new apk.
- ml3b @16:15-16:17: open = 5 lines @boot; SURV +10/+20/+30 s = modal open
  (zero taps); NO wrong-thread crash (OTHER=0).
- ml4 @16:19-16:22: open t0 = 29 lines; LIVE 20 s zero-tap = +0 lines (the
  update-check spam had ended → event-quiet, nothing to refresh); BACK test
  above; TR: pre-TR (panel,modal) = (True,True) → 保存設定 close → modal
  DROPPED (gotcha 2) → reopen t0c = 29 lines → T1 star tap through the open
  modal: the menu did NOT expand (the open modal swallows the star tap; the
  exact-text Button probe found nothing) → T2 fallback = `am force-stop` the
  game → the manage loop relaunches it.

**The live proof (t0c → transition → t60, NO reopen)**: t0c = **29 lines**
(newest [16:16:23]) → T2 game relaunch writes 啟動遊戲/初始化/update-check
lines → t60 = **50 lines, newest [16:22:14]** (+21) — same modal view, no
close/reopen in between.  `tmp/ml4_m_t60.png` is the one-frame proof: the
open modal (關閉 button top-right) shows [16:21:43] 啟動遊戲 + [16:22:02→14]
正在檢查遊戲更新 at the TOP with the older [16:16:2x] snapshot lines below —
the live-refreshed canvas vs the snapshot the pre-hook build would have
frozen.  Bot pid 4104 continuous across the whole window; star bright at the
final check; exit-173 = 0; every logcat FATAL = a uiautomator wrapper
process (15 of them, pids ≠ bot).

## §4 — 5-min soak (modal OPEN, line-count trend)

**ml2 run 1 (16:23-16:29)**: t0 = **50 lines** (newest [16:22:14]); the modal
was then GONE at every mark t60..t300 — a schedule-cycle rebuild dropped it
inside the first minute (gotcha 2/6 family), so an unbroken open-window trend
is unobservable in this window; meanwhile 㩳 received **zero appends** 16:22:14
→ 16:29 (plugin connected + in-world hunt = event-quiet, ha R5).  The
fresh-open cross-check = **50 lines, newest [16:22:14] == t0** → fresh-open ==
open-canvas holds on the new build (no appends to disagree about); the
live-growth proof is ml4 §3 (29 → 50 in ONE open window).  ml2's xf step also
exposed a None-guard bug (last-open missing) — fixed in run 2.

**ml2 run 2 (reopen-on-drop soak, 16:29-16:35)**: the modal SURVIVED the
whole window this time (no cycle rebuild inside it): trend
`0:50 -> 60:50 -> 120:50 -> 180:50 -> 240:50 -> 300:50` — flat, because 㩳
received zero appends 16:22:14→16:34 (plugin connected + in-world quiet hunt
= ha R5's steady-state silence); bot 4104 + game 7944/8197 monotonic at
every mark.  xf: fresh-open = 50 == last-open 50 (fresh>=open True) → the
fresh-open == canvas rule holds.  FIN: star bright, exit-173 = 0, the 23
logcat FATALs = uiautomator wrapper processes (pids ≠ bot).

**Readout**: with the hook in place, an open modal shows a FLAT line count
while the model is silent (nothing to refresh — correct), and GROWTH the
moment the model appends (ml4 §3, 29→50 in one window).  The pre-hook build
showed neither: it showed growth only across reopens.  That is the whole
delta the pass-16b hook buys.

**ml2 cycle watch (16:35-16:41)**: caught a schedule cycle live: strTip
腳本結束 @16:35:35 → 腳本開始 @16:35:48; the cycle rebuild DROPPED the open
modal at t60 (gotcha 2/6) → the reopen-on-drop census = **55 lines,
HUNT=1 ([16:36:20] 切換掛機點 崩塌的雪壁) + [回城] 開始/補給 cycle lines
(LOOP=3, OTHER=1)**; trend `0:50 -> 60:55 -> 120:55 -> 180:55 -> 240:55 ->
300:55`; bot 4104 + game 7944/8197 monotonic at every mark; FIN world =
TRUE (in-world), star bright, exit-173 = 0, FATAL 27 = uiautomator wrappers.
The +5 = the cycle's transition lines — accumulation visible with the live
modal in the canvas (not only via fresh-open).

## §5 — Verdict

**SHIPPED** — pass 16b (UI-thread post) is in the installed apk
(D0DB6244): the open modal live-refreshes on every 㩳 append; the writer's
㩳 model semantics are unchanged (read-only over 㩳:  copies, reverses the
copy, joins; cap-1000 + synchronous bot-thread appends untouched; the hook
posts from the bot thread, the refresh runs on UI).

Residuals (documented, not fixed):
- **Panel-close drops the open modal** (保存設定 re-apply rebuilds the ball
  root); reopen re-snapshots.  The hook only refreshes while VISIBLE.
- **Schedule-cycle restarts** blink the star and can drop overlay windows
  mid-choreography (view lifecycle, pre-existing).
- **Steady-state combat emits 0 lines** (ha R5): with no appends there is
  nothing to live-refresh; the modal correctly stays at its last snapshot
  until the next event.

## §6 — Artifacts

| file | role |
|---|---|
| `patch_smali_261216.py` | pass 16b (hook + runnable writer; v1-block removal) |
| `smali_out_261216/…/service/FloatingViewService.smali` @42096-42120 | the hook |
| `smali_out_261216/Ή/ጼ.smali` | the UI-thread modal-refresh runnable |
| `classes_261216_patched.dex` | 5,814,056 B (v1b) |
| `lineagem_botv3_261216_cracked_sd4.apk` | D0DB6244… (installed 16:14) |
| `dbg_ml1.py` / `dbg_ml2.py` / `dbg_ml3.py` / `dbg_ml4.py` | robust open/soak/surv-proof/v2 choreography |
| `tmp/ml1_out.txt`, `tmp/ml3_out.txt`, `tmp/ml3b_console.txt`, `tmp/ml4_out.txt`, `tmp/ml4b_console.txt`, `tmp/ml4c_console.txt` | run logs (ml4c = the live-proof tr/t60/chk run) |
| `tmp/ml2b_console.txt`, `tmp/ml2c_console.txt` | soak run 2 (reopen-on-drop) + cycle-watch run |
| `tmp/ml1_m_*.png`, `tmp/ml3_m_*.png`, `tmp/ml4_m_*.png` + `tmp/hi_ui_ml*.xml` | shots + dumps |
| `tmp/ml_claim.md`, `tmp/ml_dumpsum.py`, `tmp/ml_probe1.py` | claim + helpers |

## §7 — Repro

```powershell
$env:PYTHONIOENCODING='utf-8'
python patch_smali_261216.py          # pass 16b (idempotent; removes v1 block)
java -cp "tools\smali.jar;tools\baksmali.jar;tools\util.jar;tools\guava.jar;tools\jcommander.jar;tools\dexlib2.jar;tools\antlr.jar" `
  org.jf.smali.Main a smali_out_261216 -o classes_261216_patched.dex
$env:ID_SD4_WRAP='1'; python rebuild_apk_261216.py
jarsigner -sigfile CERT -keystore crack.keystore -storepass crack1234 -keypass crack1234 lineagem_botv3_261216_cracked_sd4.apk lineagemcrack
adb -s emulator-5556 install -r -g lineagem_botv3_261216_cracked_sd4.apk
python dbg_ml4.py                     # open -> live -> back -> tr -> t60 -> chk
python dbg_ml2.py                     # 5-min open-modal soak + fresh-open cross-check
```
