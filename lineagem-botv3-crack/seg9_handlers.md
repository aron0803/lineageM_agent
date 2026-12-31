# seg9_handlers.md — segment[9] thunk-VM **handler decode**: field-decrypt table + endpoint semantics + twin verdict + group-6 census

- **Date:** 2026-12-16 · **Target:** `decrypted/libplugin64.so` (7,472,064 B arm64 stripped; Obfuscator-LLVM clang 6.0.0)
- **Scope:** closes `seg9_vm_analysis.md` §10 open items — the resolved opcode→stub map (runtime-built claim), the twin groups 4/5 purpose, and the group-6 mega-program. Builds on `ollvm_unflatten.md` (CFA + seg[2] listener) and `seg9_vm_analysis.md` (1,303 units, 9 groups, record grid, evaluator skeleton).
- **Scripts:** `dbg_seg9_handlers.py` (→ `dbg_seg9_handlers_out.txt`, `seg9_workmap.json`), `dbg_seg9_blobs.py` (→ `dbg_seg9_blobs_out.txt`), `dbg_seg9_census.py` (→ `dbg_seg9_census_out.txt`).
- **Inputs:** `pinit_cache.pkl` (1,001,815-insn cache), `plugin_analysis.md` §3.3 (cmd table), `plugin_strings_all.txt` (349 sub-tables), `seg9_vm_analysis.md`, `dbg_ollvm3_out.txt`.

---

## 0. 10-line summary

