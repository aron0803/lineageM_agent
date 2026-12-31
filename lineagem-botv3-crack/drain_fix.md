# drain_fix.md — cmd-101 empty-response mystery (`decrypted/libplugin64_tp2.so`)

## §0 — summary

1. **The cmd-101 response path is a PEEK walker, not a drainer**: trampoline @0x29eedc → cave @0x47babc (re-seed when count≤1 && scnroot≠0) → mutex [B+0x654148] → trylock @0x29eee4 → walker @0x2a2f48 walks `sentinel.prev` backwards (record-copy @0x2db3ec + serializer @0x2af9b0 + list-append @0x30124c) → JSON `{status, data}` → epilogue @0x29d9c0. No drain inside the walk loop.
2. **Two producers feed the tree queue** (sentinel B+0x654718): (A) `seedNode` @0x2c77b8 — drain-all + prepend one record built from `[B+0x654aa0]` (scnroot), **no condvar signal**; (B) push-fn @0x2db660 (single caller = VM frame @0x236960) — append + **inline worker drain** `bl 0x2d86e8` @0x2db724/0x2db72c.
3. **The pool worker** @0x2d86e8 (registered via GOT stub 0x5abfc0 at pool-init 0x2d6440+, ~15 sentinels 0x6545c8..0x6547c0) pops+`record-free`+`free0x80`+count--; its only static callers are push-fn's inline calls; the pool invokes it indirectly.
4. **Wire math**: request 115B = 108 b64 (80B) + 7B trailer; response 95B = 88 b64 (**64B** ciphertext/envelope) + 7B trailer. 64B ⇒ plaintext ∈ (48,64] with PKCS#7 ⇒ 49–64B JSON — too small for a populated tree record (`{name:"RootNode",…}` alone ≈ 70–90B), consistent with `{"message":"connection closed","status":"failed"}` (49B) / `{status, data:[]}`-class empties, NOT with a serialized record.
5. **Record layout** (runtime-verified): rec = {next@0, prev@8, node@0x10 (=scnroot), name@0x18 inline "\x10RootNode", nested-list@+0x60, bools@+0x78/79}; node children vec @node+0x160/+0x168. record-copy @0x2db3ec is a **tagged deep-copy** (per-field tag bit at src[8]/src[0x20]; raw 16B copy or object deep-copy via 0x2df0b4) — walker and seedNode share it, so copies are consistent.
6. **Post-reboot device measurement (the breakthrough)**: `[B+0x654aa0]` (scnroot) = **0** and queue count = **0** across 154+12 samples (two gens, 45s+30s windows) with head == sentinel the whole time — the cave's gate `cbz x0 (scnroot)` fails ⇒ **producer A never seeds** ⇒ empty response every poll. scnroot is written by the UI-widget hook fn @0x296094 **only** when its key string == "rootUpdateScene" (0x62821e; write-once @0x2970d8), gated by flag byte [B+0x6545f4].
7. **Pre-reboot paradox kept**: with scnroot≠0 and count=1 (tree_pop/bin_race probes) the response was STILL 95B ⇒ even a populated queue did not reach the wire ⇒ the responder/serializer drops the record (or the worker drains it in the seed→walk window). Two distinct failures, both feeding the same 95B.
8. **Fix menu** (cheapest first): (b′) worker-entry byte patch — replace first word of 0x2d86e8 (`sub sp,sp,#0x90`) with `ret` (0xD65F03C0): kills all consumption; seedNode's drain-all prevents growth; walk then always sees ≥1 record. (c) re-seed synchronously inside the handler after trylock (cave recipe moved into the lock). (a) peek-not-drain serializer patch — rejected: the walker already peeks.
9. **Patch machinery ready**: word patch in L1 (vaddr−0x4000) → stage-2 key recompute (SHA-256 fold, file 0x6EBE50) → RC4-K2 wrap → `decrypted/libplugin64_patched.bin` → `rebuild_apk.py` → jarsigner → `install -r -g`; push `.bin` to /data/local/tmp (chattr -i first) + relaunch game.
10. **Fix chosen = (b′) worker-entry→ret on BOTH trees** (worker proven a PURE drainer: bl record-free + ldur + mov w1,#0x80 + bl release, no transform): 1209 worker @vaddr 0x2d86e8, 261216 @0x2d86f8; 36-byte diffs (4B word + 32B key), keys self-consistent per tree; built `libplugin64_df.so/.bin` + `libplugin64_261216_df.so/.bin`; 1209 variant installed (jar verified, `install -r -g` Success) + pushed as /data/local/tmp/libplugin64.bin. 261216 has **no lazy-seed cave at all** (its mutex block is entered directly) — (b′) is the only minimal fix there; caveat: without seedNode's drain its push-fn records accumulate between polls (follow-up candidate: walker drain-on-read).
11. **Device saga**: post-shutdown relaunch lost /data/local/tmp libload/libAK (re-pushed); game gens churn; load chain gated on the game's native-bridge `loadLibrary(liblineage_sharedcpp.so)` trigger (libload_analysis §1c) which pre-world gens never reach; login choreography monkey→尋找我的角色→進入→loading→world added to the harness; df29 = stable-window catcher polling (segs, sharedcpp, lmv3eng) every 4 s and firing the 60 s correlation measurement the moment segs≥5.

## 1. Static trace — the cmd-101 server-side response path

All addresses are vaddrs in `decrypted/libplugin64_tp2.so` (file = vaddr−0x4000 in L1, −0x10000 in L9). The handler region is one CFA-flattened block cluster (0x29d7xx–0x2a6xxx) dispatched from VM blocks 0x1f8xxx–0x201xxx via `bl`; some entries are computed branches, so immediate-branch xref scans under-report.

### 1.1 The path (blocks in order)

| block | vaddr | role |
|---|---|---|
| trampoline | 0x29eedc | `b 0x47babc` (cave) — tp2-patched entry |
| cave | 0x47babc | if count≤1 && `[x8,#0xaa0]`≠0 → `bl seedNode(0x2c77b8)` → fallthrough; else restore + `b 0x29eee0` |
| mutex | 0x29eee0 | `add x0,x0,#0x148` (mutex [B+0x654148]) → `bl 0x5ac160` (trylock) |
| fail path | 0x29eeec | trylock≠0 → `{status:"failed", message:"thread locked"}`-class JSON (keys 0x6276a8/0x627324/0x62774e) → epilogue |
| walker | 0x2a2f48 | x20=B+0x654718 sentinel; x19=[x20+8]=sentinel.prev; loop: record-copy(sp+0xe0, rec+0x10) @0x2db3ec → serializer @0x2af9b0 → append @0x30124c → record-free; `x19=[x19+8]` until sentinel |
| walk-json | 0x2a2fb8 | unlock @0x5ac0d0 → `{status:"success"(0x6274e0 via 0x2fc40c), "status"(0x627324 via 0x301160), "data"(0x627727) = x29−0x80 list}` via 0x2fccdc → `b 0x29da0c` |
| epilogue | 0x29d9c0–0x29da48 | AES/encode ops on [B+0x654380] (0x30da48), string ops 0x5abfd0/0x5ac000, send |

The walker **peeks**: the loop body copies + serializes but never unlinks the record. The only drainer of the tree queue is the worker @0x2d86e8.

### 1.2 The serializer @0x2af9b0

Recursive: walks the record's NESTED list backwards via `copy[0x58]`(=rec[0x68]=nested.prev) vs `copy+0x50`(=rec[0x60]=nested head); per child: record-copy(child+0x10) → recurse → append children list. Writes fields: `"name"`(0x627306 ← copy+8 = rec[0x18]), `"pointer"`(0x62793d ← copy[0] = rec[0x10] via 0x2fc3ac), `"type"`(0x627301, tagged-value decode), `"enabled"`(0x627cf1 ← copy[0x68]=rec[0x78], gated by `"Button"`(0x627cea) class compare via 0x5450a4), `"selected"`(0x627d02 ← copy[0x69]=rec[0x79]). Matches C0729 {pointer,enabled,textColor,name,children,selected,text} (+type).

### 1.3 record-copy @0x2db3ec (tagged deep-copy)

```
dst[0]   = src[0]                       ; raw qword
tag = src[8]&1:  1 → deep-copy object at src[0x10] via 0x2df0b4 into dst[8..]
                 0 → raw 24B copy src[8..0x20) → dst[8..0x20)
tag2 = src[0x20]&1: same shape for dst[0x20..0x38) from src[0x20..]
```
Walker src = rec+0x10 ⇒ dst[0]=rec[0x10]=node, dst[8..]=rec[0x18..]=name bytes — consistent with the serializer's indexing. seedNode uses the same fn on its stack record. **Copies are structurally sound**; a populated record serializes to non-empty JSON.

### 1.4 Producers and consumer of the tree queue

- `seedNode` @0x2c77b8: lock [0x654148] → **drain all** (unlink + record-free + free0x80) → malloc(0x80) + record-copy(stack rec) → prepend (rec.next=head, rec.prev=sentinel, sentinel.next=rec, count++) → unlock. **No condvar signal** — a waiting worker is not woken by seed.
- push-fn @0x2db660 (entry; single caller = VM frame @0x236960): appends a record to the queue ctx ([x21+0x50]=tail slot, [x21+0x60]=count; x21+0x50 == B+0x654718 when x21=B+0x6546c8), then runs the worker inline (`add x0,x21,#0x50; bl 0x2d86e8` @0x2db724, plus 0x2db72c).
- worker @0x2d86e8: pops records, `record-free(rec+0x10)` + `free(rec,0x80)`, count--. Registered for sentinel 0x654718 via GOT stub 0x5abfc0 during pool-init (0x2d6440+; ~15 sentinels 0x6545c8..0x6547c0). Pool invokes it indirectly (fn pointer); no direct static xrefs beyond push-fn.
- **scnroot write** @0x2970b8–0x2970d8 (UI-widget hook fn @0x296094): write-once `str x25,[x19,#0xaa0]` when `strcmp(key,"rootUpdateScene")==0` (0x62821e) — and only when flag byte [B+0x6545f4]≠0 (else the whole name-dispatch at 0x2960e4 is skipped). Sibling slots: [0x654aa8] ← key "SceneType" (0x62822e) via 0x2e398c; other keys ("Text_NickName_Rank"/"Fx_MiniMap_Time"/"Text_Target_Name" = UI widget ids) take per-widget branches.

## 2. Device measurement (emulator-5556, post-reboot)

### 2.1 Run history

| run | window | result |
|---|---|---|
| dbg_df4 (superseded) | pre-reboot strace | connect=0 ×644; send-115 ×183; **recv-95 ×125 all `U2rfjhiwr49…` constant**; recv>95 ×1270 = engine datagrams (fd46/71), not @lmv3eng |
| dbg_df5 | post-reboot | game gens churn 60–90s with no bot driving; **NO LOAD in 120s** (gens die before the libload→libAK→libplugin chain completes) |
| dbg_df7 | bot boot + catch | bot 10357 up (strTip=腳本開始); LOAD caught pid 10812 segs=7 @t+18s; 45s sampler (od-line misparse hid count) + 3 probes: **head=sentinel (empty) throughout**, probes empty; strace 55s: U2rf responses ×20, bot pump slower than 1Hz |
| dbg_df9 | relaunch + catch | LOAD pid 20774 segs=7 @t+164s (bot dead by then); 12 samples: **count=0, head=sentinel, scnroot=0x0 — all constant**; probes "no base" (gen died mid-probe) |
| dbg_df12/df18b/df27 | post-release runs | correlation harness ran twice but was starved: df18b caught bot 腳本結束 (pump idle: recv census {104,4} only, 0 samples); df27's relaunch gen parked at title (NO LOAD 240 s) — the harness needs a loaded+driven gen simultaneously |
| dbg_df29/df31 | catcher + retry | stable-window catcher (4 s census) + 5-gen force-stop retry: df.bin 0/≥6 gens loaded ⇒ load matrix §9.1; census handed to crash-census (11:15→13:15) |

### 2.2 What the post-reboot numbers mean

- **scnroot [B+0x654aa0] = 0** in every post-reboot gen observed ⇒ cave gate fails ⇒ producer A never seeds ⇒ queue empty ⇒ `data:[]`-class 95B response. This alone explains the empty response post-reboot.
- The gens churn fast (60–90s) **without the bot driving** (post-reboot the bot was dead during df5/df9-catch); with the bot up (df7) the load chain completes (segs=7) but the queue still reads empty — consistent with scnroot=0 there too (the df7 parse hid the scnroot column; the head=sentinel + empty probes match).
- Pre-reboot (tree_pop/bin_race, tp3 build, bot-driven gens): scnroot≠0, count=1 stable across 5 probes (t0/s120/s240/s300/final), nested[0] pointer moved t60→t120 (re-seed live) — **yet RECV stayed 95B ×24**. So a populated queue also produced an empty response: the failure is not only the seed gate.

### 2.3 Hypothesis verdicts

| hypothesis | pre-reboot evidence | post-reboot evidence | verdict |
|---|---|---|---|
| H-A race (worker drains between seed and walk) | count=1 at random probes but 95B at every poll ⇒ consistent with drain-in-window if the drain is fast/scheduled; probe luck unexplained | count=0 constant (no seed at all) | **partial** — explains pre-reboot only if worker wake latency is tiny; probes say otherwise |
| H-B responder/serializer drops the record | count=1 + 95B ×24 ⇒ the walk's data never reaches the wire | n/a | **alive** — needs the serialized-record dump to localize |
| H-C seed gate dead (scnroot=0 post-reboot) | n/a (scnroot≠0 pre-reboot) | scnroot=0 + count=0 constant across 2 gens | **confirmed post-reboot blocker** |

The 95B constant response is the union of both failures: post-reboot the seed gate is dead (H-C); pre-reboot the seeded record still didn't reach the wire (H-B, possibly compounded by H-A drain-in-window).

## 3. Fix options and choice

| opt | patch | cost | risk |
|---|---|---|---|
| (a) peek-not-drain serializer | already peeking — nothing to patch | — | — |
| (b) worker-not-consume | NOP the inline `bl 0x2d86e8` ×2 @0x2db724/0x2db72c | 2 words | pool worker still drains on its schedule |
| **(b′) worker-entry ret** | first word @0x2d86e8 `sub sp,sp,#0x90` → `ret` (0xD65F03C0) | **1 word** | kills ALL consumption; seedNode drain-all bounds growth; pool worker becomes a no-op (safe) |
| (c) re-seed in handler | move cave recipe inside the trylock (seed+walk atomic) | ~6 words + a seedNode call site | needs the scnroot gate bypassed too when [0x654aa0]=0 |
| (c′) seed-source fallback | when [0x654aa0]=0, seed from a live scene source | medium | unknown live source without the widget hook |

**Choice = (b′)**, taken on worker-class evidence alone (the correlation run kept being starved by gen churn — see §9): the worker is a **pure drainer** — its only calls are `record-free` + `release(obj,0x80)` around a splice-unlink (A1 anchor shape `[bl record-free][ldur x0,[x29,#-0x10]][mov w1,#0x80][bl release]`, file 0x2d48cc/0x2d48fc in tp2), so retting its entry removes consumption without losing any transform. It fixes both eras of 1209 (seed records and push records both survive to the walk; seedNode's drain-all bounds growth) and is the **only** minimal fix on 261216, which has no cave/seed producer at all (its push-fn records survive to the walk). Residual risk: on 261216 nothing drains between polls → queue grows with UI events; follow-up candidate = walker drain-on-read (unlink+free after serialize) if a soak shows bloat. The df12 correlation (count-at-response) remains the second-iteration instrument if the payoff still shows 95B.

## 4. Patch / rebuild / install pipeline (EXECUTED for 1209)

1. Word patch on `decrypted/libplugin64_tp2.so` (source of truth; md5 67301371365c3fc817a061e8e5f5a78a) → e.g. `libplugin64_df.so`.
2. Stage-2 key recompute: SHA-256 fold of {L1[0x27b100..0x5a8cb0] ‖ L9[0x64c000..0x6ebe50] ‖ 00×32 ‖ L9[0x6ebe70..0x709970] ‖ L10[0x70c000..0x70c7a8]} → file 0x6EBE50 (32B); self-consistency assert (recipe: checker_neutral.md §1.2, dbg_tp2_4.py lines 81–102). Patch sites must stay < vaddr 0x47babc (stage-3 invariant) — 0x2d86e8/0x2db724/0x47babc all qualify.
3. RC4-K2 wrap (key `92G8ndJBurUaujnoMyMkD@72D4ncR@ps3k3dJyfnmco8e-tkK@Rn6iFmd-VWvFB3`) → `.bin`; copy over `decrypted/libplugin64_patched.bin` (the APK asset source).
4. `adb push` .bin → /data/local/tmp/libplugin64.bin (chattr -i first) + relaunch game.
5. `python rebuild_apk.py` (swaps classes_patched.dex + libplugin64_patched.bin + libhelper p5keyed_v3) → `jarsigner -sigfile CERT -keystore crack.keystore -storepass crack1234 -keypass crack1234 天堂M助手+1209_cracked.apk lineagemcrack` → `adb install -r -g`.

Executed 10:28–10:30: rebuild 1239 entries → 19,298,304 B → **jar verified** → `install -r -g` **Success** → APK md5 `F13346927CC1744DB1DE2E3A2D4E9DCD`; `chattr -i` + rm + push `libplugin64_df.bin` → /data/local/tmp/libplugin64.bin (md5 `c3a45be0fb75466600ddae7bfa5b70ef` ✓) + `chattr +i`. Rollback copy: `decrypted/libplugin64_patched_tp3.bin`.

## 5. The 261216 chain — unwrap, mapping, offsets table

`downloads/lineagem_botv3_261216.apk` → `assets/libplugin64.bin` (md5 `10ea17ef55727491e177d19ce86bedfd`, 7,472,064 B) ⊕ ks (ks = v6.bin ⊕ v6.so, the loader keystream) → **ELF ✓** = `decrypted/libplugin64_261216.so` (md5 `52ac80c4cea735d245cdc5eacd368b47`, same size as tp2).

It is a **different build**, not a copy: 978,895 differing bytes in 86,330 groups vs tp2, while 5.51 MB / 7.47 MB sits in identical runs ≥256 B (tables/data mostly byte-identical; code recompiled). phdr identical except the exec segment (off 0x64c000, filesz 0xbd970 → **0xbdb50**, +480). Sites were located by address-independent anchors, not offsets:

| site | 1209 vaddr | 261216 vaddr | anchor used |
|---|---|---|---|
| worker entry (patch word) | **0x2d86e8** | **0x2d86f8** | A1 pair `[bl record-free][ldur x0,[x29,#-0x10]][mov w1,#0x80][bl release]` (file 0x2d48cc / 0x2d48f8) + prologue walk-back to `sub sp,sp,#0x90` (0xD10243FF) |
| push-fn inline worker `bl` ×2 | 0x2db724/0x2db72c | 0x2db734/0x2db73c | bl→worker target scan |
| walker sentinel `add x20,x20,#0x718` | 0x2a2f4c | 0x2a2f6c | word 0x911C6294 |
| walker block | 0x2a2f48 | 0x2a2f68 | same |
| seedNode entry | 0x2c77b8 | 0x2c77b0 | `stp x29,x30,[sp,#-0x40]!` prologue + children-vec loop (bl 0x2e69e0 ×2 @+0x160/+0x168, per-child bl 0x2c6250) |
| seedNode count load `ldr x8,[x8,#0x728]` | 0x2c7900 | 0x2c78f8 | ldr-imm scan (imm12=0xE5) |
| mutex/trylock block (`add x0,x0,#0x148`; bl trylock; cbz→walker) | 0x29eee0 | 0x29eefc | shape match |
| trampoline `b cave` / lazy-seed cave | 0x29eedc / 0x47babc | **ABSENT** | 261216's mutex block is entered directly; no re-seed producer |
| key slot (stage-2) | 0x6EBE50 | **0x6EC010** | fold self-consistency solve (scan K, post-range end = exec_end) |
| fold post-key end (exec_end) | 0x709970 | **0x709B50** | 0x64c000 + filesz |

Fold recipe for 261216 (differs only in the key offset + post end): `sha256( n26[0x27b100..0x5a8cb0] ‖ n26[0x64c000..K] ‖ 00×32 ‖ n26[K+32..0x709B50] ‖ n26[0x70c000..0x70c7a8] )` with K=0x6EC010 — self-consistent after the patch (asserted).

261216 patch (same (b′)): worker entry word @file 0x2d46f8 → 0xD65F03C0 + key @0x6EC010 recompute + RC4-K2 wrap → `decrypted/libplugin64_261216_df.so` (md5 `964f86df541773ec45715b1945fd76bc`) / `libplugin64_261216_df.bin` (md5 `b8d1546e034ac8ed728c9e0fe26722c4`). 36-byte diff vs the unwrapped 261216 .so (4B + 32B). **Staged for reapply261216** — integrate into the 261216 rebuild with the table above; note 261216 also lacks the tp2 lazy-seed cave, so if the cave is ever re-applied there, its site table rows are the trampoline/cave/seedNode entries.

## 6. Fix artifacts (this session)

| file | role |
|---|---|
| `decrypted/libplugin64_df.so` / `.bin` | 1209 fix (worker-ret + key): md5 `25e1da859d75d48a7379874d8e16709e` / `c3a45be0fb75466600ddae7bfa5b70ef` |
| `decrypted/libplugin64_261216_df.so` / `.bin` | 261216 fix (staged): md5 `964f86df541773ec45715b1945fd76bc` / `b8d1546e034ac8ed728c9e0fe26722c4` |
| `decrypted/libplugin64_261216.so` | unwrapped 261216 source (md5 `52ac80c4…`) |
| `decrypted/libplugin64_patched_tp3.bin` | rollback copy of the shipped tp3 asset |
| `decrypted/libplugin64_patched.bin` | APK asset source = df.bin (rebuilt APK md5 `F1334692…`) |
| `dbg_df26.py` | two-tree patch builder (word + key + wrap + diff accounting) |
| `dbg_df27/28/29.py` | payoff harnesses: relaunch+measure / modal+soak / stable-window catcher |
| `tmp/df26_out.txt`, `df27_out.txt`, `df18b_out.txt`, `df29_out.txt` | build + device run logs |
## 7. Payoff checklist (post-fix, device window)

- [ ] 60s strace → EXPECT RECV >95B populated (≠ `U2rfjhiwr49…` constant) — delegated to crash-census phase A (per-gen segs + recv histogram)
- [ ] tree probe: count≥1 at response moments; head≠sentinel — same census
- [ ] modal → 設定→使用說明→查看運行日誌 → hunting lines (開始掛機/切換掛機點/記錄掛機中心) — dbg_df28 ready, runs after census
- [ ] 戰鬥/標題 logcat check — dbg_df28
- [ ] 5-min soak (count stability + no crash + response stays populated) — crash-census phase 3 on the winning APK

## 8. Trace artifacts

| file | role |
|---|---|
| tmp/df1_out.txt, df2_out.txt, df3_out.txt | static traces (handler, serializer, worker, strings) |
| tmp/df4_out.txt, df_st.txt | first strace census (pre-reboot) |
| tmp/df5_out.txt | boot+measure harness run 1 (NO LOAD) |
| tmp/df7_out.txt, df_t0/df_t1.png | bot boot + load catch + misparsed sampler |
| tmp/df9_out.txt | corrected sampler: count=0/scnroot=0 constant |
| tmp/df10_out.txt, df13_out.txt, df14_out.txt, df15_out.txt | scnroot write site, scene-fn blocks, push-fn/worker xrefs |
| dbg_df1..df7.py, dbg_df9.py, dbg_df12.py | harness scripts (df12 = correlation run, pending release) |
| decrypted/libplugin64_tp2.so | patched source of truth (tp2 cave) |
| decrypted/libplugin64_tp3.bin / libplugin64_patched.bin | shipped wraps (tp3 = RC4-K2 wrap of tp2) |
| rebuild_apk.py, crack.keystore | rebuild + sign pipeline |

## 9. Device saga & payoff status (post-install)

- **10:15–10:22 emulator down**: LDPlayer exited during the user's manual session; relaunched `dnplayer.exe --index 1` (leidian1 = emulator-5556; index 0 was a decoy boot). Cold boot ~110 s.
- **/data/local/tmp lost libload/libAK** across the shutdown (libplugin64.bin survived); re-pushed `native/libload_x64_unwrapped.so` (971216bb…) + `tmp/hs_libAKx64.so` (df1743d7…).
- **df27 payoff run** (force-stop both → bot boot 26360 腳本開始 → relaunch): **NO LOAD in 240 s** — the gen parked at the title/login screen; libload+libAK mapped but libplugin64=0 and keep.so stale (09:48) ⇒ the reader's decode path never ran: trigger = the game's native-bridge `loadLibrary(liblineage_sharedcpp.so)` (libload_analysis §1c), which pre-world gens never reach.
- **Login choreography added**: monkey → 尋找我的角色 (1055,617) → 選擇角色 (古一 Lv90 法師) → 進入 (1090,660) → loading splash → in-world (full HUD, 風木村莊 safe zone). Still segs=0 in-world on gen 30816 (keep.so stale, no libplugin64.so written) — the sharedcpp trigger had not fired on that gen either; 30816 then churned (~13 min life) and gen 7555 started.
- **df29 stable-window catcher** running: polls (segs, sharedcpp, lmv3eng) every 4 s up to 10 min on any amania gen and fires the df12 correlation measurement (60 s sampler + per-tid strace + probes) the moment segs≥5.
- Pending: the df29 measurement result (populated-vs-95B verdict), the run-log modal + hunt-line greps + 5-min soak (dbg_df28), and the 261216 integration hand-off to reapply261216.

### 9.1 Load matrix (the open question at hand-off)

| bin | md5 | patch | load result |
|---|---|---|---|
| tp3 | 396137166a | orig worker + K_old (shipped) | **LOADS** segs=7 @t+0..8s — 2/2 gens, incl. one with BOTH keep copies deleted (decode path works) |
| df | c3a45be0 | worker-ret @0x2d86e8 + K_new | 0/≥6 gens (112 s polls; one gen 240 s); libload+libAK+sharedcpp mapped, libplugin64=0, no libplugin64.so written |
| dfk | 7d31b043 | worker-ret + K_old | 0/1 |
| dfb | daf0a38b | NOP ×2 push-fn inline worker bl + K_new | 0/1 |

Two live explanations: (i) **content-gated** — the ret/NOP word (or the key recompute) breaks the reader's write/dlopen path; (ii) **per-gen flakiness** that happens to favor tp3 (AndHook mmap errno=22 family; houdini cold-translation latency for unseen .so content). Discriminators queued with crash-census (device window 11:15→13:15): phase A = df × N=8 gens × 3 min with per-gen segs + (on load) a 60 s recvfrom-size histogram (populated vs the constant 95B `U2rfjhiwr49…`); if 0/8, a 9th gen with dfb discriminates ret-vs-NOP. My device phase is closed pending their census; the fix artifacts and the 261216 table stand either way.
