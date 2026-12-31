# hunt_soak_final.md — the accumulation session: does the hunt log grow past the 14:55 payoff?

- **Date:** 2026-12-16 15:01→15:15 CST · **Device:** emulator-5556 (LDPlayer9, 1280×720@240,
  shared with serializer-drop per tmp/hsf_claim.md) · **Parent:** lead
  (semi_default.md §8-9: sd4 first-gate bypass → wire POPULATED @14:54; modal census HUNT=1
  @14:55:13 + 卡死=0; 34 lines frozen at [14:55:27]; **accumulation left to this session**).
- **Task:** pre-flight identities + bot state → canvas-free logcat census → run-log modal
  screenshots t0/t120/t240/t300 **fresh-open each time** (beat the frozen canvas) → 10-min soak
  (pid stability + exit-173 + @lmv3eng recv-size/populated-lens census + 卡死 frequency) →
  movement evidence → verdict table → fold serializer-drop's pending t0..t300 numbers.
- **Scripts:** `dbg_hsf1.py` (pre-flight P0 + channel probes), `dbg_hsf2.py` (P1 + 10-min soak
  + census loop + strace/probe hook), `dbg_hsf3.py` (supplement: bright-star fix + the strace
  census dbg_hsf2's t==150 hook never fired on a 60-multiple tick loop + clean movement pair +
  5th census point). Outputs `tmp/hsf1_out.txt` / `tmp/hsf2_out.txt` / `tmp/hsf3_out.txt`.
- **Siblings:** serializer-drop (their payoff artifacts folded in §7; claim note absent — see §7).

---

## §0 — 10-line summary

1. **Pre-flight OK**: installed base.apk md5 `2b4bc97888f4bf316cbdc118f8e1cf52` (= cracked_sd4)
   ✓; device `/data/local/tmp/libplugin64.bin` md5 `bc0f1cce69410502598255a916ab0623` (sd4.bin,
   `-----i-------` chattr +i) ✓; game 5320 (+child 5595) loaded (BASE=0x0c3a8000) and IN-WORLD
   (風木之城地區, 自動戰鬥中); bot pid 24216 alive. **Star false-negative explained**: the
   settings panel serializer-drop left open DIMS the ball star (yellow→olive r≈138 < 180) →
   `is_running()` 0 px; with the panel closed the star reads **56 px = running** at P1, S1 and S5
   → script running the whole window, never restarted.
2. **The frozen canvas was real, and it hid +21 lines**: every prior census (hunt-idle 21-line,
   semi-default/serializer-drop 34-line @ [14:55:27]) read a canvas frozen while open. A FRESH
   close+reopen renders the true log: **55 lines**, newest `[14:57:24][系統] 正在檢查遊戲更新`
   — i.e. the log DID grow post-population (34→55: +`啟動遊戲` @14:56:53 + 20× 正在檢查遊戲更新
   @14:57:12-24) but then **went silent**: identical 55@[14:57:24] at t0/t120/t240/t300/t420
   (15:06→15:14, ~17 min). HUNT = **1** (`[14:55:13][系統] 切換掛機點 乾枯的不毛之地`) at every
   point; 卡死 = **0** at every point.
