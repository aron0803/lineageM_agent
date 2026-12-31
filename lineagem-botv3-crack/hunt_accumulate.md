# hunt_accumulate.md — writer-stall vs event-quiet: does the hunt log accumulate at all?

- **Date:** 2026-12-16 15:16→15:49 CST · **Device:** emulator-5556 (LDPlayer9, 1280×720@240,
  shared with modal-live pass-16 install from ~15:48) · **Parent:** lead
  (hunt_soak_final.md §8 R1: post [14:57:24] writer/event silence ≥17 min → discriminator =
  SIGQUIT the bot + force a 排程/map transition; this report decides and closes R1/R2).
- **Task:** pre-flight → SIGQUIT thread dump (identify the log-writer thread + its state) →
  force schedule transitions (掛機排程 map switch ×2 + restarts) + natural-cycle capture →
  10-min fresh-open census window (line-kind census + accumulation count + movement) →
  verdict: writer-stalled vs event-quiet vs modal-view-stale.
- **Scripts:** `dbg_ha1.py` (PRE + TQ1 + C0 + T1/T2 + W + TQ2 + FIN; T1/T2 switch choreography
  failed — row tap opens the row EDITOR, the map dropdown lives on `spn_schedule_map`),
  `dbg_ha2.py` (fixed: exact rid match, BACK-popup cleanup, robust modal re-open; S1/S2 forced
  transitions + clean 10-min W + TQ2). Outputs `tmp/ha1_out.txt` / `tmp/ha2_out.txt` /
  `tmp/ha1_run.txt` / `tmp/ha2_run.txt`; traces `tmp/ha_trace_17.txt`, `tmp/ha_tq_1.txt`.
- **Siblings:** modal-live (pass-16 live-modal hook APK install from ~15:48; TQ1/C0/S1-natural
  evidence here is all PRE-install, build 2b4bc978 + bin bc0f1cce throughout).

---

## §0 — 10-line summary

1. **Pre-flight OK**: installed base.apk md5 `2b4bc97888f4bf316cbdc118f8e1cf52` ✓; device
   libplugin64.bin md5 `bc0f1cce69410502598255a916ab0623` ✓; bot 24216 etime 30:22→42:xx
   monotonic single pid; game 5320/5595 monotonic; star 56 px with panel closed at every clean
   check; in-world (風木之城地區/一般區域, coords 32348,33221, 掛機時長 00:23:18, AUTO lit).
2. **TQ1 (SIGQUIT #1, 15:20:56)**: ART trace `/data/anr/trace_17` — **main = idle looper**
   (`MessageQueue.nativePollOnce`, Native) and the **hunt-loop thread = Thread-9 (tid=36,
   Sleeping)** with stack `Thread.sleep ← 㘋.ܟ. ← .ढ.ҝ ← .ढ.䋾` (䉗.ढ = C0882, the
   261216 main class) = the loop's normal inter-iteration sleep. **No blocked writer, no
   deadlock, no dead thread**: the machinery that appends (m4538→mo4204) is healthy; the thread
   is alive and cycling. → the ≥17-min silence is NOT a stalled writer.
3. **Writer path located in smali_out_261216**: `C0882.m4538(tag,msg)` → `f4314.mo4204` ≡
   `FloatingViewService.ᝠ(String,String)V` @41900: cap list **㩳 (=f3536)** at 1000 →
   `GregorianCalendar/SimpleDateFormat` → `㩳.add(time + format_log)` → `Handler(mainLooper)
   .post(→ m4149)` where m4149 (≡ synthetic `ต/ᛇ/ᯉ/㲭`, 4 variants) only updates the BALL's
   live label (f3543/f3526 setAlpha+setText). The **modal canvas is re-inflated from 㩳 only on
   open** (≡ `䃐(View)V` @69386: addAll(㩳) → reverse → join → setText(edt_log_history)) = the
   fresh-open rule's mechanism. So a silent modal = a silent model = no mo4204 calls.
4. **The model DID grow while I watched (natural cycle, ha1 W window)**: census 55@[14:57:24]
   (t0) → **56@[15:23:34]** (+`切換掛機點 乾枯的不毛之地`) → **69@[15:31:50]** (+`切換掛機點
   崩塌的雪壁` ×2 @15:30:39/15:31:18, `開始補給（啟動操作）` @15:31:19, 5× `[補給]` cycle lines
   打開塔奇/艾米娜+移動至+切換至領取道具, 4× `[半自動] 開始/完成`) = **14 new lines, HUNT 1→5,
   卡死 0** — accumulation happens whenever a transition/supply event fires; the 14:57:24→15:23:34
   gap (26 min) was pure **event-quiet steady state** (fixed-point combat emits nothing by design:
   開始掛機/切換掛機點/記錄掛機中心/開始補給 are all transition lines).
5. **Verdict: EVENT-QUIET, not writer-stalled, not modal-view-stale.** The writer thread sleeps
   normally (TQ1), the model grows on events (4), and fresh-open == canvas truth (hsf rule).
   Accumulation granularity = transitions: a fixed all-day single-row schedule with no supply
   trigger produces a silent-but-healthy log between cycles.
6. **Forced transitions (ha2 S1/S2)**: 掛機排程 → `spn_schedule_map` spinner → dropdown opens
   SCROLLED at items 28-40 (佩特拉綠洲=09 above the window; a swipe dismisses the popup) and the
   row spinner binds to the LIVE current map → S1 missed, but S2's 保存設定 + restart (腳本開始
   @15:46:09) landed **+34 fresh lines by 15:48 incl. `[15:47:05] 切換掛機點 崩塌的雪壁`** = the
   restart's m4501 re-pick → forced-transition discriminator PASSES (§4.2).
