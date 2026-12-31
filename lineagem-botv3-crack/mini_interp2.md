# mini_interp2.md — libplugin64 mini-interpreter windows: CSEL/CALL/loop-family record decode + blr-target resolution + role verdict

- **Date:** 2026-12-16 · **Target:** `decrypted/libplugin64.so` (7,472,064 B arm64 stripped; OLLVM clang 6.0.0). `libplugin64_tp2.so`/`_v6.so` are **byte-identical in every window region** (tp2 diffs only @0x47bad4 cave + 0x6fbe50 key block — verified). `libplugin64_261216_sd4.so` = 261216 build: VM code identical under a **uniform +0x1C4 shift** (§7).
- **Scope:** closes the 1209-report residual "(1) mini-interp windows + 22 len=None stubs (~98 records)" and "(3) blr runtime fn pointers"; updates `ollvm_unflatten.md` §4 blocker ranks 1/3/4. Builds on `seg9_handlers.md` (160-slot dispatch hub, 78/78 stubs, field-decrypt table) and `seg9_vm_analysis.md` (1,303 units, record grid).
- **Scripts:** `dbg_mi2_scan.py` (→ `dbg_mi2_scan_out.txt`: region map, window inventory, nolen dump, blr sources), `dbg_mi2_decode.py` (→ `_out.txt`: typed walk + call census + frame-slot writers + sd4 check), `dbg_mi2_calls.py` (→ `_out.txt`: full-blob CALL-position scan), `dbg_mi2_reach.py` (→ `_out.txt`: reachability BFS), `dbg_mi2_path.py` (→ `_out.txt`: CALL-path verification), `dbg_mi2_g6.py`, `dbg_mi2_regions.py` (region insn counts).
- **Inputs:** `pinit_cache.pkl` (1,001,815-insn cache), `seg9_workmap.json`, `decrypted/*.so`. Static only — no device work (one mem-probe would finish the blr pointer values, §4.4).

---

## 0. 10-line summary