3. **Verdict: PARTIAL unfreeze — feed YES, accumulation NO.** Populated wire ✓ (own 60 s window:
   @lmv3eng recvfrom(256B-chunk) = **24531** + mixed forms {71:132, 115:78, 159:41, 199:49,
   51:211, 31:67, 7:51, 135:55, 179:35, 192:24, 243:2}, **95B absent from the pump histogram**;
   probe-slot prefixes `'[{\"child'/'[{\"quest'/'[{\"categ'/'[{\"buffI'/'[{\"isEqu'/'ted":tru'/
   '":"succe' with lens 3850/10260/30562/215/37 = the 14621-class and bigger) ✓; 卡死 0 ✓;
   pids/exit-173 stable ✓; movement ✓ — **but** hunt-line accumulation beyond the single
   14:55:13 切換掛機點 never happened: the modal log writer stalled at [14:57:24] while the bot
   kept fighting and moving (掛機時長 00:08:42→00:16:42, coords 32362,33164→32546,33240, zone
   label 風木之城地區/安全區域→風木村莊/一般區域, 37-77% pixel diffs).
4. **Logcat is structurally silent for modal lines** (canvas-free channel = strTip lifecycle
   toasts + fresh-open dumps only): 8 logcat samples over the window (buffer 14:56:20→15:14,
   390→7900 lines) = **0 HUNT / 0 卡死 / 0 exit-173**; only `strTip=超級使用者授予了「殼層」`
   toasts (~30 s cadence) accumulate. serializer-drop's payoff grep agrees (0/0).
5. **Stability**: bot 24216 etime 15:32→24:34 monotonic single pid; game 5320/5595 etimes
   monotonic; exit-173 = 0 everywhere; tree COUNT=1 + HEAD/SCNROOT identical at t0 and final
   (queue drains one record per poll by design); star bright at both clean checks.
6. **Movement evidence**: hsf_w_t0 (in-world, clean) vs hsf_w_supA/supB (45 s apart, modal
   closed): 336851/921600 changed px = attack-animation/walk churn; plus the HUD/coord/zone/
   掛機時長 drift above = character-movement proof independent of pixels.
7. **Fold-in (serializer-drop)**: no `sd_claim.md` in tmp/ → folded from artifacts on disk +
   their 15:12 reply: sd_modal_t0 vs t300 pixel-identical log region (34 frozen @ [14:55:27]);
   their soak_end strace hist `{256:30270, 51:293, 71:125, 95:81, 159:81, 31:80, 7:72, 135:68}`
   + lmv_connects=938 + U2rf95=0 (same 256B-chunk populated signature as my window); COUNT=1 ×10
   t0..t270; bot runtime footer advanced 00:07:04→00:08:07 across their window (loop alive);
   sd_final.png in tmp/. Their "canvas frozen OR writer stalled" split is now decided: **both**
   — frozen canvas explains the hidden +21 lines, writer stall explains the post-14:57:24 silence.
8. **Residual list**: (R1) modal log writer silent ≥17 min post [14:57:24] despite alive+moving+
   populated wire → hunt-loop emissions (開始掛機/記錄掛機中心/超出掛機範圍/使用道具/開始補給/
   溶解装备) absent; readings: (a) writer/thread stall after the 14:57 update-check burst,
   (b) steady-state combat at a fixed point = no transition events to log. Next discriminator:
   force a waypoint/supply event (toggle 掛機排程 or a map move) and watch for a fresh line.
   (R2) HUNT accumulation = 1 line → H3+H4 compose at line level but accumulation unproven.
   (R3) frozen canvas = rendering artifact (confirmed by fresh open); the post-14:57:24 silence
   is real in both canvas and fresh dumps. (R4) logcat silent for modal lines (structural).
9. **Choreography rules added to the family kit**: close+reopen the modal for every census point
   (the open canvas freezes); close the settings panel (保存設定) before any star check (the
   overlay dims the star → false negative); the modal 關閉 tap returns to the panel, not the ball
   (panel residue = serializer-drop's end state, closed here via 保存設定).
10. **End state**: device released clean — modal closed, panel closed, star bright (56 px), bot
    24216 script-running, game 5320 in-world, bin/APK untouched (sd4 build live throughout).

---

## §1 — Pre-flight (P0 + P1)

| check | expect | observed @15:03-15:06 | ok |
|---|---|---|---|
| installed base.apk md5 | 2b4bc978… (cracked_sd4) | `2b4bc97888f4bf316cbdc118f8e1cf52` | ✓ |
| device libplugin64.bin md5 | bc0f1cce… (sd4.bin) | `bc0f1cce69410502598255a916ab0623` + `-----i-------` | ✓ |
| bot pid / script | running (star) | 24216 etime 13:25; star 0 px **with panel open** → panel closed → **56 px = running** | ✓* |
| game pid / plugin / world | loaded + in-world | 5320 (+5595), BASE=0x0c3a8000, COUNT=1 SCNROOT set; hsf_p0_world world=True (after panel close; first shot under overlay read False) | ✓ |
| logcat baseline | ? | buffer 14:56:20→15:04: HUNT 0 / 卡死 0 / exit173 0 | — |
| settings panel | closed | OPEN on 使用說明 (serializer-drop payoff residue) → 保存設定 closed it | fixed |

\* star recipe fix: `is_running()` scans x∈[1230,1280), y∈[160,320) for r>180,130<g<220,b<110;
the panel overlay multiplies the star to ~(138,122,32) → 0 px. Pixel proof: whole-frame yellow
scan = 0 with panel open vs 56 px in the star box with it closed (tmp/hsf_px.py, hsf_px2.py).

## §2 — Channel probes (canvas-free census)

- **logcat**: 8 samples (t0…final, 15:06→15:14): `HUNT=0 卡死=0 exit173=0` every time; the only
  growing lines are `System.err … strTip=超級使用者授予了「殼層」` toasts (2→23 across the window,
  ~30 s cadence = the su-grant toast of the 30 s 掛機範圍檢測 polls). Buffer grew 390→7900 lines.
  → **the bot's edt_log_history lines never reach logcat**; the canvas-free channel is (a) strTip
  lifecycle greps and (b) fresh-open edt_log_history dumps (§3).
- **fresh-open rule**: the run-log TextView canvas freezes while the modal stays open (three
  sessions' frozen censuses). Close (關閉 @1223,42) + reopen (設定→使用說明→查看運行日誌)
  re-inflates the view and renders the true text — the census below is dump-text, not pixels.

## §3 — Modal census (fresh open at every point)

| point | host clock | lines | HUNT | SYS | 卡死 | newest line | shot / dump |
|---|---|---|---|---|---|---|---|
| t0 | 15:06 | **55** | 1 | 49 | 0 | [14:57:24][系統] 正在檢查遊戲更新 | hsf_m_t0.png / hsf_m_t0.xml |
| t120 | 15:08 | 55 | 1 | 49 | 0 | same | hsf_m_t120.* |
| t240 | 15:10 | 55 | 1 | 49 | 0 | same | hsf_m_t240.* |
| t300 | 15:11 | 55 | 1 | 49 | 0 | same | hsf_m_t300.* |
| t420 (supplement) | 15:14 | 55 | 1 | 49 | 0 | same | hsf_m_t420.* |

- The single HUNT line at every point: `[14:55:13][系統] 切換掛機點 乾枯的不毛之地`.
- **34→55 delta** (vs the frozen census) = `[14:56:53][系統] 啟動遊戲` + 20× `[14:57:12…24]
  [系統] 正在檢查遊戲更新` — the post-population growth burst; then silence for ≥17 min
  (t420 = 15:14 still newest [14:57:24]) while 掛機時長 kept ticking → writer stall or
  event-quiet steady state, not a dead bot (§6).
- Full 55-line text: tmp/hsf_m_t0.xml (parsed by tmp/hsf_dump55.py); kind census per point in
  tmp/hsf2_out.txt / tmp/hsf3_out.txt.
- **Mechanism (canvas-probe static pass, smali_out_261216 FloatingViewService)**: the modal
  (edt_log_history, field ݭ, layout popup_log_history) is re-populated ONLY on the
  查看運行日誌 click (䃐/m4215-equivalent @FVS.smali:69386: addAll(㩳)→reverse→join→setText→
  VISIBLE); the writer (ᝠ/mo4204 @41900) appends to list 㩳 and posts ONLY the overlay strip
  runnable (tv_log fade) — nothing re-populates an OPEN modal (snapshot-by-design), and 關閉 =
  GONE-only (text kept, view cached). ⇒ the frozen 34-line canvas = a stale snapshot of 㩳 taken
  at open time; my five fresh opens each re-read 㩳 and all returned 55 lines ⇒ **㩳 itself
  stopped growing at [14:57:24]** (past that point the silence is in the list, not the render),
  and with no writer thread in the static model (appends synchronous from the bot loop) the
  residual reduces to bot-loop event silence — see §8 R1.

## §4 — Soak stability (10-min window 15:06→15:12 + supplement)

| metric | t0 | t300/final | verdict |
|---|---|---|---|
| bot pid / etime | 24216 / 15:32 | 24216 / 24:34 | single pid, monotonic ✓ |
| game pids / etime | 5320 / 09:08, 5595 / 08:57 | 5320 / 15:03, 5595 / 14:45 | stable, no churn ✓ |
| exit-173 (logcat) | 0 | 0 | ✓ |
| star (clean checks) | 56 px (P1) | 56 px (S1, S5) | running throughout ✓ |
| tree COUNT / HEAD / SCNROOT | 1 / 0x76385ce3af80 / 0x76386f374d00 | identical at hsf_final + hsf_sup | stable ✓ |

## §5 — Wire census (own 60 s window @15:13, dbg_hsf3 S2)

- strace (su, all bot tids, sendto/recvfrom/connect/read/write): 62849 lines.
  **@lmv3eng pump (256B-buffer) recvfrom**: `{256: 24531, 71:132, 115:78, 159:41, 199:49,
  51:211, 31:67, 7:51, 135:55, 179:35, 192:24, 243:2}`; sendto `{115:623, 199:49, 135:94}`.
  The 256B class = the populated responses arriving as base64 chunks (14621B ≈ 58 chunks) —
  the same signature as serializer-drop's soak_end `{256:30270, …}`; **95B is absent** from the
  pump histogram (the constant fail wire is gone).
- **probe slots (sent-string tag/len/prefix, envelope+0x48/50/58)**, 32 samples: prefixes
  `'[],"stat'`×2 (drained-empty), `'ted":tru'`×5, `'":"succe'`×17, `'[{"quest'`, `'[{"child'`×2,
  `'[{"categ'`, `'y":true,'`×2, `'[{"buffI'`, `'[{"isEqu'`; lens `{3850, 10260, 30562, 215, 37,
  0×18, inline-garbage×6}` → **multiple populated sizes in/above the 14621 class** (quest /
  category / buff / isEquipment record shapes), i.e. the walk form flows, not the fail form.

## §6 — Movement evidence

- hsf_w_t0 (15:06, clean) vs hsf_w_supA/supB (15:13/15:14, 45 s apart, modal closed):
  336851/921600 changed px (>24) = walk/attack-animation churn; both world=True.
- HUD drift across the session (screenshots): 掛機時長 00:08:42 (15:04) → 00:16:42 (15:11:56);
  minimap coords 32362,33164 → 32546,33240; zone label 風木之城地區/安全區域 → 風木村莊/一般區域;
  金幣 rate 974765952/hr → 508190496/hr (combat loot); AUTO lit + 自動戰鬥中 throughout.
  → the character moves and fights; the silent modal log is NOT a dead bot.

## §7 — Fold-in: serializer-drop's pending t0..t300

- **No claim note**: tmp/ holds sm/br/hw/df/cc/hi claims but no sd_claim.md → folded from
  artifacts on disk + their 15:12 reply:
  - sd_modal_t0.png vs sd_modal_t300.png pixel-identical in the log region = 34 lines frozen
    @ [14:55:27] (top: 選中角色進入遊戲; HUNT line 切換掛機點 乾枯的不毛之地; rest 14:54:xx SYS)
    — same frozen canvas semi-default's se_pay_t{0,60,120}.xml census (34 lines, HUNT=1, 卡死=0).
  - their soak_end strace: U2rf95=0, hist `{256:30270, 51:293, 71:125, 95:81, 159:81, 31:80,
    7:72, 135:68}`, lmv_connects=938 → populated 256B-chunk signature, matches my §5 window.
  - their soak: COUNT=1 ×10 (t0..t270), HEAD/SCNROOT stable on game 5320; runtime footer
    00:07:04→00:08:07 across their window (loop alive); sd_final.png pulled to tmp/.
  - their logcat grep = hunt 0 / 卡死 0 → wrong-source confirmation (modal lines never reach
    logcat), same as my §2.
- Their split "canvas frozen OR writer stalled" is now decided: **both, in sequence** — frozen
  canvas hid the +21-line growth burst (14:55:27→14:57:24); the writer then stalled at
  [14:57:24] (real in canvas AND in fresh dumps t0..t420).
- **Fold confirmed (their 15:1x reply)**: serializer_drop.md §6.2 + §7 record the verdict
  verbatim (stale render: fresh open = 55 lines / +21 hidden burst; writer stall: 55@[14:57:24]
  ×4 + 5th point ~17-min silence), cite my 60 s populated-signature reproduction
  (lens 3850/10260/30562), acknowledge the olive-star (r≈138) false-negative source, and close
  their work with the **log-writer-stall residual assigned to this report's follow-up**
  (force a transition event to split writer-stall vs event-quiet; SIGQUIT the bot for the
  log-writer thread).

## §8 — Verdict table

| # | metric | expectation | observed | verdict |
|---|---|---|---|---|
| 1 | hunt lines accumulating | fresh-open census grows t0→t300 | 55@[14:57:24] ×5 points (15:06→15:14) | **NO** |
| 2 | 卡死 frequency | 0 / sparse | 0 in 5 modal censuses + 0 in 8 logcat samples | **YES (gone)** |
| 3 | populated wire | multiple lens incl. 14621-class; 95B gone | 256B chunks 24531/60s; lens 3850/10260/30562; prefixes child/quest/categ/buff/isEqu; 95 absent | **YES** |
| 4 | bot pid stability | single pid, etime monotonic, star on | 24216 15:32→24:34; star 56 px ×3 | **YES** |
| 5 | game pid stability | loaded gen stable | 5320/5595 monotonic; BASE/COUNT/HEAD/SCNROOT stable | **YES** |
| 6 | exit-173 | 0 | 0 | **YES** |
| 7 | log growth post-population | lines after 14:54 | 34→55 (+21 SYS burst) then stall | **PARTIAL** |
| 8 | movement | HUD/coord drift or animation | coords+zone+掛機時長 drift; 37-77% px diffs | **YES** |
| 9 | frozen canvas | fresh open reveals hidden lines | 34→55 on fresh open | **EXPLAINED** |
| 10 | logcat carries modal lines | yes? | 0 HUNT/0 卡死 ×8; strTip only | **NO (structural)** |

**Headline**: FULL unfreeze **not** confirmed — the FEED is unfrozen (populated wire + 卡死 gone
+ stable pids + one post-population HUNT line + one growth burst) but hunt-line ACCUMULATION is
residual: the run-log writer went silent at [14:57:24] while the bot kept hunting.

**Residual list** (next-session targets):
- R1 writer/event silence post [14:57:24] (≥17 min): readings (a) writer/thread stall after the
  14:57 update-check burst vs (b) event-quiet steady state (single fixed point, no transitions).
  canvas-probe's static model weakens (a) — there is NO writer thread (mo4204 appends are
  synchronous from the bot loop; the modal is snapshot-by-design) → **(b) leading**: the bot loop
  simply made no mo4204 calls in the window. Discriminators: force a transition (掛機排程 toggle /
  map move / supply trigger) → does a fresh line land? Plus SIGQUIT the bot for the loop stack.
- R2 HUNT accumulation = 1 line → H3(primary)+H4 compose at line level; accumulation unproven.
- R3 frozen canvas = rendering artifact (fresh-open rule now in the kit); silence is real.
- R4 logcat silent for modal lines → canvas-free census = strTip + fresh-open dumps.

## §9 — Artifacts

| file | role |
|---|---|
| `hunt_soak_final.md` | this report |
| `dbg_hsf1.py` / `tmp/hsf1_out.txt` | pre-flight P0 + channel probes |
| `dbg_hsf2.py` / `tmp/hsf2_out.txt` / `tmp/hsf2_run.txt` | P1 + 10-min soak + census loop |
| `dbg_hsf3.py` / `tmp/hsf3_out.txt` / `tmp/hsf3_run.txt` | supplement: star fix + strace/probe census + movement pair + 5th point |
| `tmp/hsf_m_t0/t120/t240/t300/t420.png` + `.xml` | fresh-open modal shots + edt_log_history dumps |
| `tmp/hsf_w_t0.png` / `hsf_w_supA.png` / `hsf_w_supB.png` / `hsf_final.png` / `hsf_s_star.png` / `hsf_s_final.png` | world/movement + star-state shots |
| `tmp/hsf_st.txt` | own 60 s bot strace (§5) |
| `tmp/hsf_fold.py` / `tmp/hsf_dump55.py` / `tmp/hsf_px.py` / `tmp/hsf_px2.py` | fold-in parse, 55-line dump, star pixel probes |
| `tmp/hsf_claim.md` | device claim (released clean) |
| serializer-drop: `tmp/sd_modal_t0..t300.png`, `tmp/sd_st3.txt`, `tmp/sd_final.png`, `tmp/se_pay_t*.png/xml` | folded in §7 |

## §10 — Repro

```
python dbg_hsf1.py          # pre-flight P0            -> tmp/hsf1_out.txt
python dbg_hsf2.py          # P1 + 10-min soak         -> tmp/hsf2_out.txt  (~6.5 min)
python dbg_hsf3.py          # supplement census pair   -> tmp/hsf3_out.txt  (~4 min)
python tmp/hsf_fold.py      # se_pay XML fold-in census
python tmp/hsf_dump55.py    # the 55-line modal text
```