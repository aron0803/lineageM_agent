# seg9_vm_analysis.md — segment[9] thunk-VM **command programs**: opcode→handler decode + accept-loop flow

- **Date:** 2026-12-15 · **Target:** `decrypted/libplugin64.so` (7,472,064 B arm64 stripped; Obfuscator-LLVM clang 6.0.0)
- **Scope (lead redirect):** after `ollvm_unflatten.md` closed the CFA de-flattening (workers A/B + init wrapper + seg[2] listener side, 22/22 states), this file decodes the **segment[9] thunk-VM command programs**: the 156 accept-loop units + 1,141 thread-body units that replay pre-serialized command blobs (`x3` = monotone resume offsets; opcode tables at `0x6fbfa0`/`0x6fc810` etc.; parsers `0x6ef4ac`/`0x6ef7d4`).
- **Scripts:** `dbg_ollvm3.py` (workspace root) → `dbg_ollvm3_out.txt` (475 lines: unit census, per-group tables, switch case tables, evaluator record loop, handler-stub inventory, VVMP validator dumps). Probe helpers `dbg_ollvm_probe*.py` / `_probe2..7`. (`dbg_ollvm2.py` was written for the original scope but superseded by `ollvm_unflatten.md`.)
- **Inputs:** `pinit_cache.pkl` (1,001,815-insn cache), `pinit_plt.json`, `pinit_substr_out.txt`, `plugin_analysis.md` §3.3 cmd table, `ollvm_unflatten.md`, `plugin_init_analysis.md`.

---

## 0. 10-line summary