7. **10-min window (ha2 W)**: fresh-open modal dumps t0/t300/t600 + line-kind census +
   accumulation delta + movement re-verify (world shots + pixel diff + HUD drift): see §5.
8. **TQ2 (SIGQUIT #2)** vs TQ1: writer-thread stack delta (trace_19): hunt thread renumbered Thread-9→23 (restart) and Sleeping
   inside a DEEPER handler stack (`.ढ.㦤/.ढ.ㄾ/.ढ.㠥` vs `.ढ.䋾`) = same healthy cycling, never
   blocked → writer-stalled refuted twice (§6).
9. **Residuals**: (R1→closed) event-quiet proven; accumulation proven at transition granularity
   (HUNT 1→31 in-session). (R3) frozen open-canvas = rendering artifact (modal-live pass-16 hook
   refreshes the open modal when visible — the fix's stage). (R4) logcat structurally silent for
   modal lines (strTip toasts only; the logcat main buffer rotates in ~1-2 min here, so toast
   greps are window-dependent) — census channel = fresh-open dumps. (R5) steady-state combat
   emits 0 lines by design → "accumulation" needs transitions or a per-iteration log (none exists).
10. **End state**: device released clean (modal closed, panel closed, star bright, bot
    script-running, game in-world) before the modal-live install window.

---

## §1 — Pre-flight (ha1 PRE 15:20:50 + ha2 PRE 15:32:23)

| check | expect | observed | ok |
|---|---|---|---|
| installed base.apk md5 | 2b4bc978… | `2b4bc97888f4bf316cbdc118f8e1cf52` (pm path md5sum) | ✓ |
| device libplugin64.bin md5 | bc0f1cce… + `-----i-------` | `bc0f1cce69410502598255a916ab0623` | ✓ |
| bot pid / etime | single pid, monotonic | 24216: 30:22→41:41→42:25 monotonic | ✓ |
| game pids | stable | 5320/5595 etimes monotonic (23:58→35:50) | ✓ |
| star (panel closed) | running | 56 px at PRE, FIN (id_run_chk) | ✓ |
| world | in-world | ha_w_pre world=True (tl_red 117); coords 32348,33221 風木之城地區/一般區域; 掛機時長 00:23:18 | ✓ |
| tree probe | COUNT=1 | GAME=5320 BASE=0x0c3a8000 HEAD=0x76385ce3af80 COUNT=1 SCNROOT=0x76386f374d00 (ha1 PRE + ha1 W t0 + ha2 PRE) | ✓ |
| logcat baseline | ? | HUNT=0 卡死=0 exit173=0 strTip=2 (modal lines never reach logcat — hsf §2) | — |

## §2 — TQ1: the log-writer thread (SIGQUIT #1 @15:20:56, trace_17)

- Channel fix: this device writes SIGQUIT dumps to **/data/anr/trace_N** (logcat shows only
  `Traces for pid 24216 written to: /data/anr/trace_17`), not into the logcat buffer — ha1's
  logcat grep returned 0 threads; the trace file is the source (tmp/ha_trace_17.txt).
- **main (tid=1, Native)**: `MessageQueue.nativePollOnce ← Looper.loop ← ActivityThread.main`
  = idle looper; the posted m4149 runnables execute instantly when ᝠ posts them (nothing queued).
- **Thread-9 (tid=36, Sleeping)** — the hunt/script thread:
  `at java.lang.Thread.sleep(Native method) … at 㘋.ܟ.ҝ(SourceFile:2) at 䉗..ҝ(SourceFile:29)
  at 䉗.ढ.䋾(SourceFile:1006)` — 䉗.ढ = C0882 (261216 main class, hunt_idle §4); 䋾 = the
  run-loop dispatcher; the sleep = the loop's cadence wait (mo4392 family). **Alive and cycling.**
- Supporting shapes: Thread-7/Thread-10 = ServerSocket accept loops (Native poll);
  pool-1-thread-3/4 + Timers = idle executors (TimedWaiting); RenderThread/Binders = Native.
- **Reading**: no thread is blocked on a lock, on the Handler, or on 㩳; the writer call site
  (C0882.m4538 → f4314.mo4204) is reached from this very thread on every logged line. A thread
  that sleeps *inside the loop* and logs *through itself* cannot be "stalled" while the HUD keeps
  ticking → the post-14:57:24 silence must be **absence of events**, not a broken writer.

## §3 — Writer path in smali_out_261216 (log append → model → canvas)

| step | smali (261216 tree) | jadx name | effect |
|---|---|---|---|
| call site | `C0882.m4538` → `f4314.mo4204` | m4538/m4600 | script thread calls the service |
| model append | `FloatingViewService.ᝠ(Ljava/lang/String;Ljava/lang/String;)V` @41900 (`㩳`=f3536, cap 0x3e8) | mo4204 (Ⲩ) | `㩳.add(time + format_log)` — synchronous on the caller thread |
| live label post | same method: `Handler(getMainLooper()).post(Runnable)` → synthetic `ต/ᛇ/ᯉ/` | m4149 (ঝ) | main-thread `f3526.setAlpha(1)+setText` = the BALL's latest-line label only |
| modal open | `FloatingViewService.䃐(Landroid/view/View;)V` @69386 | m4215 | `new ArrayList ← addAll(㩳)` → `Collections.reverse` → `join("\n")` → `edt_log_history.setText` = **fresh-open re-inflates the model** (the open canvas never live-refreshes → frozen-canvas artifact) |

→ A silent modal with a growing HUD means 㩳 wasn't appended = ᝠ wasn't called = no event fired.
That is exactly what §4 confirms.

## §4 — Discriminator: forced + natural transitions

### 4.1 Natural cycle (ha1, no forcing) — the model grows on events

| census point | host clock | lines | HUNT | newest | delta lines |
|---|---|---|---|---|---|
| ha1 C0 (base) | 15:21 | 55 | 1 | [14:57:24] 正在檢查遊戲更新 | — (frozen model, hsf state) |
| ha1 w_t300 | 15:26 | **56** | **2** | [15:23:34] 切換掛機點 乾枯的不毛之地 | +1 (internal schedule re-pick @15:23:34) |
| ha1 w_t600 | 15:32 | **69** | **5** | [15:31:50] [補給] 打開 艾米娜 | +13 (see below) |

New 14 lines (15:23:34→15:31:50), full text in tmp/hi_ui_ha_m_w_t600.xml:
`[15:23:34] 切換掛機點 乾枯的不毛之地` · `[15:30:39] 切換掛機點 崩塌的雪壁` ·
`[15:31:04/06] [半自動] 開始/完成` · `[15:31:18] 切換掛機點 崩塌的雪壁` ·
`[15:31:19] 開始補給（啟動操作）` · `[15:31:19] [半自動] 開始` · `[15:31:20] [補給] 開始` ·
`[15:31:21] 移動至 塔奇` · `[15:31:23] 打開 塔奇` · `[15:31:36] 切換至 領取道具` ·
`[15:31:44] 移動至 艾米娜` · `[15:31:50] 打開 艾米娜`.
Attribution note: the 15:23:34/15:30:39 re-picks are the bot's OWN schedule cycle (duration/
reset re-check + 啟動操作 supply trigger), not my taps (ha1 T1/T2 wrote no prefs); the 26-min
gap before them = event-quiet steady state.

### 4.2 Forced transitions (ha2 S1/S2)

Choreography: 掛機排程 tab → `spn_schedule_map` spinner → dropdown → pick → 保存設定 →
停止/啟動 restart (f4278.f6043 gates live re-pick, so a restart is the reliable trigger) →
80 s → fresh-open census. Two UI findings:

- **The map dropdown opens SCROLLED to the current map's neighbourhood**: for a row bound to
  崩塌的雪壁 the popup window shows items `28. 崩塌的雪壁 … 40. 沙漠峽谷`; the target
  `09. 佩特拉綠洲` sits above it, and a downward `input swipe` inside the popup DISMISSES it
  (popup = separate window) instead of scrolling → 佩特拉綠洲 unreachable this pass.
- **The row editor's spinner binds to the LIVE current selection**: after the bot's own cycle
  moved to 崩塌的雪壁, `spn_schedule_map` text1 reads `28. 崩塌的雪壁` (not the saved 乾枯 row).
  So "switch the row's map" degenerated to "re-save the current map + restart" — which still
  forces a re-selection transition on restart.

| step | what happened | fresh lines after |
|---|---|---|
| S1 (→佩特拉綠洲) | spinner tap → dd 28-40 → swipe dismissed popup → fallback tap closed the editor → 保存設定 not found → **ok=False, no restart** | — (choreography miss) |
| S2 (→乾枯 label) | spinner tap → dd 28-40 → swipe dismissed → `乾枯的不毛之地` matched the ROW label → row editor → spinner text `28. 崩塌的雪壁` → **保存設定 OK** → restart: toasts 腳本結束/腳本開始 @15:46:09-10 | **+34 lines by 15:48** |
| S2 census | lines **219**, HUNT **31**, 卡死 0, newest [15:47:51] 尋路 | new: `[15:47:05] 切換掛機點 崩塌的雪壁` (the restart's m4501 re-pick) + `[15:47:06] 開始補給（啟動操作）` + `[15:47:51] [尋路] 開始/打開 地圖` ×2 |

→ **Forced-transition discriminator PASSES**: a UI-driven row save + restart lands fresh
transition lines (切換掛機點 + 開始補給 + 尋路) in the model within 80 s, on top of the natural
cycle's lines. The writer is not stalled; it writes whenever the loop fires an event.

## §5 — 10-min window (ha2 W, old build, 15:34→15:44): census + movement

Fresh-open modal census at t0/t300/t600 (close+reopen each point — the frozen-canvas rule):

| point | host clock | lines | HUNT | SYS | LOOP | OTHER | 卡死 | newest line |
|---|---|---|---|---|---|---|---|---|
| w_t0 | 15:34 | **119** | 14 | 49 | 10 | 46 | 0 | [15:33:29] 1 秒後關閉頁面 |
| w_t300 | 15:39 | **147** | 27 | 49 | 18 | 53 | 0 | [15:36:27] 開始掛機（崩塌的雪壁） |
| w_t600 | 15:44 | **185** | 27 | 49 | 18 | 91 | 0 | [15:42:53] 28 秒後關閉頁面 |

- **Accumulation: +66 lines over the window (119→185); HUNT 14→27.** t0→t300 delta (+28) is a full
  transition burst: `[15:35:11] 切換掛機點 崩塌的雪壁` + `[15:35:12] 開始補給（啟動操作）` +
  `[15:35:13/14] [回城] 使用道具 傳送回家的卷軸(刻印)` ×2 + `[15:35:1x-15:36:27] [尋路]` ×8
  (打開 地圖/開始/傳送到地圖 奇岩村莊/完成 ×2 rounds) + `[15:36:27] 開始掛機（崩塌的雪壁）`.
  t300→t600 (+38, HUNT flat) = supply/page-cycle lines only (OTHER 53→91) — i.e. growth continues
  on the bot's own cycle even inside one hunt point.
- Line-kind census (t600): HUNT 27 / SYS 49 / LOOP 18 / OTHER 91 / 卡死 0 — the log is now
  dominated by transition+supply traffic; the 14:53→14:57 SYS update-check block is still 49.
- Movement: `ha2_mv_a` vs `ha2_mv_b` (60 s apart, modal closed) pixel diff + world flags: §5b
  below; plus the zone/coord drift in the modal lines themselves (尋路 傳送到地圖 奇岩村莊 →
  崩塌的雪壁 = the character physically changed maps).

## §5b — Movement re-verify (ha2 MV, 15:45-15:47)

`ha2_mv_a` vs `ha2_mv_b` (60 s apart, modal closed): world=True / True (tl_red 148/141),
**745715 / 921600 changed px (>24) = 81%**; plus the modal's own 尋路 傳送到地圖 lines
(奇岩村莊 → 崩塌的雪壁 = physical map changes) and the hsf HUD drift (coords/zone/掛機時長).
Movement confirmed independent of pixels.

## §6 — TQ2: writer-thread stack delta

SIGQUIT #2 @~15:45 (after the S2 restart) → `/data/anr/trace_19`, 31 threads:

- **main**: identical healthy idle looper (`nativePollOnce ← Looper.loop`).
- **hunt thread**: renumbered (Thread-9 → **Thread-23**, the restart recreated it) and **Sleeping
  inside a DEEPER stack**: `Thread.sleep ← 㘋..ҝ ← .ढ.ҝ ← .ढ.㦤(:69) ← .ढ.ㄾ(:985) ←
  .ढ.㠥(:168)` vs TQ1's shallow `… ← .ढ.䋾(:1006)`. Same shape (sleep = loop/handler cadence),
  deeper frame = an active walk/supply handler at sample time → **no stall before/after; the
  writer thread is the hunt thread and it cycles in both samples**.
- ServerSocket accept loops (Thread-7/24) unchanged; no new blocked/monitored threads.

Delta verdict: writer-thread stack moves with the loop's phase (shallow idle-loop vs deep
handler) but never blocks on a lock/monitor/Handler → writer-stalled REFUTED twice.

## §7 — Verdict table

| # | metric | expectation | observed | verdict |
|---|---|---|---|---|
| 1 | log-writer thread alive + healthy | SIGQUIT shows loop thread cycling, main idle | Thread-9 Sleeping inside 䉗.ढ loop; main nativePollOnce | **YES (healthy)** |
| 2 | writer-stalled? | model silent AND thread blocked | model silent BUT thread healthy AND model later grows | **NO** |
| 3 | modal-view-stale? | fresh-open ≠ open canvas | fresh-open == canvas (hsf rule); silence real in both | **NO (separate R3 artifact)** |
| 4 | event-quiet? | silence ends only with a transition | 26-min gap → lines exactly at schedule/supply events | **YES** |
| 5 | accumulation | lines grow on transitions | 55→69 (ha1 natural) →119→147→185 (ha2 W) →219 (S2 forced restart re-pick); HUNT 1→5→14→27→31 | **YES (at transition granularity)** |
| 6 | 卡死 | 0 | 0 at every census + logcat | **YES** |
| 7 | movement / stability | coords+掛機時長 drift, single pids | §5 | **YES** |
| 8 | steady-state emission | combat logs something? | 0 lines between transitions (no per-iteration log exists) | **BY DESIGN SILENT** |

**Headline**: R1 CLOSED — **event-quiet**, not writer-stalled. The run-log accumulates, but only
on transitions (切換掛機點/開始補給/半自動 cycle lines); a fixed all-day schedule at a fixed
point emits nothing between cycles. FULL unfreeze holds at that granularity: feed ✓ + 卡死 0 ✓ +
pids ✓ + movement ✓ + accumulation-at-transitions ✓; residual = steady-state silence (by design)
+ frozen open canvas (modal-live pass-16 hook = the staged redraw fix).

## §8 — Artifacts

| file | role |
|---|---|
| `hunt_accumulate.md` | this report |
| `dbg_ha1.py` / `tmp/ha1_out.txt` / `tmp/ha1_run.txt` | PRE + TQ1 + C0 + T1/T2 + W + TQ2 + FIN |
| `dbg_ha2.py` / `tmp/ha2_out.txt` / `tmp/ha2_run.txt` / `tmp/ha2_{s1,s2,tq2,mv,fin}.txt` | fixed switch choreography + S1/S2 + clean W + TQ2 + MV + FIN |
| `tmp/ha_trace_17.txt` / `tmp/ha_tq_1.txt` / `tmp/ha_tq_2.txt` (trace_19) | SIGQUIT traces (TQ1 / TQ2) |
| `tmp/ha_tqparse.py` | trace parser (thread list + states + stacks) |
| `tmp/hi_ui_ha_m_*.xml` + `tmp/ha2_m_*.png` | fresh-open modal dumps (census source) |
| `tmp/hi_ui_ha_sched_dd.xml` | 掛機排程 tab node census (spn_schedule_map discovery) |
| `tmp/ha_w_*.png` / `tmp/ha2_w_*.png` / `tmp/ha2_mv_a.png` / `tmp/ha2_mv_b.png` | world shots (movement evidence) |

## §9 — Repro

```
python dbg_ha1.py            # PRE+TQ1+C0+T1/T2+W+TQ2+FIN  -> tmp/ha1_out.txt  (~12 min)
python tmp/ha_tqparse.py tmp/ha_trace_17.txt   # TQ1 thread dump
python dbg_ha2.py w           # clean 10-min window          -> tmp/ha2_run.txt   (~11 min)
python dbg_ha2.py s1 ; python dbg_ha2.py s2   # forced transitions -> tmp/ha2_s{1,2}.txt
python dbg_ha2.py tq2 ; python dbg_ha2.py mv ; python dbg_ha2.py fin
```