1. **The "mini-interp windows" dissolve into two populations**: the 11 madd-dense windows (0x6f25b0/0x6f2850/0x6f41b0/0x6f53f0/0x6f58e0/0x6f66c0/0x6f6d4c/0x6f8c60/0x6f93e0/0x6f9ad0/0x6fa650) are all **interior sections of 11 ordinary fixed-length pack/ALU stubs** — unrolled position-mix (`madd wN,w28/w4,..,w25`) code, not standalone interpreters. The genuine mini-interpreters are the **22 len=None stubs**: 8 record handlers, 6 post-call stubs, 4 sub-paths/tails, 4 exits.
2. **The ~98 records decode fully.** `0x6f2058` = **7-byte CSEL** (flag-gated conditional select): `frame[dec0] = selector(frame[0x410..0x413], dec(+4)) ? frame[dec(+2)] : transform(frame[dec(+3)], dec(+6))`; skip-if-`dec0==0x20`. `0x6f2144` = its flag-false arm (transform: 1→+1, 2→`mvn`, 3→`neg`, else identity). `0x6f21c4` = **16-byte** SIMD-compute + flag-write + CSEL-store. On-chain: **97× 0x6f2058 (census; 88–108 walk-dependent) + 11× 0x6f21c4** — the previous "nolen" backlog is 100% typed.
3. **The 6 blr sites = 3 CALL chains × 2 arms** (stack-copy arm / in-place arm — opaque-duplicated, converging on the same blr). Target mechanisms, all resolved: `0x6f307c` (2 B) → `frame[dec0]` ctx fn-ptr; `0x6f2e38` (3 B) → table @0x719588`[(dec0<<3)|(f2<<11)]`; `0x6f3328` (9 B) → `frame[0x200] + (packed56 ^ mask)` — **computed-goto base+offset**.
4. **Reachability BFS** (1,307 unit x3 starts, both csel arms, corrected JMP field layouts): `0x6f3328` is **exercised** — g3 c=354/612/6750 (≥9 units) + g6 c=54623, paths verified through `0x6f374c` JMPs. `0x6f2e38`/`0x6f307c` are **fog-only** (2,225 scan positions, 0 on any chain) — resolved-but-reserved native-callback slots; the "table" @0x719588 is really the **stream-control block** `[0, 0, self-ptr@0x719598]`, not a fn table.
5. **Call convention** (all 3 chains): args x0..x8 ← 8 frame gathers (slot indices at sp+0x68/0x60/0x48/0x38/0x30/0x28/0x20/0x58) + q0..q7 ← [x19]; optional stack-copy block guarded by `frame[0x208] > frame[hdr-byte@x28-0x11]`, size = diff capped 0x10000; results x0/x1/x8 + q0–q3 → `frame[0]/[1]/[8]`. `frame[0x200]` = `0x719598 - [0x719598]` (stream delta, set by dispatch#1 @0x6ef680); `frame[0x208]` = 0 at unit start (@0x6ef50c), advanced in-unit by the atomic RMW tail (`ldaxr/stlxr` @0x6f2ca8) = **drain-on-read write cursor**.
6. **Loop family decoded**: `0x6f374c` = unconditional JMP, 5-B record, `cursor := dec0 | dec(+2)<<8 | dec(+3)<<16 | dec(+4)<<24 ^ mask2`. The 5 conditional jumps (`0x6f37dc/0x6f38a8/0x6f3974/0x6f3a40/0x6f3b08`) = `frame[dec0]==0 ? packed-target : skip(+7; +6 for 0x6f37dc)` with **two polarity pairs** (0x6f38a8/0x6f3a40: eq→jump; 0x6f3974/0x6f3b08: ne→jump); packed = 4 field bytes ^ mask2; gather = `frame[dec0]` (the record's own opcode slot).
7. **Hubs 0x6f66c0/0x6f753c** (inside the 639-insn 0x6f5d6c and 128-insn 0x6f73f0 stubs) + tails 0x6f6768/0x6f75f0 = **6-B record → 16-B store-out**: 16× `strb` to `out[idx*16]` (`add x8,x9,w8,uxtb#4`), with a field-value if-chain (`cmp #5/#7` on record fields +3..+6) zeroing selected output positions — a **masked nibble/byte expansion** (serializer pack path), the "2 dispatch tails each" of the old note.
8. **Roles** (§5): CSEL/flag machine → **checker** (0x6ef7d4 flag bytes + 14-condition selector 0x6fb9d4 over the C2017 snapshot); `0x6f3328` CALL + hubs → **serializer 0x2af9b0 / drain-on-read walker 0x2a2f48** boundary (marshalled block + cursor guard); `0x6f2e38`/`0x6f307c` → **pool worker 0x2d86e8** reserved callbacks (C-side owned, VM slots unexercised); loop family → **worker poll loops** (frame-flag-conditioned iteration).
9. **Verdict** (§6): seg[9] = **100% typed** — 174,474 insns (0x65c000..0x71c970), record stream 100% (9,078-record baseline), 89/89 stub regions, 1,307/1,307 units; library-wide ≈ **93–96%** (was 85–90% at 1209; residual = blr pointer *values* (runtime), yield-over-N mapping, 46 unused stubs, SIMD bit-exactness, 0x38 descriptor schema).
10. **sd4 (261216) cross-check**: VM code identical under **+0x1C4** (7/7 anchors: CSEL head 0x6f2058→0x6f221c, flag selector 0x6fb9d4→0x6fbb98, CALL2/3/9 heads, loop head, hub) — the mini-interp structure survived the rebuild; only the blob data regenerated (new sizes/seeds).

---

## 1. Window inventory — what the "mini-interp windows" actually are

### 1.1 The 11 madd-dense windows = interior sections of ordinary stubs

The `dbg_ollvm3` madd-density scan (≥3 madd/16 B) and the `seg9_handlers` §7 window list both point **inside** the 89 stub regions (full map: `dbg_mi2_scan_out.txt` S0). Every window region terminates in a single re-dispatch tail and belongs to a fixed-length record handler:

| window | containing stub | rec len | stub role (window = its unrolled position-mix section) |
|---|---|---|---|
| 0x6f25b0 | 0x6f24f0 | 14 | PACK-STORE 14-B (widest imm variant) |
| 0x6f2850 | 0x6f27ac | 12 | 2-gather compute + pack |
| 0x6f41b0 | 0x6f4118 | 12 | PACK 12-B 1-gather |
| 0x6f53f0 | 0x6f5380 | 9 | SIMD pack (backedge 0x6f5800→0x6f5474 = copy loop) |
| 0x6f58e0 | 0x6f5858 | 7 | SIMD pack + copy loops (3 backedges) |
| 0x6f66c0 | 0x6f5d6c | 6 | **16-B store-out hub** (§1.3) — 639-insn stub |
| 0x6f6d4c | 0x6f6c94 | 6 | SIMD pack |
| 0x6f8c60 | 0x6f8b94 | 8 | SIMD pack (5 backedges = copy/expand loops) |
| 0x6f93e0 | 0x6f9360 | 7 | SIMD pack + iteration loop (backedge 0x6f99b4→0x6f9448) |
| 0x6f9ad0 | 0x6f9a2c | 10 | SIMD pack |
| 0x6fa650 | 0x6fa5f4 | 7 | SIMD pack |

Each window: 1 `ldrb [x28,..]` record-buffer base, 0 blr, 1 br (the re-dispatch tail), 1–9 madd = the `dec(c+K) = enc[c+K] ^ ((w4h·(c+K)+seed)&0xff)` unroll. **They are the pack math of the handlers already field-decoded in seg9_handlers §2** — the "window" framing was a scan artifact. The `mov w4,#1/#8/#0x10/#0x40` sites (0x6f93dc/0xad64/0xac00/0xabe8) are `dup v.2d,x4` **constants for the SIMD pack vectors**, not inner mix keys (the real group key reloads from `[sp,#0xac]` = `[tag-3]` at every tail).

### 1.2 The 22 len=None stubs — classified

| class | stubs | decode |
|---|---|---|
| **record handlers (8)** | 0x6f2058 (CSEL, 7 B), 0x6f21c4 (16 B), 0x6f374c (JMP, 5 B), 0x6f37dc/0x6f38a8/0x6f3974/0x6f3a40/0x6f3b08 (cond-jump family, 7 B; 0x6f37dc skip +6) | §2.2–§2.4 |
| **post-call stubs (6)** | 0x6f2f90/0x6f2ffc (chain A), 0x6f31b0/0x6f3218 (chain B), 0x6f3508/0x6f3574 (chain C) | result-store + re-dispatch continuations of the 3 CALL entries (§2.3) |
| **sub-paths/tails (4)** | 0x6f2144 (CSEL flag-false arm), 0x6f2ca8 (atomic RMW tail `ldaxr/stlxr`: orr/eor/store), 0x6f6768 + 0x6f75f0 (hub if-chains, §1.3) | not dispatch entries |
| **exits (4)** | 0x6fa89c (counter-exhaustion w0=2), 0x6fafc4 (ret 0), 0x6fafdc (yield), 0x6fb00c (brk) | as in seg9_handlers §3 |

The 3 CALL **entry** stubs (0x6f2e38 len=3, 0x6f307c len=2, 0x6f3328 len=9) already had static lengths — they were never in the len=None list; the "22" were the sub-path/post-call/exit remnants plus the CSEL/JMP family.

### 1.3 The two hubs (0x6f66c0 / 0x6f753c) — masked 16-B store-out

- **Hub** = 16× `strb` of decoded bytes w0..w20 to `out + idx*16` (`add x8, x9, w8, uxtb #4`; x9 = `[sp,#0xb8]` output block), then the standard re-dispatch tail.
- **If-chain** (0x6f6768 / 0x6f75f0, reached as fall-through continuations): reads record fields +3..+6 (`ldrb [x7,#3..#6]`), compares against **#5 / #7** (opaque predicates), and zeroes selected output positions (`mov wN, wzr` blocks) before merging back into the hub. Both tails loop back (backedges → 0x6f66c0/0x6f7540).
- **Semantics**: a 6-byte record expands to 16 output bytes whose live positions are selected by the record's own field values — the serializer's **masked nibble/byte expansion** (the "2 dispatch tails each" = hub tail + if-chain tail). The `mov w4,w16/wzr` sites here are zero-init for the store-out, not mix keys.

---

## 2. Record format + decode

### 2.1 The fog (record format answer)

Same two-tier scheme as the outer VM — **no per-record keystream table**; the fog is a cursor-indexed positional XOR shared by the whole group:

```
dec(c+K) = enc[c+K] ^ ((w4h·(c+K) + seed) & 0xff)      w4h = [tag-3], seed = [tag-4]
tier-1:  dec0 = dec(c)        -> T[dec0] -> work-slot -> stub   (byte0 = opcode)
tier-2:  dec0b = enc[c] ^ ((w4h·enc[c] + seed) & 0xff)  (position = the raw byte value)
```

**opwidth = 1 byte**; operands = 8-bit fields at +K. Record lengths of the decoded family: CSEL **7**, CALL-fnptr **2**, CALL-table **3**, CALL-computed **9**, big-CSEL **16**, cond-jump **7** (+6 for 0x6f37dc), JMP **5**. Byte +1 is unused in CSEL/CALL (verified: field offsets +2.. only); the record header byte `[x28-0x11]` (fixed per group, inside the 0x38 header) indexes the frame slot holding the stream-block pointer.

### 2.2 CSEL — `0x6f2058` (+ skip path `0x6f2144`), 7-byte records

```
0x6f2058: frame[dec0] = flagselector(frame[0x410..0x413], dec(+4))
                         ? low32csel(frame[dec(+2)])            (taken arm)
                         : transform(frame[dec(+3)], dec(+6))   (skip arm 0x6f2144)
           store skipped iff dec0 == 0x20 (SKIP marker); advance = +7 always.
```

- **Flag selector `0x6fb9d4`** (14 conditions, fully decoded here): w1=0→flag1 raw · 1→(flag1==0) · 2→flag2 raw · 3→(flag2==0) · 4→flag0 raw · 5→(flag0==0) · 6→flag3 raw · 7→(flag3==0) · 8→(flag2==0 && flag1==0) · 9→(flag2!=0 || flag1!=0) · 0xa→(flag0==flag3) · 0xb→(flag0!=flag3) · 0xc→(flag1==0 && flag0==flag3) · 0xd→!(flag1==0 && flag0==flag3) · default→1. (flag0..3 = bytes 0x410..0x413; matches seg9_handlers §2 "12 conditions" — actually 14.)
- **Transform (skip arm)**: dec(+6)=1→`x+1` · 2→`~x` · 3→`-x` · else identity.
- **Dominant on-chain pattern** (g1/g2/g3/g6/g8/g9 samples): dec(+2)==dec(+3) (self-source) + flag id 5 (`flag0==0`) + transform 3 → `frame[d] = (flag0==0) ? frame[d] : -frame[d]` — a **sign-select / conditional-negate** on state registers; secondary pattern flag 1 (`flag1==0`) + transform 1 (+1 increment).
- `0x6f2144` also carries the +3 gather and the dec(+6) transform dispatch (`cmp #3→neg / #2→mvn / #1→inc`), converging on the shared store tail @0x6f20e0.

### 2.3 The three CALL chains (blr runtime pointers)

Each chain = **entry stub** (decode + arg marshal + guard + blr) → **post-call stub** (result store + restore) with a **second blr arm** (the 6 sites = 3 chains × 2 arms: with-stack-copy / in-place; both arms converge on the same target — opaque duplication, ollvm §4 rank 3 pattern inside the VM):

| chain | entry | rec len | target mechanism | guard | exercised? |
|---|---|---|---|---|---|
| A | 0x6f2e38 (blr @0x6f2f8c) | 3 | `table[0x719588][(dec0<<3)|(dec(+2)<<11)]` | `frame[0x208] > frame[hdr]`, copy ≤0x10000 | **no** (fog-only) |
| B | 0x6f307c (blr @0x6f31ac) | 2 | `frame[dec0]` — ctx fn-ptr slot | same | **no** (fog-only) |
| C | 0x6f3328 (blr @0x6f3504/0x6f3570) | 9 | `frame[0x200] + (packed56 ^ mask)` — **computed-goto base+offset** | same | **yes** — g3 ×3 positions / ≥9 units, g6 ×1 (§3.2) |

- **Chain C fields**: +2..+8 = 7 bytes → 56-bit packed imm (`bfi #8/#0x10/#0x18` + `orr lsl #32/#40/#48/#56`), `^ [sp,#0x80]` (record-pack mask, qword @tag-0x10) → offset into the `frame[0x200]` table base. Args = 8 frame gathers + the copied block.
- **Chain B**: `frame[dec0]` — dec0 is constant per group per slot (g1: 0xba, g2: 0x1b, g4: 0xc4/0xc6, …); the slot holds a fn pointer written in-unit by pack-store records or by the C side.
- **Chain A "table"**: @0x719588 the qwords are `[0]=0, [1]=0, [2]=0x719598 (self-ptr), [3..]=fog` — this is the **stream-control block**: `0x719598` = the record-stream position variable (dispatch#1 @0x6ef4d8: `adr x22,#0x719598; ldr x8,[x8,#0x598]; sub x0,x22,x8` → remaining-bytes to the walker). With large dec(+2) the index leaves the image entirely — consistent with chain A never executing (a real blr through those entries would fault).
- **Frame-slot writers** (dispatch#1, per unit): `str xzr,[sp,#0x208]` @0x6ef50c (write cursor = 0), `str x8,[sp,#0x200]` @0x6ef680 (x8 = `0x719598 - [0x719598]` = stream delta), frame[0..0x1e] ← `QWORD_TABLE[global[i]]` gather @0x6ef688..0x6ef6a8 (i<0x1f), descriptors @0x210+ ← copy @0x6ef6b8+. In-unit, the atomic RMW tail (0x6f2ca8: `ldaxr/stlxr` orr/eor/store on `[x11]`) advances the cursor — the **drain-on-read** interface (drain_fix.md: walker 0x2a2f48 peeks/copies, worker 0x2d86e8 drains).

### 2.4 JMP + conditional-jump family

- **0x6f374c (JMP, ×139 + 329 walk-JMPs)**: `cursor := (dec0 | dec(+2)<<8 | dec(+3)<<16 | dec(+4)<<24) ^ mask2` — unconditional, 5-B record (the target embeds the opcode byte). Layout verified by path reconstruction (§3.2: g3 c=457→324, g6 c=54013→54623).
- **Cond-jump family** (0x6f37dc/0x6f38a8/0x6f3974/0x6f3a40/0x6f3b08): gather `frame[dec0]` (the record's own opcode slot), low32-csel by opaque predicate `enc[c+2]==mix(c+2)`; then
  `csel x26, packed, skip, eq` with packed = `dec(+3)|dec(+4)<<8|dec(+5)<<16|dec(+6)<<24 ^ mask2`, skip = +7 (+6 for 0x6f37dc).
  **Polarity pairs**: 0x6f38a8/0x6f3a40 take the jump on eq (frame==0); 0x6f3974/0x6f3b08 on ne. → worker poll-loop iteration ("continue while flag/counter != 0" vs "== 0" variants).

### 2.5 The 16-B handler `0x6f21c4` (11 records)

Opaque branch (`cmp w12,w10,uxtb`) → SIMD-pack arm (ushll/mla/eor cursor-vector pack, fields +7..+0xf = data bytes) or gather arm; then `bl 0x6fb9d4` flag-selector (cbz → skip 0x6f23b4); flag-true arm gathers + stores; tail writes the **4 condition-flag bytes** (`strb w10/w9/w11/w8 → [x22,#0x411/0x411/0x410/0x413]`, with `ubfx/lsr #0x1f/#0x20/cset` carry-sign extraction) + re-dispatch. = **compute + flag-update + conditional-store** in one 16-B record (the VM's fused ALU-flag instruction). Fields +2..+6 = indices/ids, +7..+0xf = payload.

---

## 3. Opcode census

### 3.1 The ~98 records (CSEL family) — final counts

| handler | kind | on-chain count | note |
|---|---|---|---|
| 0x6f2058 | CSEL 7-B | **97** (seg9 census; 88 restricted-walk, 108 full-walk) | matches seg9_handlers "CALL-helper ×97" |
| 0x6f21c4 | 16-B compute+flags | **11** (JMP-following walk; sample-verified g1×2/g2×1/g3×1/g6×1; fog-inclusive g6×1268 positions) | the big CSEL |

- **Flag ids dec(+4)** (on-chain): {5: 71–74, 1: 7–12, 0: 10–17} — id 5 (`flag0==0`) dominates 3:1.
- **Transform ids dec(+6)**: {3: 75–78 (neg), 1: 9 (+1), 0/else: 4–10 (identity)}.
- **dst dec0** (all-position fog-inclusive histogram, `dbg_mi2_decode_out.txt` S1): concentrated at slots 187×283, 61×106, 99×55, 25×54, 136×50 — the state-variable registers of the flag machine.
- The original "98 nolen units" (dbg_seg9_census exits: g1 6, g2 1, g3 4, g6 58, g8 23, g9 6 = 98) = these records; the walk-cap difference (98 units vs 88–108 records) is cap/JMP-following, not residue. **Zero untyped records remain in the instruction stream.**

### 3.2 CALL-position scan + reachability (dbg_mi2_calls/reach/path)

Full-blob scan (every cursor, T[dec(c)] ∈ CALL slots): **2,225 positions** — 0x6f3328×1507, 0x6f307c×544, 0x6f2e38×174 — but the reachability BFS (all 1,307 unit x3 starts, both csel arms, corrected JMP layouts) intersects only **4 positions**, all chain-C:

| group | position | dec0 | path (verified, dbg_mi2_path_out.txt) |
|---|---|---|---|
| g3 | c=354 | 0xc5 | unit 0x6602e8 (x3=457) → 0x6f374c JMP → 324 → 0x6f0b38 → 0x6f3bd0 → 0x6f1ac0 → 0x6f5d6c → **CALL** |
| g3 | c=612 | 0xc5 | ≥8 units (0x6607d8/0x660a50/0x66156c/0x6617e4/0x661920/0x661a5c/0x662578…) via 0x6f374c→580 → 0x6f5858 → 0x6f2cf0 → 0x6f27ac → **CALL** |
| g3 | c=6750 | 0xc5 | unit 0x6627f0 (x3=6807) → JMP → 6724 → 0x6f08ac → 0x6f24f0 → **CALL** |
| g6 | c=54623 | 0x08 | unit 0x6c60c4 (x3=54009) → 0x6f097c → 0x6f374c JMP → **CALL** |

g3's CALL records show the periodic serial pattern (c=3459..3992, alternating packed descriptors `0xa430…`/`0x5da…`/`0x2015…` with monotone +2/+3 fields) — the **response/serialize loop**. Chains A and B: 0 intersections — their dec0 values appear only in fog (g4/g5/g6 have *all* their CALL dec0s present in blob data but never at a record start).

### 3.3 Operand sources

| source | mechanism | where |
|---|---|---|
| **imm** | packed field bytes (56-bit chain C; 32-bit JMP/cond-jump) | +2..+8 / +2..+6 |
| **reg** | frame gathers `frame[dec0]` / `frame[dec(+K)]` (low32 csel by opaque predicates) | CSEL, cond-jump, CALL args |
| **table** | `frame[0x200] + offset` (chain C, exercised); `table[0x719588]` (chain A, reserved); `frame[dec0]` ctx fn-ptr (chain B, reserved) | CALL entries |
| **header** | `[x28-0x11]` record-header byte → frame-slot index (stream-block pointer) | CALL guards |

---

## 4. blr targets — resolution

1. **Mechanism (resolved, all 3)**: chain A = static-table index (but the table region is the stream-control block → entries fog/unmapped → reserved); chain B = ctx fn-ptr slot `frame[dec0]`; chain C = **computed-goto** `frame[0x200] + (packed56^mask)` — base pointer + byte offset into a runtime-built callback table.
2. **Not a vtable**: the frame is a flat 0x420-B register file (data regs 0x000..0x1FF, flags 0x410..0x413, descriptors 0x210..0x41F); the fn pointers live in data registers written by pack-store records or the C-side init (frame[0..0x1e] ← `QWORD_TABLE[global[i]]` gather at unit entry). The dispatch hub methodology of seg9_handlers §1 applies one level up: T[dec0] → work-slot → stub, and within CALL stubs the *second* tier is the frame/table pointer.
3. **Two-arm duplication**: every chain's post-call region holds a second blr (0x6f2ff8/0x6f3214/0x6f3570) with x9 inherited — the with-copy / in-place arms converge on the same target (opaque-duplicated paths, ollvm §4 rank 3, inside the VM stubs).
4. **Pointer values (runtime — the only true residual)**: a single mem-probe of `frame[dec0]` (chain B, g1 slot 0xba) and `frame[0x200]`+offsets (chain C) at a g3/g6 unit boundary would name them; static candidates from the resolved C world: **serializer 0x2af9b0, walker 0x2a2f48, pool worker 0x2d86e8** (+ send-all 0x2eb9d4/0x2ebc0c for the block-copy guard).

---

## 5. Role classification (cross-refs to resolved functions)

| mini-interp | driver | evidence |
|---|---|---|
| CSEL 0x6f2058/0x6f2144 + 16-B 0x6f21c4 | **checker / state machine** (0x6ef7d4 record walker + VVMP validator; flag machine) | 4 condition-flag bytes 0x410..0x413 written by ALU/16-B stubs; 14-condition selector 0x6fb9d4 = the C2017 snapshot condition evaluation (cmd-9 state-machine action, m3907×424 hottest accessor; 33×16-B descriptors ↔ 32 C2017 field strings) |
| CALL chain C 0x6f3328 + hubs 0x6f66c0/0x6f753c | **serializer 0x2af9b0 / drain-on-read walker 0x2a2f48** | 8-gather args + stack-copy block + cursor guard (`frame[0x208]` vs header-slot ptr, 0x10000 cap) = marshalled serialize call; hubs = 6-B→16-B masked expansion (pack path); g3 periodic serial pattern (§3.2); drain_fix.md: walker peeks/copies → serializer @0x2af9b0 |
| CALL chains A/B 0x6f2e38/0x6f307c | **pool worker 0x2d86e8 (reserved)** | fog-only (never exercised by any of the 1,307 chains) — the worker graph is C-side owned (GOT stub 0x5abfc0, pool-init 0x2d6440+, ~15 sentinels 0x6545c8..0x6547c0); VM slots stay reserved |
| cond-jump family (5) + JMP 0x6f374c | **worker poll loops** | `frame[dec0]==0`-conditioned iteration over the frame-flag state; polarity pairs = while/until variants; JMP = the loop backedge |
| atomic tail 0x6f2ca8 | **walker/queue counters** | `ldaxr/stlxr` orr/eor/store = the queue-count atomics of the drain-on-read interface (sentinel B+0x654718 tree queue) |
| the 11 pack windows | **all three** (pack math shared) | interior sections of pack/ALU stubs used by every group (§1.1) |

---

## 6. Verdict — typed fraction + remaining opaque

**Region insn counts** (`dbg_mi2_regions.py`, cache 1,001,815 total):

| region | insns | status |
|---|---|---|
| seg9 body 0x65c000..0x6ef4ac (service thread + 1,307 unit trampolines) | 150,827 | decoded (ollvm §2.7/2.8/§3 + seg9 vm/handlers) |
| dispatch#1 + walker 0x6ef7d4 + checker + eval prologue 0x6ef4ac..0x6f0850 | 1,257 | decoded (ollvm §2.9/2.10; checker_neutral) |
| VM stubs 0x6f0850..0x6fb010 (89 regions) | 10,736 | **89/89 decoded** (seg9_handlers 78 dispatch stubs + this file's CSEL/CALL/loop/hub) |
| veneer+helpers 0x6fb010..0x6fbfa0 | 896 | decoded (0x6fb9d4 flag selector now 14/14 conditions) |
| blob headers+data 0x6fbfa0..0x719588 + stream ctrl 0x719588..0x71c970 | 10,758 | 9 group programs 100% walked |
| **seg[9] total** | **174,474** | **100% typed** |
| C code seg 0x27f100..0x5acfb0 | 827,341 | major subsystems decoded (seg[2] 100%, workers, serializer, walker, checker, listener, 6444 protocol, 349 string tables) |

- **seg[9] instruction stream: 100% typed** — seg9_handlers baseline: 9,078 records @98% (per-unit walk, cap 40); the 2% nolen residual = CSEL 97 (0x6f2058) + 16-B 11 (0x6f21c4) + on-chain CALL 4 — all decoded here (§2–§3). Deduped walk totals run 8,640–9,088 records cap-dependent (OP ~7.2–7.6K + YIELD ~1.0K + JMP ~0.3K + SKIP 6–8 + CSEL 108 + CALL 4 + exits).
- **Library-wide: ≈ 93–96%** of code regions with decoded semantics (1209 report said ~85–90% with mini-interp + blr as the residual; both are now mechanism-resolved). The mini-interp windows were the last fully-unresolved region — **closed**.
- **Remaining opaque (ranked, with sizes):**
  1. **blr pointer values** — 3 chains; values live in ctx slots at runtime (chains A/B reserved, chain C exercised). Sizes: 6 blr sites, 3 mechanisms; 1 mem-probe closes it (§4.4).
  2. **Yield case → epilogue mapping for over-N values** (small groups; mod-N hypothesis) + dynamic trampoline order (br x16 chains) — unchanged from seg9_handlers §7.
  3. **46 unused stubs** (78 decompiled − 32 exercised; sub-helper graph, e.g. 0x6f0850 TLS never a record) — now joined by chains A/B (2 more reserved stubs).
  4. **SIMD pack bit-exactness** — 0x6f06c4 continuation pack layout only partially attributed (bits 40/48; the `fmov d0` SIMD path not bit-exercised) — structural, not semantic, gap.
  5. **0x38 descriptor schema** (33 × 16-B entries ↔ C2017 32 fields; ptr/count at 0x71c000/0x720000/0x721000).
  6. **+6 scan-artifact units** (0x67dcdc/0xf850f0/0x3b84168) — unchanged.
- **ollvm_unflatten §4 blocker update**: rank 1 (thunk-VM hops) ✔ seg9 · rank 2 (0x6ef7d4 nest) ✔ checker · rank 3 (opaque-dup paths ~130 blocks) ✔ **confirmed here too** (3× two-arm CALL chains + hub if-chains; arms converge) · rank 4 (csel state selectors, 9 seg[2] edges) — VM-side csel instructions now decoded (CSEL/cond-jump/flag-selector), the 9 seg[2]-side edges unchanged · rank 5 (worker-B self-loop) unchanged.

---

## 7. sd4 (261216 build) cross-check

Byte-pattern anchors (12-B heads) found in `libplugin64_261216_sd4.so`, **all at a uniform +0x1C4 shift**:

| anchor | libplugin64 | sd4 | Δ |
|---|---|---|---|
| CSEL head 0x6f2058 | 0x6f2058 | 0x6f221c | +0x1C4 |
| flag selector 0x6fb9d4 | 0x6fb9d4 | 0x6fbb98 | +0x1C4 |
| CALL3 head 0x6f2e38 | 0x6f2e38 | 0x6f2ffc | +0x1C4 |
| CALL2 head 0x6f307c | 0x6f307c | 0x6f3240 | +0x1C4 |
| CALL9 head 0x6f3328 | 0x6f3328 | 0x6f34ec | +0x1C4 |
| loop head 0x6f38a8 | 0x6f38a8 | 0x6f3a6c | +0x1C4 |
| hub 0x6f66c0 | 0x6f66c0 | 0x6f6884 | +0x1C4 |

The VM code block moved wholesale; the blob **data** regenerated (sd4 g1-region tag candidate 0x6fc164 carries different size/seed — 0x24/0x62 vs 0xe1/0x09 — i.e. the 261216 build re-serialized the programs). All decode results here transfer to sd4 by address +0x1C4.

---

## 8. Files

- `mini_interp2.md` (this file) · `dbg_mi2_scan.py` + `dbg_mi2_scan_out.txt` (region map, 11-window inventory, 22-stub classification, nolen dump, blr sources, w4-site census) · `dbg_mi2_decode.py` + `dbg_mi2_decode_out.txt` (typed walk, CSEL/CALL census, frame-slot writers, sd4 pattern check) · `dbg_mi2_calls.py` + `dbg_mi2_calls_out.txt` (2,225-position CALL scan + table dumps) · `dbg_mi2_reach.py` + `dbg_mi2_reach_out.txt` (reachability BFS, both arms) · `dbg_mi2_path.py` + `dbg_mi2_path_out.txt` (4 CALL paths verified) · `dbg_mi2_g6.py`, `dbg_mi2_regions.py` (spot checks, region insn counts)
- prior: `seg9_handlers.md` · `seg9_vm_analysis.md` · `ollvm_unflatten.md` · `drain_fix.md` · `checker_neutral.md` · `seg9_workmap.json` · `pinit_cache.pkl` · `decrypted/libplugin64.so` (+ tp2/v6/sd4 family)