1. **1,303 VM units** in segment[9] (`0x65c000..0x719b00`), each = 16×4KB stack probes → full spill (x0–x30, q0–q31, nzcv, **continuation x16/x17 saved at `[sp+0xf8/0x108]`**) → `mov x0,sp` (frame) + `adr x1,#opcode-table` + `ldr x2,[ctx-global]` (blob size) + `mov x3,#resume-offset` → `bl 0x6ef4a4/0x6ef7bc` (dispatch#1; w4=1 adds the VVMP pre-pass) → `b` its group's **unrolled if-chain yield switch**. 156 units are the accept-loop (`0x6de164..0x6ee578`, 3 groups), 1,141 the thread-body (`0x65c120..0x6c9360`, 6 groups); +6 scan artifacts.
2. **9 tag-table/ctx-global groups** (table below): every group's 32-byte opcode table @`[x1-0x30]` is a **verified permutation of 0x00..0x1f** — it permutes the 31 wrapper-frame slots in dispatch#1's gather/scatter, it is *not* the handler index. Per group: `x2` = `[ctx-global]` = encrypted **command-blob size** (1,900–59,181 B), `x3` = per-unit **resume offset** into that blob (0-based at each group's entry unit; monotone in the two 241-unit twin groups, Δ 0x42–0x52 ≈ 4–7 records/unit).
3. **Command blob = 11-byte records** starting at `x3`, grid `x3 + k·11`, bound `x2`. Record byte0 decrypts to the **opcode**: `dec = enc[cursor] ^ ((w4·cursor + w25) & 0xff)` (`madd w8,w4,x26,w25` + `eor`, w25 = seed byte @`[tag-4]`, w4 = mix enable inherited from the caller: 0 for `0x6ef7bc` continuation units, 1 for `0x6ef4a4` entry units). **Opcode 0x20 = skip/terminator** (`b.eq` past dispatch). Payload bytes 1..9 are SIMD-decrypted (ushll/mla/eor with the same affine mix) and packed into one 64-bit value (`bfi`/`orr lsl #32/#40/#48`), final `eor` with the 8-byte mask @`[tag-0x10]` + `csel` low-32 variant, then stored **opcode-indexed**: `str x9,[buf, dec0 lsl #3]`.
4. **Opcode→handler = computed-goto dispatch**: `ldrb w8,[table,dec0]` → `ldr target,[work-area, idx lsl #3]` → **`br x8`** (~70 `br x8/x10` chain endpoints + 5 `blr x9` calls in `0x6f0850..0x6fb010`). The handler table (~60 entries) is built in the evaluator prologue (`0x6f00a4..0x6f0654`) from **field-decrypt code stubs** (0x6f081c epilogue, 0x6f0850/0x6f08ac/0x6f0a08/0x6f0b38, 0x6f0c6c/0x6f0e28/0x6f134c/0x6f17d8/0x6f195c/0x6f1a24/0x6f1d14/0x6f2058, 0x6f6920, …0x6fafc0 — each stub entry sits immediately after a `br` terminator, i.e. a chain link); each stub decrypts the record's fields at cursor-relative offsets (+2,+3 / +5..+0xc per stub) with the same `madd+eor` mix, packs them, and chains (`br`) or returns (`epilogue 0x6f081c: mov w0,#1; restore; ret`). Supporting tables beside the stubs: 0x6fbcb0 = field offsets {4,5,0,8,0x10..0x38,-1}, 0x6fbc00 = mask qword {0x1d,0x1c,0,1}.
5. **Yield switches**: each group has its own unrolled if-chain (`mov x9,#k; cmp x0,x9; b.eq`) over the parser return — case counts **15 / 15 / 30 / 84 / 84 / 84 / 30 / 78 / 24** (contiguous 1..N; case bodies = full restore + `mov sp,x17; br x16` trampoline, default = `brk #1`; one exception per accept switch: **case 0xa** = the driver-return yield — stores x14/x15 onto the new stack, restores everything, then `b 0x29cf14` directly back into the accept driver, 0x6e16ec..0x6e1788). The switch value is the evaluator's `w0=1` completion code; the real continuation lives in `[fp+0x108]` (x16) and `[fp+0xf8]` (new sp), which dispatch#1 fills from the evaluator's opcode-indexed buffer (`str x10,[x19,#0x108]` ← `buf[0x118]`, i.e. a record with dec0=0x23 carries the next continuation; the packed flag byte carries the next sp).
6. **Parsers**: `0x6ef4ac` (dispatch#1, 14 blocks/3 backedges) = gather (`buf[perm[i]] = frame[i]` for 31 slots) → flag-pack (frame q0-regions → buffer; bits 0x1f..0x1c of frame[0x100] → 4 bytes) → evaluator call → scatter (`frame[i] = buf[perm[i]]`) → mask/mix store to frame[0x100] → `ret`. `0x6ef7d4` (VVMP pre-pass, 236 blocks/65 backedges) = **validator**: tag `VVMPINT1` (0x31544E49504D5656; low-32 magic **0x504d5656** = 'VVMP') vs `[0x6fbe28]`, host-ELF check (`0x7f 'ELF'`, `e_phentsize==0x38`, phnum<0x101, PT_LOAD/RWX counting loops), second tag `VVMPBIT3`, then **0x38-byte descriptor records** checked field-by-field against globals `0x6fbe28/30/38/40/48` ({tag, ptr 0x71c000, count 3, ptr 0x721000, ptr 0x720000}) plus 33 bytes @record+0x28.
7. **Command semantics**: the 8-byte packed payload = a cmd id / field value from the `plugin_analysis.md` §3.3 table (cmd **0** activated, **3** isReady/heartbeat, **2,5,11** toggles/animation, **9** state-machine action — hottest accessor m3907×424, **101** char list, **201** = C2017 full snapshot, **202–227** queries/lists, **402,410** move(x,y), **409,431** skill-on-target, **404–406,418,419** items, **401,411–443** single-value actions, **-1** = C1791 26-field config sync). Handler stubs = per-cmd-type field extractors; the 0x38 descriptors = command schemas; the 33-byte @+0x28 check = field-blob validation.
8. **One accept-loop iteration** (reconstructed, §5): driver `0x29cddc` (indirect entry via veneer `0x29cdd8`) → `sub sp,#0x290` → tail-`b 0x6de164` → accept unit 0 (tag `0x715460`, x2=0x76c=1,900 B/172 records, **x3=0**): probes+spill → dispatch#1 (VVMP pre-pass validates host ELF+descriptors → gather/scatter → evaluator replays records 0..end, handlers chain/yield) → ret(1) → switch `0x6e104c` case → **yield**: restore all, `mov sp,x17; br x16` back into the driver → driver body `0x29cf04+`: `accept([0x654378])` via `0x2eabf8` → getsockopt check → buffer init `0x2fc170`×2 → `0x2f56fc` → conn-setup `0x2eb3d8` → `0x2e13c4` → **read-all `0x2eb4a8`** (8 recv sites) → strlen/parse (string `0x6278c0`) → cmd dispatch → **send-all `0x2eb9d4`/`0x2ebc0c`** (send 0x4000 chunks + poll 5 s) → next conn (fd==-1 → `0x2eb1f0` wait → re-accept).
9. **Twin groups**: groups 4 (`0x6ff038`/`[0x702ce0]`) and 5 (`0x702e18`/`[0x706ac0]`) are structurally identical — 241 units each, same x2=15,523 B, same monotone x3 sequence (0x0,0x52,0x94,0xd6,0x118,… Δ 0x42–0x52), 84-case switches (`0x676458`/`0x692484`), different opcode permutations + blobs — two parallel instances of the same command program (plausibly the request/response or two-connection bot-loop program). Group 6 (`0x706bf8`, 590 units, 59,181 B = 5,380 records) is the largest program; group 7 (accept, 38 units) is the accept-loop program itself.
10. **Remaining opaque/undecoded**: the exact opcode→stub map is runtime-built per group (static evidence gives the ~60-entry table *sources* and the 8 stub field-offset families, not the resolved map); w4's runtime value per unit (statically 0/1 from the veneer); why group-0 units 1–4 resume at +5/+9 non-11-aligned offsets (field-grid vs record-grid interleave); the 6 artifact units (`0x6ff808..0x70e78c`, `adr x1` targets outside seg9); `br x16` trampoline chaining order (dynamic).

---

## 1. Unit anatomy and census

Every segment[9] unit has the identical shape (example: service-thread body `0x65c000`, accept-loop body `0x6de164`):

```
sub sp,sp,#1,lsl#12 / str xzr,[sp]   ×16      ; 64KB stack probe
sub sp,sp,#0x320                                  ; frame
stp x0..x30,[sp] / str x30,[sp,#0xf0]            ; full GP spill
add x9,sp,#0x320; add x9,x9,#0x10,lsl#12; str x9,[sp,#0xf8]  ; saved-sp slot
mrs x9,nzcv; str x9,[sp,#0x100]                  ; nzcv slot
stp q0..q31,[sp,#0x110..0x2f0]                   ; full SIMD spill
mov x0,sp                                        ; x0 = context blob (frame)
adr x1,#<opcode-table>                           ; x1 = group opcode table
adrp x2,#P; ldr x2,[x2,#O]                       ; x2 = [ctx-global] = blob size
mov x3,#<off>; movk x3,#0,lsl#16                 ; x3 = resume offset (mono per group)
bl  0x6ef4a4   (w4=1: VVMP pre-pass + gather)    ; or 0x6ef7bc (w4=0: continuation)
b    <group switch>                              ; unrolled if-chain yield switch
```

Census (`dbg_ollvm3_out.txt` §1; scan of `adr x1,#tag` in `0x65c000..0x719b00` = 1,303 units, 15 groups of which 9 are full groups + 6 single artifacts):

| # | opcode table (x1) | ctx global (x2 src) | blob x2 (B) | ≈11B records | units | region | unit range | x3 range | monotone | bl 0x6ef4a4 / 0x6ef7bc | switch (cases) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 0x6fbfa0 | [0x6fc810] | 2,154 | 195 | 20 | THREAD | 0x65c120..0x65d894 | 0x0..0x84f | no | 3 / 17 | 0x65d8b0 (15) |
| 2 | 0x6fc948 | [0x6fd260] | 2,322 | 211 | 17 | THREAD | 0x65e340..0x65f700 | 0x0..0x83f | no | 3 / 14 | 0x65f71c (15) |
| 3 | 0x6fd398 | [0x6fef00] | 7,010 | 637 | 32 | THREAD | 0x6601ac..0x6627f0 | 0x0..0x1a97 | no | 3 / 29 | 0x66280c (30) |
| 4 | 0x6ff038 | [0x702ce0] | 15,523 | 1411 | 241 | THREAD | 0x663bfc..0x67643c | 0x0..0x3ca0 | **yes** (Δ0x42–0x52) | 1 / 240 | 0x676458 (84) |
| 5 | 0x702e18 | [0x706ac0] | 15,523 | 1411 | 241 | THREAD | 0x67fc28..0x692468 | 0x0..0x3ca0 | **yes** (Δ0x42–0x52) | 1 / 240 | 0x692484 (84) |
| 6 | 0x706bf8 | [0x715328] | 59,181 | 5380 | 590 | THREAD | 0x69bc54..0x6c9360 | 0x0..0xe67e | no | 3 / 587 | 0x6c937c (84) |
| 7 | **0x715460** | **[0x715bd0]** | **1,900** | **172** | **38** | **ACCEPT** | 0x6de284..0x6e1030 | 0x0..0x751 | no | 1 / 37 | **0x6e104c (30)** |
| 8 | 0x715d08 | [0x7185b8] | 10,410 | 946 | 92 | ACCEPT | 0x6e243c..0x6e9490 | 0x0..0x2852 | no | 3 / 89 | 0x6e94ac (78) |
| 9 | 0x7186f0 | [0x719580] | 3,727 | 338 | 26 | ACCEPT | 0x6ec69c..0x6ee578 | 0x0..0xe4b | no | 3 / 23 | 0x6ee594 (24) |

Artifacts (single units, `adr x1` targets outside seg9 / unmatched x2 pattern): 0x6ff808 (tag 0x7b4352), 0x6ffca0 (0x725e74), 0x6fffe0 (0x7a698d), 0x7033ec (0x773c9e), 0x705cec (0x77659e), 0x70e78c (0x798a2b).

Accept region = groups 7+8+9 = 38+92+26 = **156 units** ✓; thread region = groups 1–6 = **1,141 units** ✓ (matches `ollvm_unflatten.md` §0 #9 "400+ (scan cap) / 156").

Entry vs continuation: 3 units per group (1 in groups 4/5/7) `bl 0x6ef4a4` (w4=1 → VVMP pre-pass runs = fresh program entry); all others `bl 0x6ef7bc` (w4=0 → no pre-pass = continuation/resume units). Every group's first unit has **x3 = 0** (program start).

## 2. Command-blob structure (per group)

Each group's table region (`dbg_ollvm3_out.txt` §1, per group):

```
[x1-0x30 .. x1-0x11]  32-byte opcode table — VERIFIED permutation of 0x00..0x1f (all 9 groups)
[x1-0x10 .. x1-0x01]  16-byte header:
    [x1-0x10] = qword  — record-pack mask (final eor + csel in the payload pack)
    [x1-8]    = dword  — (spare)
    [x1-4]    = byte   — mix seed  (w25 in every madd)
    [x1-3]    = byte   — (spare; saved to [sp,#0xac] by the evaluator)
    [x1-2..x1-1] = 00 00
[x1 .. x1+x2)         encrypted command blob — x2 = [ctx-global] (blob size in bytes)
```

Blob examples (first 16 B): grp1 `e7 fd e4 fc 05 ab bd a7 c5 64 8b a7 08 fa 44 7f`; grp7 (accept) `2d 1d 95 bf ef 83 90 b3 1c 2b 0c 26 17 10 c8 8d`.

**Record format — 11 bytes** (evaluator loop `0x6f06c4..0x6f07ec`): grid `cursor = x3 + k·11`, bound `cursor < x2`:

| byte | meaning | decode |
|---|---|---|
| 0 | **opcode** | `dec = enc[cursor] ^ ((w4·cursor + w25) & 0xff)` — `madd w8,w4,x26,w25` + `ldrb w9,[x28,x26]` + `eor` + `and #0xff` (x28 = blob base = x1) |
| 1..9 | payload | SIMD decrypt of offsets +1..+9 with the same affine mix (`ldrb [x28,x26+N]`, `madd wR,w4,x26+N,w25`, `eor`, `ushll/mla` pack) → one 64-bit value via `bfi`/`orr lsl #32/#40/#48` |
| — | pack finish | `eor x9, x9, [x1-0x10 mask]`; `cmp w10,w11,uxtb; and x12,x9,#0xffffffff; csel x9,x9,x12,eq` → `str x9,[buf, dec0 lsl #3]` (**opcode-indexed result slot**) |

- **Opcode 0x20 = skip/terminator**: `cmp w9,#0x20; b.eq` past the dispatch (advance cursor only).
- `w4` = mix enable/key inherited from the caller: **0** for `0x6ef7bc` continuation units (constant seed XOR), **1** for `0x6ef4a4` entry units (position-dependent XOR). Stubs additionally reload w4 from their own counters (`mov w4,w19/w16/w13`, `mov w4,#1/#8/#0x10/#0x40`, sites `0x6f20bc..0x6fabe8`).
- Result slots: dec0 ∈ 0x00..0x1f → the 32 permutation opcodes; dec0 = **0x23** is special — dispatch#1 reads `buf[0x118]` (= slot 35) as the **next continuation** (`str x10,[x19,#0x108]` @0x6ef6dc) and the packed flag byte as the **next sp** (`str x8,[x19,#0xf8]` @0x6ef6e0) — records can carry the coroutine's next frame state.

## 3. Opcode→handler mapping

Three distinct "opcode" roles — do not conflate:

**(a) Permutation table (x1-0x30, 32 bytes)** — the gather/scatter permutation of the wrapper frame's 31 slots. dispatch#1 (`0x6ef590`): `tag=perm[i]; if tag<0x20: buf[tag]=frame[i]`; after the evaluator: `frame[i]=buf[perm[i]]` (`0x6ef68c`). All 9 tables are permutations of 0x00..0x1f, so gather+scatter is a **bijective slot shuffle with broadcast-by-opcode** (slots sharing an opcode receive the same packed value). Example grp1: opcode 0x00 sits at position 6 (frame slot 6 → buf[0]); opcode 0x1f at position 10.

**(b) Record opcode (dec0)** — selects the handler via the evaluator's computed-goto dispatch:
```
0x6f0804: add x9, sp, #0x2a0          ; work area (0x800 B, zeroed in prologue)
0x6f080c: ldrb w8, [x3, x8]           ; table[dec0] -> slot idx
0x6f0810: ldr  x8, [x9, x8, lsl #3]   ; work_area[idx] -> handler addr
0x6f0818: br  x8                      ; computed goto
```
The handler table (~60 entries) is built in the evaluator prologue (`0x6f00a4..0x6f0654` — ~60 `adrp/add` + `str` of handler addresses into sp slots / q-vectors). **All entries are code-stub chain links** (each entry address sits immediately after a `br x8/x10` terminator — the computed-goto chain):

| handler family | addresses | role |
|---|---|---|
| field-decrypt stubs | 0x6f0850, 0x6f08ac, 0x6f0a08, 0x6f0b38, **0x6f0c6c, 0x6f0e28, 0x6f134c, 0x6f17d8, 0x6f195c, 0x6f1a24, 0x6f1d14, 0x6f2058**, 0x6f6920, 0x6f16fc, 0x6f18b8, 0x6f24f0, 0x6f29e4, 0x6f3974, 0x6f3a40, 0x6f3b08, 0x6f3bd0, 0x6f3d0c, 0x6f3e14, 0x6f3fe4, 0x6f7780, 0x6f8458, 0x6fa484, 0x6fa9c0, 0x6fafdc, 0x6fb00c, +more in 0x6f2140..0x6fafc0 | decrypt record fields at cursor+N (N = +2,+3 / +5,+6,+7,+8,+9,+0xa,+0xb,+0xc per stub), pack 64-bit, chain (`br x8/x10`) or return |
| supporting tables | 0x6fbcb0 (field offsets {4,5,0,8,0x10..0x38,-1}), 0x6fbc00 (mask qword {0x1d,0x1c,0,1}) | consumed by stubs / dispatch#1 mask pack |
| epilogue | **0x6f081c** | `mov w0,#1; restore d8-d15/x19-x30; ret` — completion/yield point |

Stub terminator census (`dbg_ollvm3_out.txt` §4): **~70 `br x8/x10`** chain endpoints + **5 `blr x9`** calls in `0x6f0850..0x6fb010` — the handler graph is a computed-goto chain, not a call tree. 7 madd-dense windows (deeper mini-interpreters): 0x6f25b0, 0x6f2850, 0x6f41b0, 0x6f53f0, 0x6f58e0, 0x6f9ad0, 0x6fa650.

Canonical stub (0x6f0e28, full dump in `dbg_ollvm3_out.txt` §4):
```
add x8,x26,#5 / add x10,x26,#2 / add x12,x26,#6     ; field offsets
madd w11,w4,w8,w25 / ldrb w8,[x28,x8] / eor w8,w8,w11   ; dec = enc ^ mix
... (offsets +3,+7,+8,+9,+0xa,+0xb,+0xc) ...
bfi x10,x8,#8,#8 / orr x10,x10,x13,lsl#32 / orr x12,x10,x12,lsl#40  ; pack 64-bit
br x8 / br x10                                       ; chain to next handler
```

**(c) Yield-switch case k** — the unrolled if-chain over the parser return (case counts 15/15/30/84/84/84/30/78/24, contiguous 1..N). Case bodies = yield epilogue (restore q0–q31/nzcv/x0–x30 → `mov sp,x17; br x16`); default = `brk #1`. One structural exception: **case 0xa** of the accept switch (0x6e16ec) = the driver-return yield — it stores x14/x15 onto the new stack (`stp x14,x15,[x17,#-0x10]`), restores everything, and ends in a **direct `b 0x29cf14`** back into the accept driver (not `br x16`). The case value does **not** select distinct handler code — the distinct continuations are the `[fp+0x108]`/`[fp+0xf8]` frame-state the evaluator+dispatch#1 wrote (record-carried, §2). So "handler = case k / trampoline target" resolves to: **opcode dec0 → handler stub (field extract) → … → epilogue ret(1) → switch case → br x16 (or case 0xa → b driver) → next unit's resume offset**.

## 4. Parsers (dispatch#1 + VVMP pre-pass)

**dispatch#1 `0x6ef4ac`** (14 blocks, 3 backedges, 0 opaque — `ollvm_unflatten.md` §0 #10):
1. w4≠0 → `sub x0, 0x719598, [0x719598]` (= runtime base 0) → `bl 0x6ef7d0` (VVMP pre-pass with x1=tag table, x2=blob size, x3=resume offset).
2. Zero the 0x420 buffer; **gather** 31 slots by permutation (§3a); flag-pack: frame q0-regions [0x110..0x2f0] → buf [0x210..0x3f0], bits 0x1f..0x1c of frame[0x100] → 4 bytes [0x410..0x413].
3. `bl 0x6fb010` → veneer → **evaluator `0x6effcc`** (record loop §2/§3b) with (buf, tag table, blob size, resume offset).
4. **scatter** frame[i]=buf[perm[i]]; restore flag regions; pack final mask (`ushll`/`and #0xff`/`ushl` with mask q1 @0x6fbc00 = {0x1d,0x1c,0,1}; `sub w8,w0,#0x3e8; csinv w0,w8,wzr,gt`) → `str d0,[x19,#0x100]`; store continuation/sp (§2); `ret`.
5. `brk #1` @0x6ef7b8 = tag ≥ 0x20 panic guard. Veneers: `0x6ef7bc` (w4=0), `0x6ef7c4` (x3=0,w4=1), `0x6ef7d0` (→0x6ef7d4).

**VVMP validator `0x6ef7d4`** (236 blocks, 65 backedges, 22 opaque, 1 br — entry magic built by `mov x10,#0x5656; movk #0x504d/#0x4e49/#0x3154` = **"VVMPINT1"**):
- `[0x6fbe28] == 'VVMPINT1'` else re-init path (0x6efedc); count `[0x6fbe38]` ≠ 0 and ≤ 0x40; `[0x6fbe40]` 4-aligned.
- Host-ELF validation of x0 (runtime base 0): `b[0]==0x7f`, `b[1..3]=='ELF'`, `b[4]==2`, `ldrh[+0x36]==0x38` (e_phentsize=56), phnum<0x101, phdr-table bounds.
- Record loop (stride 0x38): `p_type==1` (PT_LOAD) checks, RWX-flag counters via `ccmp/ccmn/csinc` (the 22 opaque predicates), `ldar/stlr` atomics.
- Second tag **"VVMPBIT3"** (0x33544249504D5656) check; then per-record 5-field equality vs globals `0x6fbe28/30/38/40/48` = {'VVMPINT1', ptr 0x71c000, count 3, ptr 0x721000, ptr 0x720000} (0x6efb14..0x6efb64) + **33-byte** comparison @record+0x28 vs a reference buffer (0x6efb68..0x6efb88). Mismatch → fail paths 0x6efeac/0x6efe9c/0x6efeec.

So the 0x38-byte records (magic 0x504d5656 low half) are **command descriptors/schemas** validated before the 11-byte execution records run.

## 5. Reconstructed command-program flow — one accept-loop iteration

```
[bot/Java side]  C0882 cmd request (JSON: timestamp,sign,cmd,...)            (plugin_analysis §3.4)
      │  6444 socket
      ▼
accept-driver 0x29cddc  (indirect entry — veneer 0x29cdd8 = `bl 0x29cddc`; no static callers)
      │  stp x29,x30… / sub sp,#0x290
      └─ 0x29cdfc: b 0x6de164                     ← tail-jump into seg[9]
      ▼
ACCEPT UNIT 0 @0x6de164   (group 7: tag=0x715460, x2=[0x715bd0]=0x76c=1900B/172 recs, x3=0)
      │  16×4KB probes; spill x0–x30,q0–q31,nzcv; saved-sp [sp+0xf8], cont-slot [sp+0x108]
      │  mov x0,sp; adr x1,#0x715460; ldr x2,[#0x715bd0]; mov x3,#0
      └─ bl 0x6ef4a4                              (entry unit → w4=1 → pre-pass runs)
      ▼
dispatch#1 0x6ef4ac
      │  ├─ bl 0x6ef7d0  VVMP pre-pass: validate host ELF phdrs + 'VVMPINT1'/'VVMPBIT3'
      │  │               descriptor records (0x38B, 5 fields vs 0x6fbe28..48, 33B @+0x28)
      │  ├─ zero 0x420 buf; GATHER frame slots by perm (buf[perm[i]]=frame[i], i<31)
      │  ├─ flag-pack (q0-regions + bits 0x1f..0x1c → [0x410..0x413])
      │  ├─ bl 0x6fb010→0x6effcc  EVALUATOR:
      │  │     for cursor=0; cursor<1900; cursor+=11:
      │  │       dec0 = enc[cursor] ^ ((1·cursor + 0x11) & 0xff)      ; w25=[tag-4]=0x11
      │  │       dec0==0x20 → skip; else payload[1..9] → 64-bit (mask eor+csel)
      │  │       buf[dec0] = packed;  handler = work[table[dec0]];  br handler
      │  │       handler stubs: decrypt fields +2..+0xc → chain (br) / ret(1)
      │  │       (a dec0=0x23 record carries the next continuation → buf[0x118])
      │  ├─ SCATTER frame[i]=buf[perm[i]]; final mask → frame[0x100]
      │  └─ frame[0x108]=buf[0x118] (next cont), frame[0xf8]=buf[flagbyte] (next sp); ret(1)
      ▼
wrapper switch 0x6e104c   (30-case unrolled if-chain; case value = ret code 1..30)
      │  cases → YIELD epilogue: restore q0–q31/nzcv/x0–x30
      ├─ case 0xa (0x6e16ec): stash x14/x15 on new stack, restore, b 0x29cf14
      └─ else mov sp,x17; br x16                   ← trampoline to saved continuation
      ▼
driver continuation 0x29cf04+  (same 0x29cddc frame, x29-based slots; case 0xa lands 0x29cf14)
      │  0x29cf64: x0=[0x654378] (listener struct) → bl 0x2eabf8   ACCEPT + malloc(0x20) conn rec
      │  fd==-1 → 0x29cf4c: bl 0x2eb1f0 (wait) → re-accept
      │  getsockopt(fd,1,0x11) check; bl 0x2fc170 ×2 (buffer init); bl 0x2f56fc ([0x6543b0])
      │  bl 0x2eb3d8 (conn-setup/fcntl); bl 0x2e13c4 (conn-init)
      │  bl 0x2eb4a8  READ-ALL (8 recv sites 0x2eb664..0x2eb9b4; result<1 → idle path 0x29d0a8)
      │  strlen/parse: string @0x6278c0, tagged-union csel (inline vs ptr), buffer arith
      │  cmd dispatch → seg[9] handler chain / direct handler (JSON: cmd/timestamp/sign/status)
      │  bl 0x2eb9d4 / 0x2ebc0c  SEND-ALL (send 0x4000 chunks; poll 5s timeout; __errno retry)
      └─ next connection / loop (accept driver re-entered per conn; units 1..37 resume the
         accept program at x3 = 0x41d..0x751 through the same 0x6e104c switch)
```

The 38 accept units = one 172-record command program replayed from 38 resume checkpoints (unit 0 at x3=0 runs the whole program; units 1–37 resume mid-program after a yield). Groups 8/9 (92+26 units, 946/338 records, 78/24-case switches) are the two deeper accept-side programs (per-connection processing + response serialization, by size and position).

## 6. Command semantics (opcode payload → cmd table)

The 8-byte packed payload carries a cmd id / field value; handler stubs are per-cmd-type field extractors. Mapping to `plugin_analysis.md` §3.3 (C0755 accessor → cmd):

| cmd | payload/fields | handler expectation |
|---|---|---|
| 0 / 3 | C1801 {} | 0-field: activated / isReady-heartbeat ack |
| 2,5,6,8,10,11,403,415 | C1779{toggle} / C1788{anim} | 1-byte bool field (toggle/animation) |
| 1,7,210,222 | C1807{mode} / C1777{party} / C1799{skillID} | small-int field set |
| **9** | C1794{action} | state-machine action id — hottest (m3907×424); likely the group-6 mega-program's core record |
| 101, 201–227 | C1801/C1800/C1789/C1806/C1809/C1793 | list/object queries; cmd 201 = C2017 full snapshot → the **widest** payload (many 8-byte fields → multi-record or 33-byte @+0x28 blob) |
| 402,410 | C1781{x,y} | 2-field move(x,y) |
| 409,431 | C1786{skillID,targetKey} | 2-field skill-on-target |
| 404–406,418,419,444 | items (key/id+amount) | 2–3 field item ops |
| 401,411–443 | single-int actions | 1-field |
| -1 | C1791 26-field config | largest record set (config sync; m3895/m3933) |

The 0x38-byte descriptor records (§4) = the command **schemas** the VVMP validator checks before execution; the 33-byte @+0x28 check validates the per-command field blob.

## 7. Remaining opaque / open items

1. **Resolved opcode→stub map** is runtime-built per group (the ~60-entry table sources are static; the `table[dec0]→idx→work_area` indirection resolves at evaluation time). Static evidence gives the 8 stub field-offset families + data-blob sources, not the final map.
2. **w4 runtime value** per unit: statically 0 (0x6ef7bc continuations) / 1 (0x6ef4a4 entries); stubs reload w4 from their own counters (`mov w4,w19/w16/w13`, `#1/#8/#0x10/#0x40`).
3. **Group-0 units 1–4** resume at x3 = 0x77c/0x781/0x78a/0x78f (Δ5/Δ9 — not 11-aligned) while later units use a 0x38-stride grid (0x11d→0x155→0x180): two interleaved grids (field-grid vs VVMP-record-grid) — the exact pairing is dynamic.
4. **Twin groups 4/5** (241 units each, identical x2/x3/stride, 84-case switches, different permutations+blobs): two parallel instances of the same program — likely request-side / response-side or two connection contexts; needs dynamic confirmation.
5. **6 artifact units** (0x6ff808..0x70e78c) with `adr x1` targets outside seg9 (0x725e74..0x7b4352) and `bl` targets 0x67dcdc/0xf850f0/0x3b84168 — scan false-positives or a 10th marginal group; unresolved.
6. **Trampoline order** (`br x16` chaining across units) is dynamic; static gives the resume-offset graph only.
7. The evaluator's **first dispatch variant** (`0x6f06a8..0x6f06c0`: `ldrb w8,[x3,dec0]; ldr x8,[x10,idx lsl#3]; br x8`) uses a second (x3,x10) table pair — a second dispatch context inside the same function; not fully resolved.

## 8. Files

- `seg9_vm_analysis.md` (this file) · `dbg_ollvm3.py` + `dbg_ollvm3_out.txt` (census/tables/dumps)
- probes: `dbg_ollvm_probe.py` … `dbg_ollvm_probe8.py` (+ `_out.txt` for probe/2/5/6/7/8)
- prior: `ollvm_unflatten.md` (CFA de-flattening, 22/22 states) · `plugin_init_analysis.md` (init/server-start) · `plugin_analysis.md` §3.3 (cmd table)
- data: `pinit_cache.pkl` · `pinit_plt.json` (208 stubs) · `pinit_substr_out.txt` (296 strings) · `decrypted/libplugin64.so`