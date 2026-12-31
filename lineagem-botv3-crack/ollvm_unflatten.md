# ollvm_unflatten.md — OLLVM control-flow-flattening decode of libplugin64.so (server/UI path)

- **Date:** 2026-12-15 · **Target:** `decrypted/libplugin64.so` (7,472,064 B arm64 stripped ELF; RC4-K2 body of `assets/ingame/libplugin64.bin`)
- **Compiler:** Obfuscator-LLVM clang 6.0.0 — control-flow flattening (switch-dispatch over 32-bit state constants) + splitmix64 per-byte XOR string tables + opaque predicates + **frame-split thunk chains** in segment[9].
- **Scripts:** `dbg_ollvm1.py` (analyzer, workspace root) → `dbg_ollvm1_out.txt` (full dump); inspection helpers `dbg_ollvm_dbg.py` / `_dbg2` / `_dbg3` / `_dbg4` / `_dbg5` / `_dbg6`.
- **Inputs:** `pinit_cache.pkl` (1,001,815-insn disasm cache), `pinit_plt.json` (208 PLT stubs @0x5abfb0), `pinit_server_funcs.txt`, `pinit_substr_out.txt` (296 recovered strings), `plugin_init_analysis.md`.
- **Method:** capstone 5.0.7 re-disasm of all RX segments (861,998 insns, resume-past-data) + on-demand per-address decode; component BFS from each entry cut at prologue boundaries; block split at branch targets/fallthroughs; state-machine reconstruction by symbolic walk of the cmp-tree (interleaved `mov/movk` constant tracking, state-validity invalidation on reload); semantics from PLT names + recovered strings + global addresses.

---

## 0. 10-line summary