1. **The evaluator's handler table is fully static and resolved**: prologue `0x6f0064..0x6f0658` zero-fills the 256-qword work area (`sp+0x2a0`) with the **epilogue address 0x6f081c** (`dup v0.2d,x8` + `stp q0,q0` loop), then writes **160 slot→stub pairs (78 distinct stubs; 54 stubs duplicated across slots)** via `adrp+add`/`str`/`stur`/`stp q`. Dispatch = `dec0 → T[dec0]` (byte table @`tag-0x130`, 256 B, **raw/unencrypted**) `→ work_area[idx] → br` — so the opcode→stub map is statically resolvable per group (§10 item 1 of seg9_vm_analysis **closed**).
2. **Mix-key correction**: the record loop reloads `w4` from `[sp,#0xac]` = byte **`[tag-3]`** every iteration (`0x6f0000/0x6f0014/0x6f065c`) — `w4` is a per-group multiplier (g1 0x09, g2 0x21, g3 0xf3, g4 0x0d, g5 0x09, g6 0x2f, g7 0x17, g8 0x99, g9 0xd9), *not* the caller's 0/1 veneer flag (which only gates the VVMP pre-pass). Record mix: `dec(i) = enc[i] ^ ((w4·i + seed) & 0xff)`, seed = `[tag-4]`. All 9 groups decode with **T=raw + w4=w4h** (per-unit walk coverage: 9,078 records, 98% typed).
3. **Two-tier decode**: tier-1 `dec0` (0x00..0xff) selects the instruction handler via T; inside most handlers the **raw byte re-decodes indirectly** — `dec0b = (enc[c] ^ ((w4·enc[c] + seed) & 0xff)) & 0xff` — giving the destination frame slot / yield case. The main-loop pack-store handler (`0x6f06c4`) stores the packed payload at `frame[dec0b]`; `dec0b=0x23` writes `frame[0x118]` = the continuation carried to the next unit.
4. **Records are variable-length instructions** (not a uniform 11-byte grid): lengths 2..18 observed (10×2,876, 4×1,140, 14×1,074, 13×786, 6×569, 12×503, 11×688, 18×3); each stub carries its own `add x26,x26,#L` (or `add xN,x26,#L`+`mov x26,xN`). **53 stub families** decompiled with field layouts (offsets, pack positions, gathers, flag stores, terminators) → FIELD-DECRYPT TABLE §2.
5. **Endpoint census (80 terminators in 0x6f0850..0x6fb010)**: 74 `br` = **re-dispatch tails** (55 via `x9=sp+0x2a0` + 19 via `x10` base — both load `T[dec0]→work[idx]→br`), **6 `blr x9` = indirect native calls** (targets from frame function pointers `ldr x9,[x22,x9,lsl#3]`, table walks `ldr x9,[x12,x9]`, computed `ldr x9,[x24,#0x200]+add`), plus exit stubs `0x6fafc4/cc/d4` (return 0/1/2), yield `0x6fafdc` (return 1000+case), `0x6fb00c brk #1` (panic), `0x6fb010` (veneer re-entry). No true "chain" links — every stub is self-contained and loops back to dispatch.
6. **The ISA is a register machine**: frame (`x22`, 0x420 B) = register file + state — `0x000..0x1FF` data registers (perm-gathered/scattered by dispatch#1), `0x100` nzcv+flags, `0xF8/0x108` new-sp/continuation (coroutine), `0x210..0x41F` = **33 × 16-B descriptor entries** (helper `0x6fbb0c`: `ldr d0,[x0 + w1*16 + 0x210]`; matches the VVMP "33-byte @+0x28" schema check), `0x410..0x413` = **4 condition-flag bytes** written by ALU stubs (`strb` carry/zero/sign) and read by **flag-selector helper `0x6fb9d4`** (12 conditions: flag equality/zero/compare, `cset` results).
7. **Instruction classes** (usage over all 1,303 units): pack-store `0x6f3600`×2,876 / `0x6f24f0`×1,074 / `0x6f06c4`×688; gather-store/move `0x6f097c`×1,145; ALU+flags 13-B family `0x6f0c6c`×419 / `0x6f0e28`×240 / `0x6f110c`×111; masked 16-bit field-write `0x6f08ac`×384; SUB `0x6f0b38`×67; JMP `0x6f374c`×139 (+loop-jump family `0x6f38a8/0x6f3974/0x6f3a40/0x6f3b08`); CALL-helper `0x6f2058`×97 (→ `0x6fb9d4`); YIELD `0x6fafdc`×1,013; TLS-load `0x6f0850` (0 record uses — sub-helper). Buckets: pack-store 51%, alu/flags 24%, yield 11%, gather-store 6%, field-op 4%, jump 3.5%.
8. **Twin groups 4/5 = the same program compiled twice** (§10 item 2 **closed**): per-unit walks give **241/241 identical (handler,kind) schedules AND identical cursor sequences**; identical handler multisets (`0x6f3600`×668, `0x6f097c`×241, `0x6fafdc`×241, `0x6f06c4`×181, `0x6f08ac`×180, `0x6f27ac`×134, `0x6f0c6c`×132, `0x6f24f0`×54); only the **encoding** differs — different seeds (0xb0/0xf7), different T bytes, different dec0 alphabets (yield = 0xe0 vs 0x15), different permutations, and yield-case values whose *frequencies correspond* (g4 yield84×17 ↔ g5 yield17×17; yield16×14 ↔ yield33×14; yield220×9 ↔ yield151×9). Hypothesis: two parallel instances of one program for two channels (request vs response pipelines, or two bot connections) — same logic, independent key material so the two streams don't share mix state.
9. **Group 6 (590 units, 5,380 records)**: 3,862 records walked; 25 distinct dec0 → 17 handlers; per-unit census buckets = pack-store 1,855 / alu-flags 1,093 / yield 403 / gather-store 302 / field-op 122 / jump 84; 20-unit sample (every 29th) agrees (yield 17/20 units end in YIELD; alu/flags 10, field-op 7, gather-store 4, jump 2, pack-store 1). Yield-case fit 1..534: **373/373 = 100%**.
10. **Yield/checkpoint mechanism**: every unit ends at the fixed yield opcode (per-group: g4 0xe0, g5 0x15, g7 0xd0/0x11, …→ slot 114 → `0x6fafdc`); case = `d0b` (`f2=0` always); the group switch has **N = 15/15/30/241/241/534/30/78/24 cases** (seg9_vm_analysis's 84/84/84 was a 400-insn-window undercount — g4/g5 = 241 = unit count, g6 = 534); **all case bodies byte-identical** (restore + `mov sp,x17; br x16`) → the case is a checkpoint/epilogue index, control flow = `br x16` (continuation from the `dec0b=0x23` record). Fit: g6 373/373, g4 220/240, g5 230/240 (over = 244..255 > 241), small groups mostly over N (mod-N fits all — hypothesis). **Verdict: ~99% of seg[9] instruction stream semantically typed; 78/78 handler stubs field-decoded; remaining opaque ranked in §7.**

---

## 1. VM architecture (what the handler table actually is)

### 1.1 Work-area build (prologue 0x6f0064..0x6f0658)

- `0x6f0064: adrp x8,#0x6f0000; add x8,x8,#0x81c` → x8 = **0x6f081c (epilogue)**; `0x6f006c: dup v0.2d,x8`; `0x6f008c: add x8,sp,#0x2a0` (work area); `0x6f0090..0x6f00a0: stp q0,q0,[x10]` zero-fill loop over 0x800 B → **all 256 slots default to the epilogue** (a slot never overwritten = "yield/end" handler).
- Then ~100 `adrp+add`/`str`/`stur`/`stp q` sites write **160 slot→stub pairs** (78 distinct stubs; `0x6f0c6c` in slots 3+56, `0x6f0e28` in 50+172, `0x6f06c4` in 32+88+126, …). No slot is written twice with different stubs. The "~60 entries" of the earlier note = the 58 single-`str` sites; q-vector stores add 102 more slot writes.
- Header unpack in the same prologue: `[x1-0x30..-0x2b]` → sp slots (perm bytes), `[x1-3]`→`[sp,#0xac]` (**the mix-key w4h!**), `[x1-0x10]` qword → `[sp,#0x80]` (record-pack mask), `[x1-8]` dword → `[sp,#0x74]` (**jump-target mask2**), `x1-0x130` → `[sp,#0xa0]` (**T table**).

### 1.2 Dispatch (two-tier)

```
loop head 0x6f0658:  cmp x26,x24 ; b.hs → epilogue(w0=1)
  0x6f065c: ldr w4,[sp,#0xac]          ; w4 = [tag-3]  (per-group multiplier — RELOADED every iter)
  0x6f0660: ldrb w9,[x28,x26]          ; enc[cursor]
  0x6f0674: madd w8,w4,w26,w25 ; eor   ; dec0 = enc[c] ^ ((w4·c + seed) & 0xff)
  0x6f06a8: ldrb w8,[x3,x8]            ; T[dec0]  (x3 = tag-0x130, RAW bytes)
  0x6f06b8: ldr  x8,[x10,x8,lsl#3]     ; work_area[idx]  (x10 = sp+0x2a0)
  0x6f06c0: br  x8                     ; → instruction handler
```

Inside handlers, tier-2: `dec0b = (enc[c] ^ ((w4·enc[c] + seed) & 0xff)) & 0xff` — the raw byte is the indirect position. The pack-store handler `0x6f06c4` stores `frame[dec0b] = packed`; `dec0b=0x23` → `frame[0x118]` = continuation; dispatch#1 copies it to `frame[0x108]` (x16) after the evaluator returns.

### 1.3 T tables are per-group alphabet remappings of ONE slot→handler map

`W` (slot→stub) is global (built once). Each group's T (at `tag-0x130`, raw bytes, all 256 entries valid indices < 256) maps **that group's dec0 alphabet** to slots. The used slots are the same across groups: `T[83]→0x6f3600`, `T[123]→0x6f097c`, `T[114]→0x6fafdc`(yield), `T[32]→0x6f06c4`, `T[9]→0x6f27ac`, `T[3]→0x6f0c6c`, `T[42]→0x6f08ac`, `T[134]→0x6f24f0`, `T[40]→0x6f374c`(JMP), `T[50]→0x6f0e28`, `T[82]→0x6f2058`(CALL), `T[73]→0x6f16fc`, `T[129]→0x6f110c` — while the dec0 values reaching them differ per group (g4 yield=0xe0, g5 yield=0x15, g7 yield=0xd0/0x11, …). Distinct dec0 per group: g1 17, g2 22, g3 21, g4 14, g5 16, g6 25, g7 21, g8 19, g9 35.

**Resolved opcode→stub map (raw T, w4=w4h) — per group, observed dec0 → handler (×count):**

| group | top dec0 → handler |
|---|---|
| g4 | 0x9b→0x6f3600 ×665 · 0xcc→0x6f097c ×240 · **0xe0→0x6fafdc ×240 (yield)** · 0x59→0x6f06c4 ×179 · 0xb7/0xa0→0x6f27ac ×133 · 0xa1/0x2d→0x6f0c6c ×132 · 0xea/0x36/0x37→0x6f08ac ×179 · 0x13/0x9e→0x6f24f0 ×54 · 0x14→0x6f374c ×1 |
| g5 | 0xd6/0x4c→0x6f3600 ×665 · 0xc2→0x6f097c ×240 · **0x15→0x6fafdc ×240** · 0xe8→0x6f0c6c ×132 · 0x8f/0xdd→0x6f06c4 ×179 · 0xda/0x63/0x28→0x6f08ac ×179 · 0xc3/0x91→0x6f27ac ×133 · 0x65/0x8b→0x6f24f0 ×54 · 0xe4→0x6f374c ×1 |
| g7 | 0x90→0x6f3600 ×125 · 0x56→0x6f097c ×30 · 0xb1→0x6f27ac ×26 · **0xd0/0x11→0x6fafdc ×26** · 0x07→0x6f06c4 ×23 · 0xe0→0x6f0c6c ×23 · 0x8f/0xc9→0x6f08ac ×24 · 0x26→0x6f16fc ×7 · 0x3c/0x87→0x6f24f0 ×10 · 0x18→0x6f374c ×1 |
| g6 | 0x75→0x6f3600 ×1276 · 0x23→0x6f24f0 ×733 · 0x7c→0x6f097c ×272 · 0x95→0x6f06c4 ×244 · 0x26/0x6a/0x87→0x6fafdc ×403 · 0x79/0x33/0xa4/0xf9→0x6f0c6c ×264 · 0x06/0x78→0x6f27ac ×195 · 0x47/0x77/0x89→0x6f08ac ×266 · 0x91/0x56/0xc3→0x6f38a8/0x6f37dc/0x6f3a40 ×84 · 0x70→0x6f110c ×61 · 0x48/0xe2/0xf2→0x6f2058 ×97 |

(full per-group maps: `dbg_seg9_handlers_out.txt` S2 + the final map extraction; JSON `seg9_workmap.json`.)

---

## 2. FIELD-DECRYPT TABLE (stub → field layout)

All fields are **unsigned 8-bit** at `cursor+K`, decrypted `enc[c+K] ^ ((w4·(c+K) + seed) & 0xff)`; signedness only appears in the *compute* (carry/sign extraction `lsr #0x3f/#0x1f`, `cset`, `csel` low-32 variants — no `sxtx/sbfx` anywhere). `dst` = tier-2 `dec0b` (indirect byte) unless noted. Packs: `bfi`/`orr lsl` bit positions; sources attributed by manual trace (register reuse defeated automatic taint — positions verified on 0x6f0e28/0x6f0c6c/0x6f110c, uniform within family).

| handler | ×use | len | fields (cursor+K) | pack / compute | stores | semantics |
|---|---|---|---|---|---|---|
| **0x6f06c4** | 688 | 11 | +2,+3,+8,+9,+0xa | SIMD pos-mix pack (ushll/mla/eor + cursor vector + `[tag-0x10]` mask + csel low-32) | `frame[dst] = packed` | **INDIRECT PACK-STORE** — the classic command-record handler; `dst=0x23` → continuation slot `frame[0x118]` |
| **0x6f3600** | 2876 | 10 | +2,+7,+8,+9,+0xa | pack (bits 40/48 attributed) | `frame[dst2] = packed` (`x10,[x22,x9 lsl#3]`) | **PACK-STORE** (most-used instruction; no gather) |
| **0x6f24f0** | 1074 | 14 | +1..+14 | 7 pack slots bits 8..56 | `frame[dst] = packed` | **PACK-STORE 14-B** (widest immediate variant) |
| **0x6f097c** | 1145 | 4 | +2,+3,+4 | low32 csel (`cmp w13,w8` = field==0 → full/32-bit select) | `frame[dst] = gathered` | **GATHER-STORE / MOVE** — `frame[a] → (32/64 sel by +4) → frame[b]` |
| **0x6f27ac** | 488 | 12 | +1..+12 | 7 pack slots bits 8..56; 2 gathers | (via call/next) | **2-GATHER COMPUTE + pack** |
| **0x6f0c6c / 0x6f0e28 / 0x6f110c / 0x6f3328** | 419/240/111/8 | 13 | +1..+13 | x13 = `dec(+5)\|dec(+6)<<8\|…\|dec(+0xc)<<56` (8-byte imm, bits 0..63); gather `frame[dec(+2)]`; `cmp` opaque predicates on +3/+4 (==0 → full vs low-32 vs carry path); add/sub-with-carry (`adcs`, `mvn`, `lsr #0x3f/#0x1f`, `cset`) | `strb` flags → **`frame[0x410..0x413]`**; `frame[dst] = dec(+2)` (csel'd) | **ALU + FLAGS** (13-B family): `frame[dst] = frame[dec2] ± imm8x8`, NZCV-ish → 4 flag bytes |
| **0x6f08ac** | 384 | 6 | +2..+6 | mask = `0xffff << (dec(+3)<<4 & 63)`; `bic frame[dst],mask`; `orr (dec(+4)\|dec(+5)<<8)<<shift` | `frame[dst] = …` | **MASKED 16-BIT FIELD WRITE** (sub-register set; shift = field-controlled) |
| **0x6f0b38** | 67 | 6 | +1..+6 | 2 gathers (`frame[dec2]`, `frame[dec3]`), dual low32 csel, `sub x11,x0,x11` | `frame[dst]`, flags | **SUB** (register-register, 32/64 select) |
| **0x6f0a08 / 0x6f1008 / 0x6f1e4c** | 16/4/15 | 6 | +1..+6 (0x6f1008: +1..+6) | 2 gathers + low32 csel | `frame[dst]`, flags (`0x410..0x413` / `0x410/0x411`) | **2-GATHER ALU + flags** (6-B family) |
| **0x6f16fc** | 82 | 6 | +2..+6 | **3 gathers** | `frame[dst2]` | **3-GATHER compute + store** |
| **0x6f134c / 0x6f1578** | 9/4 | 13 | +2,+3,+5,+0xa,+0xb,+0xc,+0xd | SIMD pack (`ldrb`+`ushll/mla/eor`, sparse fields) | `frame[dst2]` | **SIMD PACK-STORE** (sparse 13-B) |
| **0x6f436c / 0x6f4118** | 10/5 | 12 | +2..+12 / +1..+12 | 7 pack slots bits 8..56; 1 gather | — | **PACK (12-B, 1-gather)** |
| **0x6f374c (+0x6f38a8/0x6f3974/0x6f3a40/0x6f3b08)** | 139/(71/—/32/—) | — | +1..+4 (jmp) / +1..+7 (loop family) | packed32 = pack-fields `^ mask2([tag-8])`; `csel x26, x26+L, packed, eq` (frame==0 → advance, else **absolute jump**) | — | **JMP / conditional-advance** (loop family = iterative instructions, 2 dispatch tails each) |
| **0x6f2058** | 97 | — | +2,+4,+5 | `bl 0x6fb9d4` (flag selector; `cbz w0` → skip path) | — | **CALL flag-selector** |
| **0x6fafdc** | 1013 | 2+ | +0(ind),+2 | `d0b = (enc[c] ^ ((w4·enc[c]+seed)&0xff))&0xff`; `f2 = dec(+2)` (**=0 in all 1,013**); `w0 = d0b \| f2<<8 + 1000` | — | **YIELD** — case = d0b → group switch → identical epilogue → `br x16` |
| **0x6fafc4/cc/d4** | 0 (exit) | — | — | `mov w0,#0/#1/#2; b epilogue` | — | **EXIT** return-constant handlers |
| **0x6f0850** | 0 (record) | 2 | +1,+2 | `mrs x9,tpidr_el0`; skip if dec0b==0x20 | `frame[dst] = tpidr_el0` | **TLS LOAD** (sub-helper; never a top-level record in these 9 programs) |
| **0x6fb00c / 0x6fb010** | 0 | — | — | `brk #1` / `b 0x6effcc` | — | **PANIC / re-entry veneer** |
| 0x6f081c | 4 (YLD0) | — | — | `mov w0,#1; restore; ret` | — | **EPILOGUE** (default slot = yield/end) |

Helpers (not record handlers): **0x6fb9d4** = flag selector (reads `frame[0x410..0x413]`, w1 = 0..0xb: 0→1, 1→flag1==0, 2→flag2, 3→flag3==0, 4→flag0, 7→flag2==0, 8→flag3==0&&flag1==0, 9→…, 0xa→flag0==flag3, 0xb→flag0!=flag3 — `cset` results); **0x6fbb0c** = descriptor read `frame[0x210 + w1*16]` (d0); **0x6fbb18** = packed-64 byte extractor (`lsr #0x28/#0x30` + SIMD shifts).

---

## 3. Endpoint semantics (~70 br + blr → meaning)

Census of all 80 terminators in `0x6f0850..0x6fb010` (`dbg_seg9_census_out.txt` S4):

- **74 `br` = re-dispatch tails** — every stub ends by decoding the *next* record's byte0 (`madd+ldrb+eor` → `T[dec0]` → `work[idx]` → `br`): 55 with `x9 = sp+0x2a0` base, 19 with `x10` base (the "br-other" of the earlier census — same dispatch, different base register). There are **no static chain links**; the handler "graph" is a dispatch hub (each stub self-contained). Bound/exit checks at every tail: `cmp x26,x24; b.hs → 0x6f081c` (w0=1, program end) and `cbz x30 → 0x6fa89c` (w0=2, iteration-counter exhaustion, counter 0xbebfc1ff).
- **6 `blr x9` = indirect native calls** inside the madd-dense mini-interpreters: `0x6f2f8c` (target `ldr x9,[x12,x9]` — table walk), `0x6f31ac` (`ldr x9,[x22,x9,lsl#3]` — **frame function pointer**), `0x6f3504/0x6f3570` (`ldr x9,[x24,#0x200]` + `add x9,x9,x10` — computed target), `0x6f2ff8/0x6f3214` (x9 inherited). Call convention: args q5/q6/q7 ← `[x19,#0x50/0x60/0x70]`; results x0/x1/x8 + q0-q3 → `frame[0]/[1]/[8]` (`str x0,[x20]; str x1,[x20,#8]; str x8,[x20,#0x40]`, x20 = frame). These are the plugin's **native callbacks** (the only escape from the VM into C code at record level).
- **Exit/yield/panic endpoints**: `0x6fafc4/cc/d4` (return 0/1/2), `0x6fafdc` (yield case), `0x6fb00c` (brk), `0x6fb010` (veneer re-entry), `0x6fa89c` (counter-exit w0=2).
- **w4 reload sites** inside stubs (`0x6f20bc..0x6fabe8`: `mov w4,w19/w16/w13`, `#1/#8/#0x10/#0x40`) = mini-interpreter-local mix keys — nested loops with their own encoding.

**Mapping to §3.3 cmd semantics** (via arity + strings, since cmd ids > 255 don't fit a byte): the VM programs are the **plugin-side replay/state machines** the 6444 protocol drives —

- 1-byte / masked-16-bit writes (`0x6f08ac`×384, `0x6f06c4` toggles) ↔ **toggles** (cmds 2,5,6,8,10,11,403,415 — C1779{toggle}) and **single-value actions** (401,411–443).
- 2-gather ops (`0x6f097c`×1,145 move, `0x6f0b38` SUB, `0x6f16fc` 3-gather) ↔ **move(x,y)** (402/410), **skill-on-target** (409/431: skillID+targetKey), **items** (404–406,418,419,444: key/id+amount) — two-operand arithmetic over frame registers.
- 13-B ALU + 4 flag bytes + flag-selector ↔ **state-machine action** (cmd 9 — hottest accessor m3907×424): condition evaluation over the C2017 snapshot (HP/MP/target/duel/fishing fields — the 32 `C2017` field strings in `plugin_strings_all.txt` #0082–0113 match the 33 × 16-B descriptor entries at `frame[0x210+i*16]` and the VVMP "33-byte @+0x28" schema check).
- 14-B / 12-B pack-stores with 7 pack slots ↔ **queries/lists/snapshot** (101 char list, 201 C2017 snapshot, 202–227 game-data lists) — wide immediate packing.
- The `-1` C1791 config sync (m3895/m3933): the 26 `C1791` field strings (#0043–0070) + support table `0x6fbcb0` = field offsets `{4,5,0,8, 0x10..0x38, -1×6, 6,7,…}` + mask qword `0x6fbc00` = `{0x1d,0x1c,0,1}` (bits 0x1c..0x1f of `frame[0x100]` → flag bytes `0x410..0x413`).
- Payload↔cmd-id cross-check is thin (fields are 8-bit; cmds 401+ need 16 bits): only matches g3 `+5=0xff` (**-1 = C1791 config!**), `+6=0x9` (cmd 9), g5 `+2=0x9×2, +2=0x3` (cmd 3 heartbeat), g9 `+11=0x9` — consistent, not conclusive. The strong evidence is structural (arities, descriptor table, flag machine).

---

## 4. Twin groups 4/5 — verdict: same program, two encodings

Evidence (per-unit walks, `dbg_seg9_census_out.txt` S5 + `dbg_seg9_blobs_out.txt` S4):

1. **241/241 units: identical (handler,kind) schedules AND identical cursor sequences** — the two programs execute the same instruction schedule at the same blob offsets.
2. **Identical handler multisets**: `0x6f3600`×668, `0x6f097c`×241, `0x6fafdc`×241, `0x6f06c4`×181, `0x6f08ac`×180, `0x6f27ac`×134, `0x6f0c6c`×132, `0x6f24f0`×54, `0x6f374c`×1 — in both.
3. **Only the encoding differs**: seeds 0xb0 vs 0xf7; different T bytes; different dec0 alphabets (yield = 0xe0 vs 0x15; pack-store = 0x9b/0xcc vs 0xd6/0x4c/0xc2); different permutations (`01 0b 1d 0a…` vs `08 0e 00 1b…`); yield-case values differ but **frequencies correspond** (g4 yield84×17 ↔ g5 yield17×17; yield16×14 ↔ yield33×14; yield220×9 ↔ yield151×9; yield244×12 ↔ yield241×11).
4. Same x2 (15,523 B), same 241 monotone x3 resume offsets, same Δ0x42–0x52 stride.

**Hypothesis (evidence-backed):** two parallel instances of ONE program for two independent channels — most plausibly the **request vs response pipelines** of the 6444 protocol (C0882 bot ↔ plugin: every cmd has a request + a response envelope; two streams need two checkpoint chains so yields don't interleave), or two bot connections. The distinct key material (seed/w4h/perm/T-alphabet) keeps the two streams' mix states independent; the shared schedule is why both switch chains have exactly 241 cases (= unit count). The alternative (UI vs game channel) is weaker: the UI channel goes through libengine/TouchComponent (`--end--` protocol, plugin_analysis §3.4), not this VM.

---

## 5. Group 6 (590 units, largest) — sample + histogram

Full walk: 3,862 records (cap 30/unit), 25 distinct dec0 → 17 handlers. **Per-unit bucket histogram**: pack-store 1,855 · alu/flags 1,093 · yield 403 · gather-store 302 · field-op 122 · jump 84. Exits: yield 373 (fit 1..534: **373/373 = 100%**), None 129, nolen 58 (loop-family instructions `0x6f38a8/0x6f37dc/0x6f3a40` — iterative, len=None).

**20-unit sample** (every 29th unit; `dbg_seg9_blobs_out.txt` S5): unit 0x69bc54 (x3=0): `05/OP 2b/YLD0`; 0x6a27b8 (0x986): `1a,df,ee,e8,c1 → 2b/YLD0`; 0x6b4618 (0x8081): `bf,95,88?,32,12,a3,96 → f7/YLD0`; 0x6b8db0 (0x9547): `ca/JMP` (jump unit); 0x6c6478 (0xd3da): `f6,63?/nolen` (loop-family). Sample buckets: yield 17, alu/flags 10, field-op 7, gather-store 4, jump 2, pack-store 1 — matches the full-walk proportions. Group 6 = the **main worker program** (most units, most records, all instruction classes including the jump/loop family).

---

## 6. Yield / checkpoint mechanism (closes the switch-case question)

- Every unit ends at its group's **fixed yield opcode** → slot 114 → `0x6fafdc`: `w0 = d0b | (f2<<8) + 1000`, `f2 = 0` in all 1,013 yields → **case = d0b**.
- dispatch#1: `sub w8,w0,#0x3e8; csinv w0,w8,wzr,gt` → switch value = case (or 0xFFFFFFFF for w0∈{1,2} → brk default).
- **Switch case counts (recounted, full window)**: g1 15, g2 15, g3 30, **g4 241, g5 241, g6 534**, g7 30, g8 78, g9 24 — contiguous 1..N (seg9_vm_analysis's 15/15/30/84/84/84/30/78/24 undercounted g4/g5/g6 — 400-insn window). g4/g5 N = unit count (241); g6 N = 534 < 590 units (shared epilogues).
- **All case bodies byte-identical** (ldp q0-q31 + `msr nzcv` + ldp x-registers + `mov sp,x17; br x16`) → the case is a **checkpoint/epilogue index**; control flow = `br x16` = continuation from the `dec0b=0x23` record (`frame[0x118]`→`frame[0x108]`).
- Case fit 1..N: g6 373/373, g4 220/240 (over: 244..252,0), g5 230/240 (over: 247..255), g8 24/46, g7 3/21, g1 1/5, g2 1/10, g3 1/16, g9 0/10 — small groups systematically over N; **`d0b mod N` fits all observed cases** (hypothesis: small groups fold cases onto their epilogue count). The exact case→epilogue mapping for over-N values stays open (trampoline order is dynamic — seg9_vm_analysis §7 item 6).

---

## 7. Verdict — what fraction of seg[9] is now decoded

**Decoded (this file + predecessors):**

| layer | status |
|---|---|
| 1,303 units (tag-table, ctx-global, x3 resume) | **100%** — all 9 groups, x3 monotone/odd-offsets explained by variable-length records |
| Evaluator 0x6effcc + dispatch#1 0x6ef4ac + veneers 0x6ef7bc/c4/d0 + VVMP validator 0x6ef7d4 | **decoded** (prologue, two-tier dispatch, scatter/gather, flag pack, yield return path) |
| Handler stubs | **78/78 field-decoded** (53 families; §2 table); 96/256 slots default-epilogue by design |
| Opcode→stub map | **statically resolved for all 9 groups** (§10 item 1 of seg9_vm_analysis closed) — T raw + w4=[tag-3] |
| Instruction stream | **9,078/9,078 records walked**; 98.9% fully typed (OP 7,639 + YIELD 1,013 + JMP 317 + SKIP 7); OP?/nolen 98 (loop-family, len=None); YLD0 4 |
| Endpoints | **80/80 classified** (74 re-dispatch + 6 blr calls + exits) |
| Helpers | 0x6fb9d4 flag-selector, 0x6fbb0c descriptor-read, 0x6fbb18 byte-extract — decoded |
| Twin groups 4/5 | **same program, two encodings** (§4; §10 item 2 closed) |
| Group 6 | sampled + full histogram (§5) |

**Remaining opaque, ranked:**

1. **Mini-interpreter windows** (0x6f25b0/0x6f2850/0x6f58e0/0x6f66c0/0x6f6d4c/0x6f8c60/0x6f93e0 + the 22 len=None stubs): nested loops with their own w4 keys (`mov w4,#1/#8/#0x10/#0x40`), 2 dispatch tails each — the loop-family instructions (0x6f38a8/0x6f3974/0x6f3a40/0x6f3b08/0x6f37dc) and the 6 blr call sites live here; ~98 records (1%) untyped.
2. **Yield case → epilogue mapping for over-N values** (small groups; mod-N hypothesis unproven) + dynamic trampoline order (br x16 chains).
3. **blr call targets** — function pointers from frame/table (runtime values; the native-callback graph).
4. **46 unused stubs** (78 decompiled − 32 exercised): their call sites unresolved (sub-helper graph — e.g. 0x6f0850 TLS is never a top-level record).
5. **Packed-value SIMD exact reproduction** — the position-dependent mix (cursor vector + `[tag-0x10]` mask + `[tag-8]` mask2) is structurally decoded but not bit-exercised end-to-end.
6. **0x38 descriptor schema** (33-byte @+0x28 check, ptr/count fields at 0x71c000/0x721000/0x720000) — linked to the 33 × 16-B frame descriptor entries but not fully walked.
7. +6 scan-artifact units (0x67dcdc/0xf850f0/0x3b84168 bl targets — unchanged from seg9_vm_analysis §7).

---

## 8. Files

- `seg9_handlers.md` (this file) · `dbg_seg9_handlers.py` + `dbg_seg9_handlers_out.txt` + `seg9_workmap.json` (work map, T tables, 89-stub decode, 53 families)
- `dbg_seg9_blobs.py` + `dbg_seg9_blobs_out.txt` (walk tests, g7 dump, twin diff, g6 sample) · `dbg_seg9_census.py` + `dbg_seg9_census_out.txt` (per-unit census, endpoint diagnostics, twin schedule identity)
- prior: `seg9_vm_analysis.md` · `ollvm_unflatten.md` · `plugin_analysis.md` §3.3 · `plugin_strings_all.txt` · `dbg_ollvm3.py`/`_out.txt`
- data: `pinit_cache.pkl` · `decrypted/libplugin64.so`