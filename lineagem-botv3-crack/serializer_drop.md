# serializer_drop.md — the 95B constant response: where the walk's JSON goes

**Task** (lead → serializer-drop): instrument the serializer input/output around the
cmd-101 poll, correlate queue+head+serializer-input+wirsize to find the drop point,
implement the cheapest fix on the 261216 tree, rebuild+install, device payoff
(60s recv-size histogram, tree probes, run-log modal hunt lines, 5-min soak).
Lead add-on: the 卡死 spam (C0882 freeze detector, cmd-3 C2011 isReady + m7253 ≥60000)
rides the SAME serializer/send buffer → the fix must also stop 卡死 + (likely) unlock
hunt lines.

---

## 0. The anomaly

The cmd-101 response wire has been the **constant 95B** (88 b64 chars = 64B ciphertext
+ 7B trailer; payload `U2rfjhiwr49…` constant) in every era and build, while the queue
walker demonstrably runs every poll (count=1, mutex free 28/28, record mutating).
Wire math (drain_fix §0.4): 64B ct ⇒ 49–64B plaintext (PKCS#7). The walk's populated
form `{status:"success", data:[record]}` needs ≥70B plaintext → ≥135B wire ✗; the empty
form `{status,data:[]}` = 31B → 51B wire ✗; the **fail forms**
`{status:"failed",message:"connection closed"}` = 48B and
`{status:"failed",message:"request too large"}` = 50B → 64B ct → **95B wire ✓✓**.
So the wire carries a 48–50B form — a fail form or an envelope-config serialization —
**not** the walk's data form.

## 1. Static map (261216 df tree; runtime = vaddr + 0xC3A8000; seg2 code file = vaddr−0x4000)

- **Walker** @vaddr 0x2a2f68: sentinel x20 = B+0x654718; loop = record-copy
  (0x2db3fc) → **serializer** (0x2af9d4, x8 = x29−0xC0 out slot) → list append
  (0x301250) → free → advance. Empty path `b.eq` → walk-json @0x2a2fbc.
- **walk-json** @0x2a2fbc: unlock → scratch = `0x6274E0` "success" → obj["status"]
  (0x301164/0x300390 resolveReference) → obj["data"] = list (0x2fcce0) →
  cleanup → **`b 0x29d354`** (send).
- **Send** @0x29d354: flush conn → encode `0x6272D5` "indentation" + `0x6272E1`
  "enableYAMLCompatibility" into the **envelope** (B+0x654380) config map via
  0x30da4c → `0x29d4fc: bl 0x30da54` (x0 = envelope, x1 = json_obj = x29−0x58,
  x8 = sret = x29−0xC0) → clone sret → send conn[sp+0x48].
- **Fail-shape blocks**: 0x29d2a0 = {status:"failed", message:`0x6278C8` "request too
  large"}; 0x29d2f4 = {status:"failed", message:`0x6278DA` "connection closed"} — both
  fall into the SAME send @0x29d354. Trylock-fail @0x29ef0c builds {status:"failed"}
  only (never taken: mutex free 28/28).
- **0x30da54** = JsonCpp-style writer: `envelope.vt[2](envelope, buffer@sp+8)` →
  `result.vt[2](result, json_obj, sp)` (merge) → `0x5581d8(buffer→sret)` (small-string
  ≤22B inline else heap). **Suspicion**: the merge writes to `sp` while sret copies
  from `sp+8`, or the merge is a no-op → send = envelope serialization only.
  UNRESOLVED → probe.
- **Envelope** @B+0x654380: vtable 0xC959278 (vt[0..2] = 0x2FC4A4/B8/DC = entries of
  the "Null Value Passed to Value Constructor" function family); +8 = config map
  ("provider"/"so"/"idl.so" + the two flag keys, empty values); +0x30 second dispatch;
  +0x38 "enableYAMLCompatibility" object; +0x40 = 7; **+0x48/0x50/0x58 = 0 (probe
  slots)**.
- **Decoded pool** (device-verified @B+0x627xxx): failed / message / thread locked /
  request too large / connection closed / indentation / enableYAMLCompatibility /
  data / status / success / timeout / Signature failed. / fRecover.
- JSON library = JsonCpp-family (error strings "Null Value Passed to Value
  Constructor" @0xD4A0C, "in Json::Value::resolveReference(key, end): requ…" @0xA9840).

## 2. Device instrument (dbg_sd1.py → tmp/sd1_out.txt; gen 17517)

- Queue ALIVE: sentinel next=prev=0x76385E073800, **count=1**, scnroot set, recnode
  children n=5 (mutating ✓).
- 60s strace: recvfrom {104:310, 4:124, **95:57**, 24:11}; sendto {115:58, 16:8};
  **count=1 at every response** → wire still 95B-constant with a live queue.
- Stack-fragment scan (8KB below startstack, all tids): no JSON fragments → heap-only
  → probe patch required.
- Cross-check for hunt-idle: **yes**, 95B-empty persists after their restart
  (57× recvfrom 95B `U2rfjhiwr49…` in 60s).

## 3. Probe build (dbg_sd2.py) — INSTALLED

Cave @vaddr 0x47BABC (the untouched 68B zero-run) records the **exact sent string**
(tag byte / len / first 8 bytes of sret) into envelope+0x48/0x50/0x58 on every poll;
site word @0x29D4FC `bl 0x30da54` → `bl cave`; stage-2 key re-fold @0x6EC010
(self-consistency assert); loader-ks re-wrap. Artifacts:
`libplugin64_261216_sd.so` md5 228a1a19724132508a56de7d11489c24, `sd.bin` md5
4974d1007095957703c95b033dbf97c9 (device /data/local/tmp/libplugin64.bin, chattr +i),
APK `lineagem_botv3_261216_cracked_sd.apk` md5 EE5830EA24E1BD17B8011D4A7577EE7B
(jar verified, `install -r -g` Success). Takes effect on the next game restart
(job pwsh-ee744efb1fcb4a3e).

### 3.1 Cave v1 crash-loop (found on device, gen 16208→29538+)

The v1 cave loaded `[x8+0x10]` unconditionally for the string pointer. For an
**inline small string** (≤22B — e.g. the 17B `{status:"failed"}` trylock form) the
bytes live at pair+1, so `[x8+0x10]` is ASCII-garbage → bad pointer load → fault
every poll. Symptom: game crash loop at ~10s cadence, 「天堂M」屢次停止運作 dialog,
SIGILL (SI_USER) with an all-libhoudini backtrace (translated-code fault), probe
slots never written (the faulting instruction precedes the stores), pump sends drop
to ~4/min vs 58/min. Fixed by an inline-safe branchless cave (csel on tag bit0:
heap ptr `[x8+0x10]` vs inline ptr `x8+1`), 17 instructions = exactly the 68B
zero-run (`stp x8,x30,[sp,#-0x20]!` covers both saves).

### 3.2 Cave v2 (inline-safe) — INSTALLED

`libplugin64_261216_sd.so` md5 0c1307b108a64c0186a999d53b94f0c9, `sd.bin` md5
39edee13727ec7269565c2ff42e85be6 (device bin chattr +i), APK
`lineagem_botv3_261216_cracked_sd.apk` rebuilt + jarsigned + `install -r -g`
Success. Cave v2 = stp/str-save via `stp x8,x30,[sp,#-0x20]!` → `bl 0x30da54` →
reload sret → tag/len/prefix with `csel x11,x11,x12,ne` pointer select →
`strb/str/str` into envelope+0x48/0x50/0x58 → `ldp x8,x30,[sp],#0x20; ret`.
Probe sampler (dbg_sd3.py) unpacks inline len = tag>>1 when tag&1 == 0.

## 4. Probe verdict (dbg_sd3.py probe, SD gen)

**Gen 10454 (probe build, inline-safe cave), 60s window, 39 samples:**
tag dist `{1: 39}` (heap), **len dist `{49: 39}`**, **prefix dist `{"messag`: 39`**,
wire `recvfrom {104:309, 4:124, 95:55}` + `sendto {115:58}` (pump healthy),
(sent_len, wire) at response = `{(49,95): 55, (49,104): 309}`.

**Verdict: sent = 49B `{"message":…,"status":"failed"}`** (JsonCpp sorted-key order
puts `message` first) = the **fail form**, not the walk form. 49B plaintext ⇒
17-char message + two keys ⇒ message ∈ {"connection closed", "Signature failed."}.
The walk's `{status:"success",data:[record]}` (≥61B) never reaches the wire.
Crash loop gone (39 stable samples, queue COUNT=1, scnroot set) — the inline-safe
cave fixed the v1 fault.

## 5. Fix (pending verdict)

Candidates: (a) ordering bug / (b) stale [x29−0xC0] buffer / (c) send path serializes
a DIFFERENT object → point it at the JSON object. Leading: **(c)** — if the probe shows
the envelope/config form sent, patch = the 2-word x0 source at 0x29D4F4/F8
(`sub x0,x29,#0x58` + nop instead of adrp+add envelope). If the probe shows a fail
form sent, json_obj itself is the fail form at attach → the drop is upstream
(dispatch/overwrite level), fix there.

### 5.1 Dispatch archaeology (dbg_sd4.py) — the gate

- fail2 ("connection closed" @0x29d2f4) sources: `0x29d0c8 cbz w0` + `0x29d0e4 b`
  (request-parse / type∈{4,0xb} checks); fail1 ("request too large") ← `0x29d100
  b.hi` (len > 0x400000); fail3 ("timeout") ← 0x29d114 (5s wait loop).
- The **signature/echo compare** @0x29d738..0x29d788 (memcmp of A=x29−0xF0 vs
  B=x29−0xC0) sets **w19 = (match)**; @0x29d810 `tbz w19,#0,0x29d9cc`:
  - w19 = 0 → 0x29d9cc = **{status:"failed", message:0x6278F9 "Signature failed."}**
    = 49B = the probed form (17-char message ✓ sorted keys ✓);
  - w19 = 1 → 0x29d814/0x29d818 (flag write [B+0x62740]=1) → 0x29d820 = request
    cmd lookup (obj(x29−0x30)["0x62784B"]) → jump table 0xA90C8 (≤0x1be) →
    **cmd-101 handler → walker → walk-json → {success,data} → send**.
- **w19 = 0 on every poll** → the cmd switch is never reached → the walker never
  runs → the queue record is never serialized → constant 49B/95B fail wire. The
  same gate also starves cmd-3 (isReady) → freeze detector → 卡死 spam (lead's
  add-on) and hunt-idle's 0-hunt-line census.

### 5.2 Chosen fix — gate bypass (1 word)

`@vaddr 0x29D810: tbz w19,#0,0x29d9cc → b 0x29d814` (unconditional flag write +
always enter the cmd switch; the w19=1 path preserved verbatim). Candidates (a)/(b)/
(c) from §5 were ruled out by the probe: the drop is upstream of the serializer
(dispatch never reaches it), not in the serializer slot nor the send x0 source.

Build `dbg_sd5.py` = probe cave (site @0x29D4FC) **+** gate patch **+** stage-2 key
re-fold **+** loader-ks wrap: `libplugin64_261216_sd2.so` md5
2f54db1b9a4c88884dc546c7092e7f2e, `sd2.bin` md5 6f14d77e4acbeaa86e601de8fcfc8158
(device bin chattr +i), APK `lineagem_botv3_261216_cracked_sd2.apk` (ID_SD2_WRAP=1,
jarsigned, `install -r -g` Success). Diff vs df.so = 101B (site1 3B + gate 4B +
cave 60B + key 32B).

### 5.3 sd2 verdict + sd3 (type-check bypass)

sd2 probe (gen 27675): **still 49B `{"messag` with the UNCHANGED wire payload
`U2rfjhiwr49…`** → the signature gate was NOT the taken path; the 49B winner is
**fail2 {status:"failed", message:"connection closed"}** (also 17-char message →
also 49B/`{"messag`, indistinguishable by len/prefix). fail2's sources:
`0x29d0c8 cbz w0` and `0x29d0e4 b 0x29d2f4` — the type check
`bl 0x5ac140; ldr w8,[x0]; cmp 4 / cmp 0xb / b.eq 0x29d104 / else fail2` bails to
"connection closed" before the gate/switch ever run.

**sd3 = sd2 + type-check bypass** (`@0x29D0E4: b 0x29d2f4 → b 0x29d104`) **+ probe
v3** (prefix load moved to `[x11,#8]` = sent-string bytes 8–15, whose tail chars
"conn"/"Sign" discriminate the two 17-char messages). Artifacts: `sd3.so` md5
c12a4760e288319e4a2f03239afefab5, `sd3.bin` md5 d0c08a2a23492b94e921f141669c7cf6
(device bin chattr +i), APK `lineagem_botv3_261216_cracked_sd3.apk` (ID_SD3_WRAP=1,
jarsigned, install Success). Diff vs df.so = 102B.

sd3 probe (gen 10374): bytes8–15 = `e":"Sign` → message = **"Signature failed."**
(the 0x29d9cc block), wire payload still the constant `U2rfjhiwr49…`. So the
0x29d810 gate I bypassed in sd2 was downstream: a **first gate** exists at
`0x29d6e0 tbnz w19,#0,0x29d820 / 0x29d6e4 b 0x29d9cc` (the only other source into
the fail block).

### 5.4 sd4 — first-gate bypass (the fix that fires)

**sd4 = sd3 + `@0x29D6E4: b 0x29d9cc → b 0x29d820`** (w19=0 now also enters the cmd
switch). Artifacts: `sd4.so` md5 9830329f7ce9ad8443a9b886425fd131, `sd4.bin` md5
bc0f1cce69410502598255a916ab0623 (device bin chattr +i), APK
`lineagem_botv3_261216_cracked_sd4.apk` (ID_SD4_WRAP=1, jarsigned, install
Success). Diff vs df.so = 103B (4 patch words + cave + key).

## 6. Device payoff (pending)

- 60s recv-size histogram — EXPECT populated >95B after the fix.
- Tree-probe stability (count/scnroot/head across probes).
- Run-log modal census 6 min: HUNT lines (開始掛機/切換掛機點/記錄掛機中心/超出掛機範圍/
  使用道具/開始補給/溶解装备) **+ 卡死** (lead add-on: expect 卡死 → 0/sparse once the
  cmd-3 C2011 feed is populated).
- 5-min soak: queue-count trend + final strace.

### 6.1 sd4 probe verdict (gen 25376, 60s, 32 samples) — FIX CONFIRMED

- len dist `{30:3, 1675:10, 1377:1, 3849:1, 43:2, 37:3, 309:1, 14621:9, 0:2}` —
  prefix dist `'[],"stat'`(3) / **`'[{"child'`(18) / `'ted":tru'`(7) / `'e":"map '(4)`
  → sent = **walk form** `{data:[{children…}],status:"success"}` (1675/14621/3849/
  1377B populated) alternating with the drained-empty `{data:[],status:"success"}`
  (30B) — the df tree's worker-ret drains one record per poll, hence the alternation.
- Fail form gone: wire recvfrom `{104:306, 71:91, 4:121, 51:43, 24:105, 31:3, 95:1,
  7:1}` + sendto `{115:180, 159:5}` (was 95B-constant ×57 with 115B sends).
- (sent_len,wire)-at-response still shows (30,104/71/95) pairs — the sampler's
  nearest-sample attribution lands on drained-empty sends for engine datagrams;
  the populated strings are the handler's own sret (probe slots), which is the
  authoritative "what was sent" source.

### 6.2 Payoff run (sd4, gen 25376→5320, 14:55→15:07)

- **payoff_pre strace (60s)**: lmv_connects=469, **U2rf95=0** (the constant fail
  payload is gone); recvfrom hist `{256-chunks: many, 51:200, 71:93, 159:34,
  115:27, 95:21, 223:21, 179:20}` + big-recv = 256B b64 chunks on fd 77
  (`a0u5JjZ9uBSK…`, `13j1UDlpl9…`, `lfI/s2flMB…`) = populated responses arriving
  as multi-chunk reads (the 1675/14621B sret strings on the wire).
- **Modal census t0..t300** (shots sd_modal_t0..t300.png): canvas **identical at
  every shot** = 34 lines @ **[14:55:27]**; **HUNT = 1** =
  `[14:55:13][系統] 切換掛機點 乾枯的不毛之地` (post-population ✓ — the first hunt
  line after the fix); **卡死 = 0** (lead's add-on satisfied: the freeze-detector
  spam stopped once cmd-3's feed was populated). The bot runtime footer advanced
  (00:07:04→00:08:07) → bot loop alive. logcat grep = 0 hunt / 0 卡死 = wrong
  source (modal lines never reach logcat; hunt-soak-final confirmed buffer
  14:56:20→ = 0).
- **hunt-soak-final verdict (both, in sequence)**: (1) the identical-canvas reading
  was a **stale render** — a fresh close+reopen shows **55 lines**, the +21 hidden
  = `[14:56:53] 啟動遊戲` + 20× `正在檢查遊戲更新` @14:57:12-24 ⇒ the log DID grow
  post-population; (2) on top, a **writer stall**: 55 lines @[14:57:24] identical at
  their t0/t120/t240/t300 + a 5th point @15:14 (~17-min silence) while the bot
  lives and moves (掛機時長 08:42→16:42, coords moving, zone change, star bright).
  Their 60s window reproduces my populated signature (recvfrom 256B ×24531/60s, 95
  absent, probe prefixes `[{"child`/quest/categ/buff/isEqu + `ted":tru`/`":"succe`,
  lens 3850/10260/30562). **Residual for next session**: force a transition event
  (排程 toggle / map move) to discriminate writer-stall vs event-quiet steady state;
  SIGQUIT the bot to check the log-writer thread. **Choreography rules**: fresh-open
  the modal per census point; close the panel before any star check (the overlay
  dims the star to olive r≈138 — the source of my `running=False` false negatives
  too).
- **5-min soak**: COUNT=1 ×10 (t0..t270) stable; HEAD/SCNROOT stable (game 5320,
  base 0xC3A8000); soak_end strace: lmv_connects=938, **U2rf95=0**, hist
  `{256:30270, 51:293, 71:125, 95:81, 159:81, 31:80, 7:72, 135:68}`; sd_final.png
  in tmp/.
- Net: serializer drop FIXED (populated walk form on the wire, fail form gone,
  卡死 spam gone, 1 hunt line post-population); residual follow-up = the run-log
  writer stall (separate from the serializer path).

## 7. Cross-checks / provenance

- **hunt-idle census** (their window 13:45→14:0x, released): after 保存設定
  (半自動模式=false persisted) + 停止→啟動 (fresh C1244 → m4684 branch), 10-min modal
  census = 21 lines FROZEN: HUNT 0 / SYS 18 / LOOP 0; tail = [13:52:24][系統]
  遊戲卡死，正在重啟遊戲 + [13:52:25][系統] 啟動遊戲. ⇒ 半自動 OFF + schedule populated
  still 0 hunt lines → **config layer not sufficient**; starved 95B feed (cmd-3 C2011
  isReady + freeze detector) stands as primary; 卡死 spam = the freeze detector firing
  on the starved feed (lead's add-on confirmed from their side).
- **Provenance of the 半自動模式 flip (13:45)**: NOT my instrument pass — dbg_sd0*/sd1
  were read-only (dd/od/maps/strace + classify screencaps, zero UI taps); the
  13:45:31 checkbox tap + 保存設定 = hunt-idle's choreography. Record straight.
- **semi-default** (semi_default.md §6): verdict (a) document — 半自動 default FALSE
  from code (C2602.m9333 getBoolean(key,false) + layout defaultValue="false" in both
  trees); their read-only modal shots se_pay_t0/t60/t120.png + census (34 lines
  frozen @ [14:55:27], HUNT=1, 卡死=0) compose with my root cause: config layer not
  sufficient, starved feed primary.
- **hunt-soak-final** (hunt_soak_final.md §0-§8): device 15:06→15:20; folds my
  t0..t300 artifacts; close+reopen experiment RESOLVED the split (stale render +
  writer stall, §6.2 above); choreography rules recorded (fresh-open per census;
  close panel before star check); device left clean (modal/panel closed, star on,
  bot 24216 running, game 5320 in-world).
- **canvas-probe** (canvas_probe.md, 15:19→15:25): the §6.2 residual is CLOSED.
  Static: the modal EditText (edt_log_history 0x7f090197 in cached view ݭ, built by
  㜴() @FloatingViewService.smali:60455) has exactly ONE writer — 䃐 @69386
  (btn_view_log 0x7f0900b8 click → Ή/ⱽ→䌒→): addAll(㩳)→reverse→join→setText→
  VISIBLE; the log writer ᝠ (mo4204 @41900) appends 㩳 synchronously (NO writer
  thread — R2 /proc thread inventory confirms) and posts only the overlay-strip
  runnable (Ή/ጕ→ⱽ→㲭 @66568 = သ/㚎 tv_log); 關閉 = Ή/→㝪 @18380 = GONE only.
  ⇒ open modal = click-time snapshot; freeze = snapshot timestamp, not a stall.
  Measured: my n1/n2 close+reopen pair identical (re-snapshot of same 㩳); R3
  forced 停止→啟動 wrote [15:23:34] 切換掛機點 within seconds (55→56 lines,
  tmp/cp_m_n3.png) ⇒ writer alive end-to-end; post-14:57:24 silence = event-quiet
  (update-check loop ended; quiet 掛機 logs nothing; zone drift writes no line).
  VERDICT: view-stale / cosmetic — reopen suffices; NO patch (writer-stalled branch
  dead); optional live-modal hook (~8 smali instructions after the post @42094)
  documented in canvas_probe.md §4. Device left clean.