1. **Three function shapes exist**, not one: (a) true **CFA switch-flattened** fns (state var + cmp-tree dispatcher) — workers A/B `0x2a6c94`/`0x2a7838`, init-wrapper `0x285518`; (b) **structured + opaque-predicate** fns (no dispatcher) — listener setup `0x2ea34c`, accept wrapper `0x2eabf8`, spawner `0x2a654c`, parsers `0x6ef4ac`/`0x6ef7d4`, send loops `0x2eb9d4`/`0x2ebc0c`; (c) **frame-split thunk VM** chains — thread body `0x65c000` (400+ units) and accept-loop `0x6de164` (156 units).
2. **Dispatcher anatomy (CFA fns):** state = 32-bit constant from interleaved `mov wR,#lo`+`movk wR,#hi,lsl#16` pairs; latched by `stur w8,[x29,#-4]` (latch block); dispatch root = binary `cmp w8,wC / b.gt|le|eq|ne` tree over constants preloaded in w19–w28 + inline pairs; unmatched state → `b.ne` back to root (dead default); case blocks set the next state and fall/branch into the latch.
3. **Worker A `0x2a6c94`:** 279 insns / 60 blocks, state **w8**, 11 states, **11/11 resolved**, latch `0x2a6d64`, root `0x2a6d6c`. Reconstructed: socket-setup → `inet_addr('127.0.0.1')` → `connect` → `strlen`+`send` → `free`/`close`/`pthread_exit` — a detached one-shot client thread. 4 branchy case blocks (opaque `csel` next-state selectors), 23 opaque-predicate insns, 4 opaque self-loop states.
4. **Worker B `0x2a7838`:** 270 insns / 58 blocks, state **w8**, 9 states, **9/9 resolved**, latch `0x2a791c`, root `0x2a7924`. Same semantics (variant). Contains the one genuinely **irreducible-ish** construct found: state `0xa926c4ae` self-loop with **3 incoming edges**; plus an opaque `csel w8,w9,w8,lt` state selector (`0xac4e7fe7` vs `0xc869a29b`, `0x2a7900–0x2a7918`).
5. **Init wrapper `0x285518`:** 59 insns / 10 blocks, state **w8**, 2 states, 2/2 resolved; latch at **[x29,#0x1c]** (positive frame slot — detection had to allow it). Reconstructed: opaque `csel w22` → either path calls `pthread_create(thread-fn = 0x285604 veneer → b 0x65c000)` → RET. The init_array[6] server-thread spawn.
6. **Spawner `0x2a654c` is NOT flattened** (89 blocks, 32 opaque, 0 backedges): builds an arg string (`'--end--'`@0x6272f9 compare, tagged reads via `csinc/csel`), `strlen`/`malloc`/`memcpy`, then **`pthread_create(handle,0, fn=0x2a6c94, arg=buf)` @0x2a6a64** — it spawns worker A. A second spawner `0x2a70f0` (pthread_create @0x2a7608) does the same for worker B; worker A tail-calls into it (`0x2a70ec → 0x2a70f0`).
7. **Listener setup `0x2ea34c` / accept wrapper `0x2eabf8` are structured** (59 / 12 opaque insns, 0 backedges): `socket` → `setsockopt(SO_REUSEADDR)` → `bind({AF_INET, htons(port), inet_aton(ip)})` → `listen(fd, backlog[struct+4])` → listen-fd stored `[struct+0x38]`, struct ptr → `[0x654378]`; tagged-config gate (`ldrb [x24+0x20]` + `csel x10` pointer selection). Accept wrapper: `accept([x20+0x38])` → `malloc(0x20)` conn record (fd + zeroed fields) → peer-info path; the accept+malloc sequence is **opaque-duplicated 4×** (2 gates).
8. **Segment[9] is a coroutine/thunk VM, not flat code:** every unit = 16×4KB stack probes → full spill (x0–x30, q0–q31, nzcv, **continuation x16/x17 saved** at `[sp+0xf8/0x108]`) → `mov x0,sp` (context blob) + `adr x1,#table` + global `x2` + opcode `x3` → `bl 0x6ef4a4/0x6ef7bc` (→ parser `0x6ef4ac`; w4=1 runs pre-pass `0x6ef7d0` first) → `b` **unrolled if-chain** (`mov x9,#k; cmp x0,x9; b.eq`) over parser result 1..30 → **return trampolines** that restore the context and `mov sp,x17; br x16` to the saved continuation.
9. **Unit census:** thread body `0x65c000..0x6de164`: **400+ units** (scan cap) in 6 table/global groups (e.g. table `0x6fbfa0`/global `0x6fc810`, opcodes 0x0, 0x77c…0x84f); accept-loop `0x6de164..`: **156 units** in 3 groups (table `0x715460`/global `0x715bd0` opcodes 0x0/0x27/0x59/0x90/0x137…0x751; `0x715d08`/`0x7185b8`; `0x7186f0`/`0x719580`). Opcodes are monotone offsets into per-group command blobs.
10. **Parsers:** `0x6ef4ac` (198 insns/14 blocks, 0 opaque, 3 backedges) = command-stream parser: zeroes a 0x420 buffer, byte-loop `ldurb [x20+x8-0x30]; cmp #0x20`, optional pre-pass call `0x6ef7d0` when w4≠0. `0x6ef7d4` (1434 insns/236 blocks, 65 backedges, 22 opaque, 1 `br`) = record validator/walker: field checks (`b[3]==0x46`, `b[4]==2`, `ldrh[+0x36]==0x38`, count<0x101), 0x38-byte record loop with tagged-bit counters, `ldar/stlr` atomics, magic `0x504d5656`.

---

## 1. Dispatcher detection & reconstruction method

`dbg_ollvm1.py` per function:

1. **Component BFS** from the entry through `b`/`b.cond`/`cbz`/`tbz`/fallthrough; `bl` recorded, not followed; `br/blr` stop; edges into another **prologue** (`stp x29,x30,[sp,#-N]!`, stack-probe `sub sp,sp,#N,lsl#12`, `bti`) are cut and recorded as tail-calls (this separates A/B/spawner which are packed back-to-back with no padding).
2. **Blocks**: leaders = branch targets + fallthrough-after-branch; the OLLVM cmp-tree therefore splits into 1–2-instruction nodes — `eval_tree` walks it as a real CFG (undecided `b.cond` falls through to the next node).
3. **State register** = reg maximizing `32-bit mov+movk writes ×2 + frame-stores ×5 + cmps`. All three CFA fns → **w8** (runner-up w9 = inline compare-value builder; never ambiguous enough to misfire).
4. **State constants**: sequential pending-map over interleaved `mov/movz`+`movk …lsl#16` pairs (the obfuscator schedules the movk far from the mov — adjacency matching finds nothing; this was the first bug fixed).
5. **Latch block** = `stur/str w8,[x29,#±off]` with max in-degree; **root** = latch's fallthrough block if it holds a `cmp w8,…`, else its `b` target.
6. **State → case-block** map: for every state constant, simulate the tree (first satisfied `cmp/b.cond` wins; local mov/movk resolution; `w8` invalidated on any reload/arith so the walk stops at the first real case block). Bare single-`b` leaves redirect to their target.
7. **Transitions**: case-block `mov/movk`/`csel`-arm state writes + terminator (`b`→latch = STATE edge; `ret`; direct `b`). >1 setter ⇒ flagged **branchy** (opaque-selected next state).
8. **Semantics** per block: PLT names (veneer-resolved), recovered strings (296 splitmix64 tables + printable-run fallback), globals (`r@0x654bb8` style), frame slots, PROLOGUE/EPILOGUE/sp-adj marks.
9. **Loops/irreducibility**: Tarjan SCC on the state graph; multi-entry SCCs flagged.

---

## 2. Per-function results

### 2.1 `0x2a6c94` — worker/connect helper A · **CFA** · 279 insns, 60 blocks, 19 calls, 0 indirect
- State reg **w8**; **11 states**; latch `0x2a6d64` (`stur w8,[x29,#-4]`); root `0x2a6d6c` (cmp-tree); **11/11 resolved**; 23 opaque-predicate insns (first `0x2a6cd8`: `madd w9,w8,w8,w8; and; cmp; cneg; ccmp; cset` parity-of-square gate on globals `[0x654bb8]/[0x654bbd]`).
- States: `0x17707c0d, 0x6e51116a, 0xb115ecea, 0xe1e8ab89, 0x76fcf6b5, 0xac73aad9, 0x1e496bc8, 0x70a88d16, 0x0154376e, 0x2a887f74` (+`0x7f25cc7e`/`0x96ba7922`/`0xa8cea57b` compare-constants appear as branchy arms).
- **Reconstructed sequence** (trace; `0xb115ecea` = shared error/exit hub):

```
[0] 0x17707c0d @0x2a707c  frame-slot read                     -> BRANCHY {0x6e51116a | 0xb115ecea}  (opaque csel)
[1] 0x6e51116a @0x2a709c  sp-adj; pthread_self; pthread_detach; socket
[2] 0xb115ecea @0x2a6f28  pthread_self/pthread_detach/socket hub -> BRANCHY {0xe1e8ab89 | 0x96ba7922 | 0xb115ecea(self)}
[3] 0xe1e8ab89 @0x2a7004  r@0x654bb8; r@0x654bbc (config gate)  -> BRANCHY {0x76fcf6b5 | 0xac73aad9 | 0xb115ecea}
[4] 0x76fcf6b5 @0x2a6ee4  '127.0.0.1'; inet_addr; connect
[5] 0xac73aad9 @0x2a6e90  '127.0.0.1'; inet_addr; connect (dup)  -> BRANCHY {0x1e496bc8 | 0xb115ecea}
[6] 0x1e496bc8 @0x2a6fcc  config gate                          -> BRANCHY {0x70a88d16 | 0xb115ecea | 0xa8cea57b}
[7] 0x70a88d16 @0x2a6d3c  strlen(buf); send(fd, buf, len, 0)
[8] 0x0154376e @0x2a703c  config gate                          -> BRANCHY {0x2a887f74 | 0xb115ecea}
[9] 0x2a887f74 @0x2a70c8  free; close; pthread_exit (+dup arms) -> tail-call sub 0x2a70f0 (second spawner)
```
- **Ambiguity:** 4 branchy case blocks — next state chosen by opaque `csel`/predicate arms (edges real at runtime, statically 2–3 way). 4 self-loop states (`0x154376e`, `0x17707c0d`, `0x1e496bc8`, `0xe1e8ab89` → themselves via opaque arms). Tail-call `0x2a70ec → 0x2a70f0` cut at prologue.
- **Meaning:** detached one-shot thread: make socket → connect to `127.0.0.1` (port per tagged config; server listens on 6444) → send request → free/close → `pthread_exit`.

### 2.2 `0x2a7838` — worker/connect helper B · **CFA** · 270 insns, 58 blocks, 19 calls, 0 indirect
- State reg **w8**; **9 states**; latch `0x2a791c`; root `0x2a7924`; **9/9 resolved**; 23 opaque insns (first `0x2a787c`).
- **Reconstructed sequence:**

```
[0] 0xcaf954cb @0x2a7b9c  frame-slot read        -> BRANCHY {0x87b1944e | 0xa926c4ae | 0x909a7006}
[1] 0x87b1944e @0x2a7a34  sp-adj; pthread_self; pthread_detach; socket -> BRANCHY {0xfcb8314 | 0xa926c4ae | 0x909a7006}
[2] 0x0fcb8314 @0x2a7bbc  config gate            -> BRANCHY {0x21c3d075 | 0xa926c4ae | 0x909a7006}
[3] 0x21c3d075 @0x2a7c48  free; pthread_exit; close; pthread_exit (dup arms) -> tail-call sub 0x2a7c70
```
- **Opaque state selector:** `0x2a78e0–0x2a7918` computes the *next state itself* with `csel w8, w9(0xac4e7fe7), w8(0xc869a29b), lt` under an opaque `ccmp` — case `0x6a5ad1a7` is BRANCHY over `{0xc869a29b, 0x909a7006, 0xa926c4ae}`.
- **Irreducibility:** state-graph SCC `{0xa926c4ae}` (self-loop) has **3 external entry edges** — the only multi-entry loop among the 12 functions ⇒ the closest thing to a true irreducible construct in segment[2].
- Same semantics as A (variant); tail-call `0x2a7c6c → 0x2a7c70`.

### 2.3 `0x2a654c` — pthread_create caller (spawns worker A) · **structured** · 396 insns, 89 blocks, 41 calls, 0 indirect, 32 opaque, 0 backedges
- **No dispatcher** (no reg with ≥2 32-bit constants) — opaque-predicate + duplicated-path style only.
- Reconstructed flow: prologue → opaque gate (`b.eq` skip of stack-adj sequence) → `bl 0x2fc40c` (rodata key @0xb5ce7) → `strlen('indentation'@0x6272d5)` → tagged string read (`ldrb/tst#1/csinc`) → `bl 0x54567c` (compare vs `'--end--'`@0x6272f9) → `strlen`+`malloc(0x5ac180)`+`memcpy(0x5ac000)` → **`pthread_create(x0=&handle, x1=0, x2=0x2a6c94, x3=argbuf)` @0x2a6a64** → free-cleanup → epilogue `ret` @0x2a6ae8; second variant continues `b 0x2a6c84 → bl 0x5a7aac → tail 0x2a6c94`.
- Spawns **worker A**; sibling spawner `0x2a70f0` (pthread_create @0x2a7608) spawns **worker B**.

### 2.4 `0x285518` — init_array[6] pthread_create wrapper · **CFA** · 59 insns, 10 blocks, 2 calls
- State reg **w8**; **2 states** (`0x0c3041b7`, `0x9a61f4cf`); latch `0x285580` — **`str w8,[x29,#0x1c]` (positive frame slot!)**; root `0x285588`; 2/2 resolved; 5 opaque insns.
- **Reconstructed sequence:**

```
[0] 0x0c3041b7 @0x2855c4  cmp w22,#0; csel w8,w20(0x9a61f4cf),w19(0x3048783d),ne
                          -> BRANCHY {0x9a61f4cf | 0x3048783d}   (opaque pick)
[1] 0x9a61f4cf @0x2855d0  sp-adj; adr x2,#0x285604; pthread_create -> EPILOGUE -> RET
    (other arm: 0x3048783d @0x2855a0: sp-adj; pthread_create(same fn 0x285604)
                         -> set state 0x9a61f4cf -> latch -> [1] RET)
```
- Meaning: `pthread_create(&thread, attr=0, fn=0x285604→b 0x65c000, 0)` — the service-thread spawn; the two arms are an **opaque-duplicated** create (identical fn, different stack adjustment). This is init_array[6] → thread body.

### 2.5 `0x2ea34c` — listener setup · **structured** · 494 insns, 115 blocks, 42 calls, 59 opaque, 0 backedges
- No dispatcher. Key blocks (full listing in `dbg_ollvm1_out.txt`):

```
0x2ea34c  PROLOGUE; r@0x654bd0; r@0x654bd4          (opaque global pair)
0x2ea398  sp-adj ×5 / 0x2ea3c0 sp-adj ×5             (frame tuning, opaque-duplicated)
0x2ea3e8  ldrb [x24+0x20]; ldr x12,[x24+0x28]; csel x10  (tagged-config pointer gate)
0x2ea428  socket(1,1,0)  -> [x24+0x38]               (dup at 0x2ea43c — opaque pair)
0x2ea518/0x2ea528  close (error path, dup)
0x2ea58c/0x2ea5b8  memcpy (sockaddr build, dup)
0x2ea5a8/0x2ea5d4  bind(fd, {AF_INET,htons(port),inet_aton(ip)}, 16)   (dup)
0x2ea720/0x2ea75c  inet_aton(ip-string)                              (dup)
0x2ea814+  socket / setsockopt(SO_REUSEADDR) / listen(fd, backlog[struct+4])
          listen fd -> [struct+0x38]; struct ptr -> [0x654378]
```
- Meaning: the 6444 listener bring-up from `plugin_init_analysis.md` §6, now block-decoded: every step appears **twice** (opaque `ccmp/cset` gate picks a path; both sides do the same call) — 59 opaque insns is the highest of the 12.

### 2.6 `0x2eabf8` — accept wrapper · **structured** · 135 insns, 28 blocks, 10 calls, 12 opaque, 0 backedges
- No dispatcher; single-shot (no loops). Listing highlights:

```
0x2eabf8  PROLOGUE; r@0x654bd0/bd4
0x2eac5c  ldrb w9,[x20+0x20]; ldr x12,[x20+0x28]; csel x10   (tagged gate)
0x2eac9c  accept([x20+0x38], 0, 0)  -> w19 = fd
0x2eacac  malloc(0x20) conn record: [x0]=fd; [x0+4/+0xc/+0x18]=0   (0x2eacc8/0x2eacd8 dup arms)
0x2ead00  accept + 0x2ead18 malloc(0x20)                        (second opaque-duplicated pair)
0x2ead34  accept -> w20; 0x2ead44 cmn w20,#1 (error gate)
0x2ead50  ldp x22,x21,[x21] (sockaddr unpack); call 0x2eaef8 (peer-info fill); store into record
0x2eadf0  EPILOGUE
```
- Meaning: `accept(listen_fd)` → 0x20-byte conn record → peer address extraction. The accept+malloc+store sequence is duplicated **4×** behind 2 opaque gates.

### 2.7 `0x6de164` — accept-loop body (seg[9]) · **thunk VM** · 156 units (via veneer `0x29cddc`: prologue + `b 0x6de164`)
- Unit = `16×(sub sp,#4KB; str xzr)` probes → `sub sp,#0x320` + spill x0–x30/q0–q31/nzcv + **continuation save** (`x16/x17 → [sp+0x108/0xf8]`) → `mov x0,sp` → `adr x1,#table` → `adrp/ldr x2,[global]` → `mov x3,#opcode` → `bl 0x6ef4a4|0x6ef7bc` → `b if-chain`.
- **3 table groups / 156 units:**

| table (x1) | global (x2) | units | x3 opcode range |
|---|---|---|---|
| `0x715460` | `0x715bd0` | 38 | 0x0, 0x27, 0x59, 0x90, 0x137, 0x1a2, 0x25b, … 0x726, 0x751 |
| `0x715d08` | `0x7185b8` | 46+ | 0x0, 0x1fe8, 0x2055, 0x2164, … 0x65e |
| `0x7186f0` | `0x719580` | rest | (group 3) |

- Each group's `b` target is an unrolled if-chain (e.g. `0x6e104c`: 30 cases) whose targets are **return trampolines** (context restore + `mov sp,x17; br x16`). Veneers: `0x6ef4a4` = `mov w4,#1; b 0x6ef4ac` (pre-pass on), `0x6ef7bc` = `mov w4,wzr; b 0x6ef4ac` (pre-pass off), `0x6ef7c4` = `mov x3,0; mov w4,#1; b 0x6ef4ac`.

### 2.8 `0x65c000` — service-thread body (seg[9]) · **thunk VM** · 400+ units (scan cap; via veneer `0x285604`)
- Unit 0: table `0x6fbfa0`, global `0x6fc810`, opcode `0x0`, via `0x6ef4a4` (w4=1) → chain `0x65d8b0` (**15 trampolines**: `0x65d968, 0x65d9fc, …, 0x65e18c`, each `ldp q/x…; msr nzcv; mov sp,x17; br x16`).
- Units 1–19: same table/global, opcodes `0x77c, 0x781, 0x78a, 0x78f, 0x11d, 0x155, 0x180, 0x211, 0x231, 0x24c, 0x4e7, 0x598, 0x5f4, 0x610, 0x657, 0x6d4, 0x6f4, 0x834, 0x84f` — mostly via `0x6ef7bc` (w4=0). Units 20+: groups `0x6fc948/0x6fd260`, `0x6fd398/0x6fef00`, `0x6ff038/0x702ce0`, `0x702e18/0x706ac0`, `0x706bf8/0x715328` (the last three coincide with the accept-loop region's tables).
- x3 values are monotone offsets into each group's command blob ⇒ the VM **replays a pre-serialized command program**, one unit per step, threading continuations through saved registers.

### 2.9 `0x6ef4ac` — parser/dispatcher #1 · **structured** · 198 insns, 14 blocks, 2 calls, 0 opaque, 3 backedges
- `x20=x1` (parse cursor into table+0x30), `x19=x0` (context); `cbz w4` gate: w4≠0 → `bl 0x6ef7d0` with computed `x0 = 0x719598 - [0x719598]` (pre-pass); zeroes a **0x420-byte** stack buffer (`stp q0,q0` ×33); parse loop `0x6ef590: add x10,x20,x8; ldurb w10,[x10,#-0x30]; cmp x10,#0x20` (backedge `0x6ef5b0→0x6ef590`); `bl 0x6fb010` (seg9 internal); epilogue `0x6ef6b8`. Returns an action code consumed by the unit's if-chain.

### 2.10 `0x6ef7d4` — parser/dispatcher #2 (record walker / pre-pass) · **structured** · 1434 insns, 236 blocks, 11 calls, 1 `br`, 22 opaque, **65 backedges**
- Field validation chain: `ldrb [x26+3]==0x46`, `ldrb [x26+4]==2`, `ldrh [x26+0x36]==0x38`, count `w19 ∈ (0,0x101)`; bounds via `madd w11,w19,w11(0x38),w12(0xfff); and #0x7000` vs `[0x6fbe40]` table.
- Record loop `0x6ef8f8–0x6ef994`: step `0x38` (`add x16,x16,#0x38`), `ldr w0,[x22,x16]; cmp w0,#1` type check, tagged bit `tbz w0,#0`, counters w14/w15/w17 via `csinc`, range checks `ccmp`.
- Atomics: `ldar w14,[x5]; tst w14,#0xfffffffd`; magic `0x504d5656` (`mov x10,#0x5656; movk x10,#0x504d,lsl#16`). The largest structured function; 65 backedges = densely looped but fully reducible natural loops.

### 2.11 `0x2eb9d4` — send-all loop #1 · **structured** · 150 insns, 29 blocks, 8 calls, 14 opaque, 4 backedges
- Tagged-union read: `ldrb w8,[x19]; ldr w11,[x19+8]; ldr x10,[x19+0x10]; lsr x9,x8,#1; tst w8,#1; csinc x27,x10,x19,ne; csel w23,w11,w9,ne` (bit0 tag → pointer vs shifted-length) — the same tagged-config pattern as the listener.
- `cmp w23,#1; b.lt` guard → **send loop** `0x2eba90–0x2ebae8`: `ldr w0,[x21]; sub w2,w23,w19; mov x1,x20; mov w3,#0x4000; bl send; cmp x0,#0; b.gt` (chunked 16-KiB sends) → `poll` (`0x5ac2e0`, 1 fd, timeout `0x1388`=5000 ms, `stp w8,w26,[x22]` pfds build) → error path `w19=-1` → epilogue.
- `0x2ebc0c` = variant #2 (137 insns, 27 blocks, 12 opaque, 4 backedges), same shape.

---

## 3. What the server thread actually does per iteration (reconstructed)

```
init_array[6] -> 0x285518 (CFA) --pthread_create(fn=0x285604)--> 0x65c000 SERVICE THREAD
                                                                       |
        (seg[2], once) 0x2ea34c: socket -> setsockopt(SO_REUSEADDR) -> bind(127.0.0.1?:6444 tagged cfg)
                       -> listen(fd, backlog) -> [struct+0x38]=fd, [0x654378]=struct
                                                                       |
 per connection: 0x2eabf8 accept([struct+0x38]) -> malloc(0x20) conn-records -> peer info
                                                                       |
 seg[9] VM iteration (0x65c000 body / 0x6de164 accept-loop):
   for each unit i in the serialized command program (400+ / 156 units):
     spill full context + save continuation (x16/x17)
     x0=&ctx, x1=table_g, x2=global_g, x3=opcode_i
     bl 0x6ef4ac(ctx, table, global, opcode)          ; parser #1 (w4=1 -> pre-pass 0x6ef7d4)
        0x6ef7d4: validate/walk 0x38-byte records, atomics, magic 0x504d5656
        0x6ef4ac: zero 0x420 buf, byte-parse (cmp #0x20), return action code
     b if-chain(action) -> return trampoline k
     trampoline: restore ctx -> mov sp,x17; br x16 -> saved continuation (next unit)
   handlers in the chain do I/O: send-all 0x2eb9d4/0x2ebc0c (0x4000 chunks + poll 5 s),
   conn-record updates, and the client-side workers:
     0x2a654c / 0x2a70f0 (spawners) --pthread_create--> 0x2a6c94 / 0x2a7838 (workers A/B):
        socket -> inet_addr('127.0.0.1') -> connect -> send(request) -> free/close -> pthread_exit
```

So one iteration = **resume continuation → run one command unit → parser consumes/validates the connection buffer → action code selects a trampoline → handler (send/poll/record-update/spawn) → br back into the next unit**. The "accept→read→parse→dispatch→write" cycle is expressed as VM steps, not as one flat loop: accept lives in `0x2eabf8` (+ `0x6de164` units), read/parse in `0x6ef4ac`/`0x6ef7d4`, dispatch in the per-group if-chains, write in `0x2eb9d4`/`0x2ebc0c`.

---

## 4. Remaining opaque / irreducible constructs (ranked by size)

| # | construct | where | size / count | blocks full decode? |
|---|---|---|---|---|
| 1 | **Thunk-VM continuation hops** (save/restore + `br x16`) — control flow lives in saved registers, not in the CFG | `0x65c000`+`0x6de164` regions | 400+ / 156 units; 15–64 return trampolines per if-chain; seg[9] ≈ 654 KB | no — needs VM inlining / continuation tracking |
| 2 | **Record-walker loop nest** | `0x6ef7d4` | 236 blocks, 65 backedges, 1 `br` | yes (reducible natural loops) but huge |
| 3 | **Opaque-duplicated paths** (both arms = same work) | `0x2ea34c` (59 opaque, dup socket/bind/listen), `0x2eabf8` (12 opaque, 4× accept+malloc), workers A/B (23 each) | ~130 dup blocks | yes — de-dupable by hand |
| 4 | **Opaque next-state selectors** (`csel`/`csinc`-chosen states) | A: 4 branchy cases; B: 4 branchy; `0x285518`: 1 | 9 statically-ambiguous edges | edges known as sets, pick unknown |
| 5 | **Irreducible self-loop with 3 entries** | worker B state `0xa926c4ae` | 1 state, 3 in-edges | the only true multi-entry loop |
| 6 | **Dead-default tree leaves** (`b.ne` → root re-dispatch) | all CFA fns | ~10 leaves | runtime-dead; harmless |
| 7 | **Indirect branches** | `0x6ef7d4` (1 `br`), trampolines (`br x16`, 15–64 per if-chain), BFS-counted 31/15 in merged runs | — | resolved only via VM model |
| 8 | **Stack-adjustment duplication** (`sub x8,sp,#N; mov sp,x8` sequences) | `0x2a654c`, `0x2ea34c`, `0x2eabf8` | ~20 sequences | frame tuning, not control flow |
| 9 | **Parity-of-square opaque gates** (`madd w9,w8,w8,w8; and #1; ccmp; cset` over `[0x654bb8]/[0x654bbd]`) | every CFA fn + structured fns | 23/23/5 + 59/12/32/22/14/12 | constant-at-runtime (global pair), statically opaque |

**Bottom line:** the segment[2] hot path is fully decoded — 3 CFA state machines reconstructed 22/22 states with semantics, 6 structured functions block-listed with their opaque duplications identified. The only construct that resists static decoding is the segment[9] **thunk VM** (rank 1): its control flow is data (saved continuations), so "which unit follows which" is a property of the serialized command tables (`0x6fbfa0`, `0x715460`, …), not of any single function's CFG.

---

## 5. Artifacts

- `dbg_ollvm1.py` — analyzer (disasm + BFS + CFA reconstruction + thunk-unit scanner + structured listing).
- `dbg_ollvm1_out.txt` — full results (per-function stats, block listings, traces, unit tables, STATS).
- `dbg_ollvm_dbg.py` … `dbg_ollvm_dbg6.py` — region inspections (A/B boundary, thunk targets, case handlers, if-chains, eval-tree trace).
- Cross-refs: `plugin_init_analysis.md` §2.2 (segments), §6 (server-start path), §3 (string tables); `pinit_server_funcs.txt` (call-site context), `pinit_plt.json` (208 stubs).