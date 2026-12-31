# canvas_probe.md — the run-log modal "frozen canvas": snapshot by design, writer alive

**Task** (lead → canvas-probe): serializer_drop.md residual — the run-log modal canvas
was pixel-identical @ [14:55:27] across t0..t300 while the bot footer/overlay advanced
elsewhere. Decide canvas-frozen (view) vs writer-stalled (thread) vs cosmetic (reopen
suffices); patch only if writer-stalled. Static tree = smali_out_261216 (no
jadx-out_261216 exists; jadx-out = the 1209 tree, used for readable names + the
jadx↔smali maps). Device = emulator-5556 after hunt-soak-final's release (~15:19).

---

## 1. Static map — what draws the 運行日誌 modal (smali_out_261216)

**The modal is a plain EditText, not a custom canvas View.** Layout
`popup_log_history.xml` (res id 0x7f0c007e, verified in out/apk_261216res):
RelativeLayout + `EditText @id/edt_log_history` (0x7f090197, `inputType=none`,
`gravity=top`, `scrollbars=vertical`) + `AppCompatButton @id/btn_log_history_close`
(0x7f09007b, text 關閉). No onDraw, no Canvas bitmap, no writer thread, no adapter —
the earlier "lines canvas-rendered" phrasing = the EditText's rendered text region.
All line numbers = `com/lineagem/botv3/service/FloatingViewService.smali` (261216).

| piece | smali 261216 | jadx 1209 equiv | behavior |
|---|---|---|---|
| log list field | `㩳:Ljava/util/List` (init @192) | f3536 | cap 1000 (`remove(0)` when full @41924-41931); **never cleared anywhere** |
| writer (log append) | `ᝠ(String,String)` @41900 | mo4204 Ⲩ (InterfaceC1758 〡/わ) | `㩳.add("[HH:mm:ss] " + getString(0x7f11007e format_log, tag, msg))`; then `Handler(mainLooper).post(Ή/ጕ)`; **called synchronously from the bot-loop thread via the f4314 interface ref — no writer thread exists** |
| posted overlay update | `Ή/run()` → `ⱽ` @11958 → `㲭(String,String)` @66568 | m4149 ঝ | `သ:J = now` (last-log time); `㚎:TextView (tv_log).setAlpha(1)` + `setText(format_log)` — **the transient bottom overlay strip only**; never touches the modal |
| overlay fade | bridge `䌜()J` @23468 reads `သ`; runnable fades `㚎` alpha −0.05/tick after 2500 ms (jadx @2096) | anonymous Runnable | overlay strip only |
| uncaught-exception writer | `㻢(Thread,Throwable)` @67486 | m4177 | appends stacktrace lines to `㩳` (also no modal update) |
| modal view build | `㜴()View` @60455 | m4150-pattern | inflates popup_log_history into the ball root (`ⶮ/ढ.㜔()`), `addView`, `setVisibility(8)` GONE; close button listener `Ή/ᇥ` → `㝪(View,View)` @18380 = `setVisibility(8)` **only** (text kept); view cached in field `ݭ` (iput @44410) |
| modal populate | `䃐(View)` @69386 | m4215 㜡 | `new ArrayList` ← `addAll(㩳)` → `Collections.reverse` (newest-first) → `TextUtils.join("\n")` → `edt_log_history.setText` → `ݭ.setVisibility(0)` |
| modal open trigger | `btn_view_log` 0x7f0900b8 (setting_help.xml:84) → `Ή/onClick` → `䌒` @23450 → `䃐` | m4215 handler | **the ONLY caller of 䃐 — a click. No timer, no flag, no notify re-populates the modal while it is open.** |

**Stall-mechanism candidates from the task, adjudicated:**
- *"redraw gated on a flag frozen at 14:55:27"* — **no**: no flag gates the modal at
  all; the modal has no redraw path other than the click.
- *"synchronized block never re-entered"* — **no**: no lock on the append path
  (plain `ArrayList.add` from the bot thread; the only post is the overlay runnable).
- *"modal View detached/reattached losing the draw loop"* — **no draw loop exists**
  (EditText); the view is cached in `ݭ` and only toggled GONE↔VISIBLE.
