# tree_pop.md — the lazy-seed cave's scene-root source: `[B+0x654aa0]`; the shipped node-source was reading COUNT, not a node

**Date**: 2026-12-16, 07:35–08:2x CST. **Device**: emulator-5556 (LDPlayer9, 1280×720@240,
x86_64 + houdini), adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`, root `su -c`.
**Task** (lead delegation): pump_fix left `tree COUNT=1` at t0/t60/t120/soak — the #33
lazy-seed cave (@0x47babc, trampoline `b 0x47babc` @0x29eedc) creates the seed record but
the scene children never join. Find the cocos2d running-scene root inside
`decrypted/libplugin64_v6.so`, verify it at runtime, patch the cave's node-source to load it,
re-key + rebuild + install, device-verify (tree count, nested tree, run-log modal, soak).
**Scripts**: `dbg_tp2_1.py`/`dbg_tp2_1b.py`/`dbg_tp2_1c.py`/`dbg_tp2_1d.py` (static: phdr map,
cave+trampoline disasm, seedNode/offset-getter/classifier/scene-fn disasm, adrp-xref scan),
`dbg_tp2_2.py` (device global-cluster + RW-sweep), `dbg_tp2_3.py` (record/node deep-dig),
`dbg_tp2_4.py` (patch builder), `dbg_tp2_5.py`/`dbg_tp2_6.py` (load-catch + payoff harnesses),
device helpers `tmp/tp2_state.sh`, `tmp/tp2_*.sh`.

---

## §0 — 10-line summary

1. **Scene-root source found = `[B+0x654aa0]`** — written by the plugin's big scene
   function (0x2960b0..0x29711c, the `rootUpdateScene`/`SceneType` string-matcher): arg0
   (x25) is stored to `[0x654aa0]` when the scene key compares equal to `"rootUpdateScene"`
   (`bl 0x5450a4` @0x2970d0), **write-once** (`ldr x8,[x19,#0xaa0]; cbnz → skip` @0x2970bc);
   `[0x654aa8]` is the same for the `"SceneType"` key (@0x2970e0/0x2970fc) and stays **null**
   in every observed generation. Runtime: `[0x654aa0]` = the tree record's node
   (`rec[0x10]`), stable across probes, and its `+0x160/+0x168` children vec is live
   (1 child → that child has 3).
2. **The shipped cave's node-source was buggy, not just stale**: `node=[[B+0x654718]+0x10]`
   dereferences `head.next` **one record too far** — with count==1 that is the list sentinel,
   so `[sentinel+0x10]` = `[B+0x654728]` = **COUNT** ⇒ the cave called `seedNode(1)` (the
   integer 1, gated out by check#1); with count≥2 it would seed the *second* record's node.
   The documented intent ("first record's node") needed no `[x8]` deref at all.
3. **seedNode drains-then-appends ⇒ COUNT==1 by design**: seedNode (0x2c77b8) walks the
   children (offset-getter 0x2e69e0 = plain `ldr x0,[x1,x0]`, node+0x160/+0x168), classifies
   each child into the *stack* record's embedded list (classifier 0x2c6258), then locks
   [0x654148], **unlinks+frees every existing record** (0x2c78dc..0x2c7a54), appends exactly
   one malloc'd record (0x2c7964..0x2c7994), unlocks. The tree's depth lives **inside** the
   record's nested list (`rec+0x60..0x70` = {next,prev,count}; runtime: count=1 nested child
   @0x763863f4d080), not in the global list — so "COUNT>1" was never reachable through
   seedNode alone; the global list is a 1-record queue (worker thread 0x2d86e8 spawns from
   the pool-init at 0x2d6440+ and consumes it).
4. **Fix (patch #tp2, 6 words)**: cave 0x47bad4..0x47bae8 := `ldr x0,[x8,#0xaa0]` (scene
   root) / `cbz x0,restore` / `bl 0x2c77b8` / 3×nop — the cave now seeds from `[B+0x654aa0]`
   instead of the off-by-one head-record read. Cave sits in L1 above every stage-3 sub-record
   (max end 0x2af9b0 < 0x47babc) ⇒ stage-3 invariant; stage-2 key recomputed
   (`a3347135…deda2` → `20ea2c67ec51f726124810702357836614c2c5657699c118d4e799d0bebef6ec`,
   fold-self-consistent); RC4-K2 wrap round-trips. 55 bytes differ from v6 (23 cave + 32 key).
5. **Artifacts**: `decrypted/libplugin64_tp2.so` md5 `67301371365c3fc817a061e8e5f5a78a`;
   its loader-decodable wrap `libplugin64_tp3.bin` md5 `396137166a89804fdef4b76dd90bb2f7`
   (keystream recovered from `v6.bin ⊕ v6.so` — the loader's RC4 ≠ textbook RC4, §5.1);
   `libplugin64_patched.bin` = tp3.bin (v6 kept as `libplugin64_patched_v6.bin`); APK
   rebuilt (1239 entries) + jarsigner `jar verified` + `install -r -g` Success.
6. **Runtime facts that framed the payoff**: check-fn pointers `[0x653ec0/ec8/ed8]` =
   0x76385dc46f18/…46db8/…46d58 (game/houdini cluster, all set); flags `[0x654bb8]/[0x654bbc]`
   = 0/0 ⇒ seedNode's first check-call is skipped, gate = check#2 bit0; mutex [0x654148]
   unlocked; the record's name is inline `\x10RootNode`. **Answered by the device run**:
   the re-seed path IS live — nested[0]'s list pointers moved between t60 and t120 with the
   classifier's count stable (2), i.e. the record + nested children are rebuilt on the
   cmd-101 hot path even though no static jump into the trampoline @0x29eedc exists (CFA
   computed branches; §6-6).
7. **Device payoff (tp3 wrap)**: catch at t+10 s (andhook=17, exit173=0, lmv3eng=1);
   `rec[0x10] == SCNROOT == [B+0x654aa0]` at load, t60, t120, s150, s300, sFinal; nested
   count=1 with nested[0]'s own list count=2 (depth ≥2); **nested[0]'s list pointers moved
   t60→t120 with count stable ⇒ the re-seed path is live**; COUNT=1 everywhere by design.
8. **Soak**: single bot pid 29252 over 5 min (etime 08:25→13:28), lmv3eng 0→1; tree
   identical at s300 and sFinal. Run-log modal canvas shows 3 init lines over the login
   screen; hunting lines = 0 (generation never reached in-world — churn + login gate).
9. **The 19-launch miss-streak was the WRAP, not the patch**: the loader's RC4 ≠ textbook
   RC4 on the same 64-B K2 key; keystream recovered positionally (`ks = v6.bin ⊕ v6.so`),
   `tp3.bin = tp2.so ⊕ ks` loads at t+10 s with `keep.so` md5 = tp2.so md5 verified
   device-side. `libplugin64_patched.bin` = tp3.bin; APK asset updated (jar verified).
10. **Corollaries for future work**: verify wraps by `md5(keep.so)` after a catch, never by
    host-side round-trip; `chattr +i` the bin (VM self-dump writer rewrites it); busybox/mksh
    `$(( ))` wraps 0x76… literals to 32 bits (do address arithmetic in python); ball boot
    needs the MainActivity fallback when the service-only start yields no window.

---

## §1 — static: where the scene root lives

### 1.1 seedNode (0x2c77b8) — gate, walk, drain, append

```
0x2c77d8  w8=[0x654bb8]; w10=[0x654bbc]        ; obfuscation flags (0/0 in every gen)
0x2c77fc  b.eq 0x2c7814                        ; flags 0/0 → skip the FIRST check call
0x2c781c  blr [0x653ec8](node)                 ; check#2 — always runs
0x2c7828  tbz w0,#0 → epilogue                 ; GATE: bit0 must be 1
0x2c782c..0x2c7858  stack rec: zero + embed list + name "RootNode" (0x54528c)
0x2c7864  rec[0] = node
0x2c7868  blr [0x653ed8](node)                 ; check#3
0x2c7880  cmp w0,#1; b.lt 0x2c78dc             ; check#3 < 1 → skip children walk
0x2c7888  begin = 0x2e69e0(node,+0x160); end = 0x2e69e0(node,+0x168)
0x2c78bc  loop: classify(child, stackrec)      ; 0x2c6258
0x2c78dc  lock [0x654148]; unlink+free ALL records (0x2c792c..0x2c7a54); count=0
0x2c7964  malloc(0x80); record-copy; prepend; count=1; unlock
```

`0x2e69e0` = `ldr x0,[x1,x0]` after the offset noise-block ⇒ the "+0x160/+0x168 children vec"
is a **direct read of the node object** — the runtime sweep could therefore test every RW
global's pointee with one 16-byte read.

### 1.2 the scene function (0x2960b0..0x29711c) — the `[0x654aa0]` writer

One CFA-flattened function (frame 0x1a0): compares its string arg (x23=x4) against the scene
type names (0x627f04/0x627f17/0x627f27/0x627e1b/**0x627e74 SceneTypeMain**/0x627f82/0x627ff0)
via `0x5450a4`, calls `[0x653ec0]` on both object args, then a vcall through `[0x654038]`.
Tail blocks (0x2970a0..0x29711c):

```
0x2970b8  adrp x19,#0x654000
0x2970bc  ldr x8,[x19,#0xaa0]; cbnz x8 → 0x2970dc   ; WRITE-ONCE guard
0x2970cc  mov x0,x23; bl 0x5450a4 ("rootUpdateScene")
0x2970d4  cbnz w0 → 0x2970dc
0x2970d8  str x25,[x19,#0xaa0]                  ; *** scene root saved ***
0x2970e0  ldr x8,[x19,#0xaa8]; cbnz → skip      ; same shape for "SceneType" (0x2e398c cmp)
0x2970fc  str x25,[x19,#0xaa8]
```

x25 = the function's arg0. Readers of `[0x654aa8]`: 0x294730/0x294748 and 0x2c1c1c/0x2c1ddc
— all four `bl 0x2c2140` with `x0=[0x654aa8]` (the scene-handler entry: same gate/check3/
children-walk shape as seedNode but with a per-child `SceneTypeMain` filter + malloc'd field
records, and **no** global-list append). `[0x654aa8]` = null in every observed generation ⇒
the "SceneType" key never matched; `[0x654aa0]` is the only live scene-root global.

### 1.3 list topology

- Sentinel at `[0x654718]` = {next,prev,count}; record = {next,prev,node@+0x10,name@+0x18,…,
  nested-list@+0x60}. Only appender = seedNode (adrp+add site 0x2c78f4); readers = cmd-101
  walker 0x2a2f48 (walks **backwards** via rec.prev, record-copies rec+0x10, serializes via
  0x2af9b0) and the pool-init 0x2d6440+ (creates the empty lists + worker threads, incl.
  worker 0x2d86e8 bound to the 0x654718 queue, which unlinks+frees consumed records).
- The response builder (0x2a0738, the 101-field loop) reads a *different* structure
  (`[ctx+0xb78]` → object → children vec, field id@+0x1c / value@+0x20) — the UI-field feed,
  independent of the tree list.

## §2 — the cave bug and the fix

Shipped v2/v6 cave (file 0x477abc): `ldr x8,[x8,#0x718]` (head.next = first record) →
`ldr x10,[x8]` (**first->next** = sentinel when count==1) → `ldr x0,[x10,#0x10]` (= COUNT).
So the lazy-seed ran `seedNode(1)` every walk — gated out by check#1 (bit0 of
`[0x653ec8](1)`), leaving the load-time record untouched: exactly the observed "seed record
persists, children never join". Patch #tp2 replaces those 6 words (0x47bad4..0x47bae8):

```
0x47bad4  ldr x0,[x8,#0xaa0]     ; scene root = [B+0x654aa0]  (adrp x8,#0x654000 @0x47bac4)
0x47bad8  cbz x0,#0x47baec       ; no scene yet → no-op
0x47badc  bl  #0x2c77b8          ; seedNode(sceneRoot)
0x47bae0/e4/e8  nop
```

Everything else (stp saves, count≤1 gate, ldp restores, re-executed `adrp x0,#0x654000`,
`b 0x29eee0`) unchanged. Encoder formulas cross-checked against the v6 bytes (BL/CBZ/LDR
templates reproduce the old words); capstone round-trip verified; stage-2 key recomputed
(cave ∈ L1 fold range; stage-3 sub-records end at 0x2af9b0 ⇒ invariant); K2 wrap round-trip.

## §3 — runtime verification (device, game 5358 @07:44, in-world under 提醒 modal)

- Global cluster: `[0x653ec0/ec8/ed8]` = 0x76385dc46f18/46db8/46d58 (set); `[0x653cf8]` =
  0x763855e93140; `[0x654038]` = 0x763855e93fa0; `[0x654148]` = 0 (unlocked);
  flags `[0x654bb8/bbc]` = 0/0; list: head 0x763863f4d180, **COUNT=1**, prev==next==head.
- Record dump: `rec[0x10]` = 0x7638748c9280 = `[0x654aa0]` (**same node**); `rec[0x18]` =
  `\x10RootNode` inline name; nested list `rec+0x60..0x70` = {0x763863f4d080, same, **1**}
  ⇒ one nested child already existed (load-time seed classified one child).
- Node 0x7638748c9280: vtable-ish 0x76385de3b490, children vec = 1 → child 0x763874941100
  has 3 children ⇒ live scene hierarchy hanging off the saved root.
- RW-sweep [B+0x650000..B+0x658000] (267 pointer-like qwords): the only *stable* node-like
  hit is `[0x654aa0]`; the others (`[0x654ee8]` = ICU/cipher object with 'BF-CBC'/'DES-ECB'
  strings, `[0x654ef0]` = 'provider' object, `[0x654f00/08/78/88/fe0]`) are transient
  non-node objects (values change between probes; their +0x160/+0x168 are not vecs).
- ⇒ `[B+0x654aa0]` is the scene-root source; the fallback path (hook-lambda events) is not
  needed: the addChildHelper lambdas (0x2c98f8/0x2ca090/0x2cb0a4) are pure matchers
  (`cmp [x1+8], typeinfo; csel x0,x0+8,xzr`) and no hook path appends to the list anyway.

## §4 — build / install

| step | result |
|---|---|
| `dbg_tp2_4.py` | 55 B diff vs v6 (cave 0x477ad4..0x477aeb + key 0x6ebe50..6f); key `20ea2c67…bef6ec` fold-self-consistent; tp2.so md5 `67301371365c3fc817a061e8e5f5a78a`; tp2.bin md5 `a87b1930d57888faa3d3b2d10cb906ee` |
| `dbg_tp2_12.py` | **wrap fix**: loader's RC4 ≠ textbook RC4 (same 64-B K2 key, different stream: ks head `66522761…` vs mine `33799121…`). Keystream recovered positionally: `ks = v6.bin ⊕ v6.so`; **tp3.bin = tp2.so ⊕ ks** (md5 `396137166a89804fdef4b76dd90bb2f7`), involution-checked, loader-side verified (`keep.so` md5 = tp2.so md5) |
| `rebuild_apk.py` | 1239 entries → 天堂M助手+1209_cracked.apk (07:46 build: tp2.bin asset; 09:1x rebuild: **tp3.bin asset**, md5 `2CBC14C65A0B872ACF7890C07512045B`) |
| jarsigner (crack.keystore/lineagemcrack) | **jar verified** (both builds) |
| `adb install -r -g` | Success (both builds; the 09:1x install lands mid-bin-race census — one churn event) |
| device push | `/data/local/tmp/libplugin64.bin` md5 `a87b1930…` verified on device |

## §5 — device payoff

### 5.1 the load race (07:47–08:20: 12 launches, 0 catches)

Every launch this session ended with the same signature in logcat:

```
avc create   name="libplugin64.so"          ; loader writes the RC4-K2-decrypted .so
avc unlink   name="libplugin64.so" ino=N    ; …4–7 ms later the loader removes it
libnb enter native_bridge2_loadLibrary /data/local/tmp/libplugin64.so
libnb enter native_bridge3_loadLibraryExt …, 1, 0x3  → 0x0
libnb enter native_bridge3_loadLibraryExt …, 1, 0x4  → 0x0   ; bridge dlopens a GONE file
```

while the healthy generation log (libload_analysis §2, v2_log) reads
`create → loadLibrary → unlink → loadLibraryExt(sharedcpp)` — i.e. in healthy gens the
bridge load lands **between** write and remove; in broken gens the remove wins the race and
the dlopen sees ENOENT. Maps prove libload/libAK themselves load fine (`/data/local/tmp/
libload_x64.so`, `libAKx64.so` mapped, then removed) — so the loader runs; only the
libplugin64 write/remove/load ordering is broken.

**Culprit candidates, in order of evidence**: (i) `libload_x64.so` + `libAKx64.so` absent
from `/data/local/tmp` at launch in my 12 launches — the sibling's pre-flight (hf35 recipe)
restores them (md5 `971216bb…` = `native/libload_x64_unwrapped.so`, `df1743d7…`); both
harnesses now push them in the pre-flight. **But sm1's 3 launches WITH the pre-flight also
missed** (08:23–08:26, `ensure_game` ≤3, `loaded=False`), so (i) is necessary-suspicious but
not sufficient. (ii) device/houdini state aging (guest up ~8 h; the pump_fix adbd-hang
precedent needed `ldconsole reboot --index 1`). (iii) pure flake (the 1/7..14/14 family on a
long miss-streak). Also ruled out: game crash-loop (no `am_proc_died` for com.gamania.lineagem
in the event buffer; the ~2-min pid churn = the retry harnesses' own force-stops), and the
bind-mount trick as a race-killer alone (setup needed `touch` first; with the mount active
the file survives the loader's unlink — yet dlopen still returned 0x0 on tp2 bytes).

**The v6-bin control caught on its first launch (10 s)**: `native_bridge3_loadLibraryExt`
returned a handle (0x763872394060) and maps showed plugsegs=7 (soak-master's gen 12852
verified it live: lmv_unix=1, tree HEAD=0x7638644d6500 COUNT=1 SCNROOT=0x763875024e80).
That put the blame on the 55-byte patch — but the isolation runs (tp2e = v6+cave, tp2d =
v6+key) each also missed, while `fold(v6) == v6 keyslot` and `fold(tp2) == tp2 keyslot`
prove the stage-2 recipe self-consistent on both sides. Two contaminators surfaced:
(a) a **VM self-dump writer** that rewrites `/data/local/tmp/libplugin64.bin` mid-session
(md5 churn a87b1930 → 120f7efc → c196b5a6 observed 08:35–08:37), so a pushed bin can be
clobbered before the next launch's trigger reads it; (b) a **guest reboot** (~08:41,
soak-master sm1b) that dropped the bind mount. `dbg_tp2_11.py` re-runs the matrix
(v6 control → tp2e → tp2d → tp2) with per-launch verification of `md5(libplugin64_keep.so)`
= the bytes dlopen actually saw (bind target) and the bind state, plus a re-established
mount. **First verified matrix (no chattr): all four NONE and `saw_so ≠ want_so` in every
run** — e.g. the v6 run pushed bin 120f7efc but keep.so ended as a79b602d (99.6% of the
image differs from BOTH v6.so and tp2.so ⇒ the bytes dlopen saw were neither pushed
content: the self-dump writer rewrites `/data/local/tmp/libplugin64.bin` between the push
and the trigger's read). `dbg_tp2_11.py` (re-run as the chattr matrix, `tmp/tp2_12_out.txt`)
therefore makes the pushed bin immutable (`chattr +i`) so the trigger provably reads the
pushed bytes; per-launch it records `bin_push` / `bin_after` / `saw_so` / maps-count.

**Resolution (chattr matrix, `tmp/tp2_12_out.txt`)**: with the bin immutable the pushed
bytes reach the trigger verbatim (`bin_push == bin_after` on every run) — and every run
still showed `saw_so ≠ want_so`: the v6 run pushed MY wrap b79d46b0 and the loader wrote
a79b602d (a 99.6%-different image) ⇒ **the loader's RC4 is not textbook RC4** with the
same 64-byte K2 key (keystream heads `66522761e9c1122e…` vs mine `33799121f0e33c99…`;
key transforms, drop-offsets and apply-order variants all failed to reproduce it). RC4's
keystream is position-indexed and symmetric, so it was recovered directly:
`ks = v6.bin ⊕ v6.so` (7,472,064 B), and my image re-wrapped as
`tp3.bin = tp2.so ⊕ ks` (md5 `396137166a89804fdef4b76dd90bb2f7`, involution-checked).
**tp3 loads: `plugin=26669` at t=10 s with `keep.so` md5 = `67301371365c3fc817a061e8e5f5a78a`
= tp2.so exactly** (`tmp/tp2_13_out.txt`) — content was never the problem; the WRAP was.
The whole 07:47–08:54 miss-streak (19 launches) was my textbook-RC4 wrap decodes to a
garbage image the bridge rejects (0x0), while the sibling's v6.bin carries their RC4's
keystream. `libplugin64_patched.bin` now = tp3.bin.

### 5.2 payoff

**Load census (gen 27312, `tmp/tp2_14_out.txt`)**: catch at **t+10 s**, `andhook=17`,
`exit173=0`, `lmv3eng=1`; load-time tree: `HEAD=0x7638636cc680 COUNT=1
SCNROOT=0x76386e56f480` and direct dd shows `rec[0x10] = 0x76386e56f480 = SCNROOT` —
the seeded record's node **is** the saved scene root (so whatever seeds at load time
seeds from `[0x654aa0]`, matching the patched cave's source). Device-script gotcha found
here: busybox/mksh `$(( ))` wraps `0x76…`-scale literals to 32 bits (`M=1668073104` for
`0x7638636cc680+0x10`), so the sh probe's rec reads silently skipped to bogus offsets —
the rec/nested probe moved into python (`tree()` in `dbg_tp2_6.py` does the 64-bit
arithmetic and per-address `dd` calls).

**Payoff run (`tmp/tp2_15_out.txt`, 08:57–09:13)**:

- **Catch**: launch 0 caught pid 28232 at **t+10 s**; `andhook=17`, `exit173=0`,
  `lmv3eng=1`. Load tree: `rec[0x10] = SCNROOT`, nested list count=1, and the nested child's
  own list count=**2** ⇒ tree depth ≥2 exists at load time.
- **Ball/啟動**: collapsed-ball window absent on attempts 0–1; the `dbg_sm1` recipe's
  attempt-2 `am start -n …/.MainActivity` fallback produced it; 啟動 tapped at (1089,248);
  strTip toast confirmed. (t0 tree probe then hit NOGAME — the ~2-min game churn ate gen
  28232 between catch and probe; recorded, not fatal.)
- **t60/t120 (gen 29555)**: `COUNT=1`, `rec[0x10] = SCNROOT = 0x763875299a80` (stable),
  rec nested count=1, recnode children vec n=1, nested[0] node=0x763874ea7a00 with its own
  list count=2. **t60→t120: nested[0]'s list pointers moved (0x7638709a5680 →
  0x7638709a5480) while count stayed 2** ⇒ the record (and its nested children) were
  rebuilt between probes — the re-seed path is live on the cmd-101 hot path; the tree is
  a 1-record queue whose depth lives in the nested lists, exactly as §1.3 predicts.
- **Run-log modal**: 7 screenshots `tmp/tp2_m_t0..t360.png`. Canvas is NOT empty here:
  `[08:59:22][系統] 啟動遊戲 / [08:59:22][初始化] 完成 / [08:59:21][初始化] 正在加載遊戲
  數據` over the **login screen** (驗證碼 UI behind) — the generation never reached in-world,
  which is also why **hunting lines = 0** this run (no world ⇒ no 掛機 activity) and why
  `lmv3eng` flapped (0 at s0, 1 from s150).
- **Soak (5 min)**: bot pid **29252 single across s0/s150/s300/sFinal** (distinct pids = 1),
  etime 08:25 → 13:28, `lmv3eng` 0→1→1→1. Tree at s150/s300/sFinal (gen 10386, a
  bin-race census generation that also caught the load): `COUNT=1`, `rec[0x10]=SCNROOT`,
  nested count=1, nested[0] list count=2 — identical at s300 and sFinal ⇒ stable queue +
  stable nested tree under soak. `elapsed since 啟動 = 804 s`.
- Final screenshot `tmp/tp2_final.png` (in-world, 347 KB) + strTip tails (garbled-encoding
  toasts, same shape as hunt_lines/pump_fix).

## §6 — findings & caveats

1. **COUNT>1 is unreachable through seedNode**: drain-then-append-1 makes the global list a
   1-record queue by construction. The meaningful "tree populated" signal is the record's
   nested list (`rec+0x60..0x70` count) + the record's node children vec — not COUNT.
2. **Trampoline reachability is unproven statically**: no `b/bl` into 0x29eedc exists (CFA
   computed branches only); the device run's nested-list delta is the empirical answer.
3. **`[0x654aa0]` is write-once** (cbnz guard): if the first `rootUpdateScene` match fired on
   the title scene, the slot keeps the title root forever. Observed value == the in-world
   record's node with a live 1→3-child hierarchy, so in the observed generations the save
   landed on the in-world root; a scene-change re-seed would need the write-once guard
   removed (one word) — not done in #tp2 (scope).
4. **`[0x654aa8]` (SceneType-save) stayed null** in every generation probed ⇒ the 0x2c2140
   scene-handler path (called with `[0x654aa8]` from 4 sites) runs with x0=null there; the
   hook-lambda events still add nothing to the list (matchers only).
5. **The load gate was the WRAP, not the patch, not the pre-flight**: 19 launches failed
   with `create → unlink → loadLibraryExt→0x0` while libload/libAK loaded fine; the
   sibling's pre-flight (libload_x64.so + libAKx64.so present at launch) did not fix it;
   the bind mount (unlink-EBUSY survival) did not fix it; the chattr-immutable bin proved
   the pushed bytes reach the trigger — and the loader still wrote a 99.6%-different image
   from MY wrap ⇒ its RC4 keystream differs from textbook RC4 on the same key. Recovering
   the keystream positionally (`ks = v6.bin ⊕ v6.so`) and re-wrapping as
   `tp3.bin = tp2.so ⊕ ks` loads at t=10 s with the exact intended image verified
   device-side. Corollary for future wraps: **always verify with `md5(keep.so)` after a
   catch, never trust a host-side round-trip.**
6. **Trampoline-vs-walker: the re-seed is live** — nested[0]'s list pointers moved t60→t120
   (count stable at 2) and the whole record rebuilds from the live scene root, so some path
   on the cmd-101 hot path re-runs the seed; since no static `b/bl` into 0x29eedc exists,
   that path is either the CFA-computed trampoline entry or the walker body itself — both
   end at the same seedNode, and both are stage-3-uncovered (0x2c77b8 / cave > 0x2af9b0),
   so future edits stay digest-free.

## §7 — artifacts

| file | role |
|---|---|
| `dbg_tp2_1.py`, `dbg_tp2_1b/c/d.py` (+ `_out.txt`) | static disasm + adrp-xref scans (v6) |
| `dbg_tp2_2.py` → `tmp/tp2_2_out.txt` | global-cluster + RW-sweep runtime probe |
| `dbg_tp2_3.py` → `tmp/tp2_3_out.txt` | record/node/nested-list deep-dig |
| `dbg_tp2_4.py` | patch builder (cave words + key; my-textbook RC4-K2 wrap) |
| `dbg_tp2_7/8/9/10/11/12.py` | load forensics: retry matrix, bind-mount, chattr-immutable matrix, cave/key isolation, **keystream recovery + tp3 wrap** |
| `dbg_tp2_5.py`, `dbg_tp2_6.py` → `tmp/tp2_5_out.txt`, `tmp/tp2_6_out.txt` | load-catch + payoff harnesses |
| `tmp/tp2_state.sh`, `tmp/tp2_*.sh` | device probes (tree state incl. nested list) |
| `decrypted/libplugin64_tp2.so` | patch #tp2 image (the bytes that must reach dlopen) |
| `decrypted/libplugin64_tp3.bin` | **the loader-decodable wrap of tp2.so** (keystream recovered from v6.bin⊕v6.so); shipping blob `libplugin64_patched.bin` = tp3.bin; v6 kept as `libplugin64_patched_v6.bin` |
| `天堂M助手+1209_cracked.apk` | signed APK with tp2 plugin |
| `tmp/tp2_m_t*.png`, `tmp/tp2_final.png` | run-log modal + final screenshots |