- **Actual mechanism: snapshot semantics.** `edt_log_history` text is written once per
  查看運行日誌 click; while the modal stays open nothing refreshes it. The "freeze
  timestamp" is simply the snapshot time. 關閉 hides (text kept); reopen re-snapshots.

## 2. Device evidence (emulator-5556, bot 24216 continuous, game 5320)

1. **semi-default's frozen modal** (34 lines, newest [14:55:27], se_pay_t0..t120 +
   sd_modal_t0..t300 pixel-identical 14:56→15:07): the modal was opened at ~14:55:27
   and never refreshed — consistent with snapshot semantics alone.
2. **hunt-soak-final's five fresh opens** (t0/t120/t240/t300/t420 = 15:06/15:08/15:10/
   15:11/15:14, each 關閉→ball→設定→使用說明→查看運行日誌→dump; tmp/hsf_m_*.xml):
   **all = 55 lines, newest [14:57:24]** — i.e. **21 lines NEWER than the [14:55:27]
   freeze point** (啟動遊戲 @14:56:53 + 20× 正在檢查遊戲更新 @14:57:12–14:57:24).
   ⇒ the writer was alive after 14:55:27; semi-default's modal was a stale snapshot.
   Five identical re-snapshots across 8 min ⇒ `㩳` received no appends 14:57:24→15:14.
3. **canvas-probe pass** (dbg_cp1.py @15:19, tmp/cp1_out.txt):
   - pre: star running (57 px yellow; the 0-px reading on the second run = the
     settings-panel overlay dimming the star — hsf gotcha, not a bot stop);
   - n1 fresh open = **55 lines, newest [14:57:24], HUNT=1 ([14:55:13] 切換掛機點),
     卡死=0** — identical to the hsf baseline 22 min later ⇒ still silent since
     [14:57:24] (R1 = event-quiet, not resumed);
   - 關閉 → `modal_gone=True`; reopen n2 = **identical** ⇒ `n1==n2 True` — reopen
     re-snapshots the same `㩳` (the reopen path works; content equal because no
     appends happened);
   - the zone drift hsf logged (風木之城地區/安全 → 風木村莊/一般, coords
     32362,33164→32546,33240) wrote **no** log line — quiet 掛機 is event-gated;
   - tmp/cp_m_n1.png is the one-frame proof of "footer advances elsewhere": the modal
     shows the frozen 55-line snapshot while the overlay strip behind it reads
     掛機時長 00:24:37 (advancing) — snapshot vs live strip coexisting;
   - bot liveness during the silence: pid 24216 continuous (etime 29:39 @15:19),
     掛機時長 00:08:42→00:24:37, wire populated (256 B-chunk recvfrom, probe prefixes
     `'[{"child'`…), tree COUNT=1, exit-173 0, strTip toasts accumulating.
4. **R2 — thread inventory (dbg_cp2.py, 15:22)**: SIGQUIT produced no logcat thread
   dump, so `/proc/24216/task/*/comm` was listed directly (tmp/cp2_threads.txt holds
   the post-SIGQUIT logcat; the 30-name listing came from the direct /proc probe):
   30 threads = main + RenderThread +
   10× Binder + pool-1-thread-3/4 + Timer-0/1/2 + Thread-7/9/10 + GC/daemon family
   (HeapTaskDaemon, FinalizerDaemon/Watchdog, ReferenceQueueD, Jit, Profile Saver,
   Signal Catcher, queued-work-looper, process reaper, magnifier pixel, ADB-JDWP).
   **No thread named log/writer exists** — consistent with the static model: 㩳 appends
   run synchronously on the caller's (bot-loop worker) thread; there is no writer
   thread that could stall.
5. **R3 — forced transition (dbg_cp3.py, 15:23)**: cp2 first aborted (the settings
   panel's full-screen overlay window [0,0][1280,720] swallowed the ball-expand tap —
   the choreography gotcha hsf recorded); cp3 closed the panel first, then
   停止 → 啟動 (m4684 re-entry) and fresh-opened the modal: **56 lines, newest
   `[15:23:34] [系統] 切換掛機點 乾枯的不毛之地`** (tmp/cp_m_n3.png/xml; the bottom
   strip behind shows 掛機時長 reset to 00:00:13 = the restart took effect). The
   forced transition wrote its line immediately ⇒ the writer path is alive
   end-to-end and the 14:57:24→15:23 silence was **event-quiet**, not a stall.
   (Side effect noted: 停止→啟動 resets 掛機時長 and re-logs 切換掛機點 — the same
   map as the 14:55:13 line.)

## 3. The [14:57:24] silence — why it is not a stall

The per-second `正在檢查遊戲更新` spam = the update-check loop (SYS_PAT family); it
**ended at 14:57:24** when the plugin connected / the game gained focus (the loop's
exit condition). After that the bot sits in quiet 掛機 (auto-battle): every log line
is event-gated (切換掛機點 / 超出掛機範圍 / 使用道具 / 開始補給 / 記錄掛機中心-f3315 /
卡死), and a calm hunt stretch emits none. There is no writer thread that could die —
`ᝠ` appends synchronously on the caller's thread, and the same path wrote 55 lines
14:53:30→14:57:24 with no restart (pid continuous). Zero lines after 14:57:24 =
event-quiet idle, matching 卡死=0 and hunt-soak-final's R1 reading (b) leading.
Measured confirmation (R2+R3): the thread inventory shows no writer thread at all,
and forcing the one documented transition event (停止→啟動) wrote its line within
seconds (56 lines, [15:23:34]). The zone drift hsf logged (風木之城→風木村莊) wrote
nothing because zone drift is not a log gate — only the schedule/event gates are.

## 4. Verdict

**View-stale / cosmetic — reopen suffices.** The modal is a click-time snapshot of
`㩳`; while open it never refreshes (no redraw path exists in code), so an open modal
freezes at its open time by design. The writer is alive (21 lines post-freeze-point;
synchronous appends; no thread to stall). The post-14:57:24 silence is event-quiet
idle, not a stall. **Patch: NOT implemented** (the task's patch branch is
writer-stalled; view-stale = document). Optional candidate, documented only:
refresh `edt_log_history` inside `ᝠ` when `ݭ` is visible (hook after the
`Handler.post` @42094: `if ݭ visibility == 0 → run the 䃐 body`) ≈ 8 smali
instructions, but it changes the dex md5 → rebuild + reinstall + game restart; only
worth it if a live-updating modal is wanted. Residual closure: serializer_drop §6.2
"run-log writer/canvas stalled" → **cosmetic snapshot + event-quiet idle**; R1 = (b). Both halves of serializer_drop
§6.2's "residual for next session" are now measured, not argued: R2 (thread
inventory: no writer thread exists) and R3 (forced 停止→啟動 transition wrote
[15:23:34] within seconds). The writer-stalled branch is empirically dead; the
stale-render branch is the whole story.

## 5. Artifacts

- Script: [`dbg_cp1.py`](dbg_cp1.py); run log [`tmp/cp1_out.txt`](tmp/cp1_out.txt);
  claim [`tmp/cp_claim.md`](tmp/cp_claim.md).
- Supplement: [`dbg_cp2.py`](dbg_cp2.py) (R2 SIGQUIT/thread probe; aborted at R3 on
  the panel-overlay tap gotcha), [`dbg_cp3.py`](dbg_cp3.py) (R3 retry, clean),
  tmp/cp2_threads.txt, tmp/cp3_out.txt, tmp/cp_stopped.png, tmp/cp_restarted.png.
- Shots/dumps: tmp/cp_m_n1.png+xml, tmp/cp_m_n2.png+xml (fresh-open + reopen pair,
  identical), tmp/cp_m_n3.png+xml (post-transition 56-line census), tmp/cp_world.png,
  tmp/cp_final.png, tmp/cp_final3.png (clean end states: modal+panel closed).
- Cross-refs: tmp/hsf_m_t0..t420.xml + tmp/hsf2_out.txt + tmp/hsf3_out.txt +
  tmp/hsf_claim.md (hunt-soak-final), se_pay_t*.png/xml + sd_modal_t*.png
  (semi-default/serializer-drop), [hunt_soak_final.md](hunt_soak_final.md) §3/§8 R1,
  [serializer_drop.md](serializer_drop.md) §6.2/§7, [semi_default.md](semi_default.md) §9,
  [botloop_analysis.md](botloop_analysis.md) §9.4 (m4538→mo4204→f3536+m4149 chain).
