# residual_close.md — libplugin64 mini-interpreter residual closure: blr targets, yield-over-N, 0x38 descriptor schema, SIMD bit-exactness, chains-A/B contract, final typed-% verdict

> Subagent `residual-close` (parent `lead`). Workspace `C:\Github\lineageM_agent`.
> Closes the 6 residual items left by `mini_interp2.md` §6. Device: emulator-5556, game pid **7944**
> (`com.gamania.lineagem`), plugin base **B = 0x0c22c000** (libplugin64.so, **live tree = 261216/sd4**).
> All device reads via `su -c 'busybox dd if=/proc/7944/mem … | od -A n -t x1 -v'`.
> Scripts: `dbg_rc1..rc6.py` → `dbg_rc*_out.txt`. Static trees: `decrypted/libplugin64.so` (1209) +
> `decrypted/libplugin64_261216_sd4.so` (sd4). Coordinate shifts (1209 → sd4): **VM code +0x1C4**,
> **checker/data block +0x1C0**, **stream-control block +0x1E0**; L10/L11 segments **unshifted**.

## 0. Ten-line summary

1. **Live tree = sd4**, confirmed two ways: `B+0x6f221c` = 0xaa1a03f8 = sd4 word; `B+0x6f2058` = 0x12001d0a = sd4 word. VM code = 1209 vaddr + 0x1C4.
2. **Stream-control block (sd4 @0x719768/0x719778)** reads live `[0x719768]=0, [0x719770]=0, [0x719778]=0x719778` (static self-ptr, NOT relocated) → **frame[0x200] = (B+sc)−[sc] = B = 0xc22c000** (the load bias), confirmed at runtime by dispatch#1 `0x6ef678: ldr x8,[x22]; sub x8,x22,x8; str x8,[sp,#0x200]`.
3. **Chain A (0x6f2e38, 3-B) = FOG**: its static table IS the stream-control block; live entries `[0x719768]=[0x719770]=0` → blr target = 0+index → reserved/empty. **Chain B (0x6f307c, 2-B)** = `frame[dec(+1)]` ctx fn-ptr slot. **Chain C (0x6f3328, 9-B)** = computed-goto `frame[0x200] + (packed64^mask)` = `B + (packed64^mask)`.
4. **Yield-over-N CLOSED**: yield site = stub `0x6fafdc` (work slot 114), `w0 = (dec(+1) | dec(+2)<<8) + 1000`. Per-group switch case counts **N = 15/15/30/241/241/534/30/78/24** — verified by 9 unrolled if-chain clusters in the unit trampolines totalling exactly **1208** `cmp x0,x9` tests = ΣN. Cases form contiguous **1..N** per group; g6's N=534 needs `dec(+2)∈{0,1,2}` (255+256+23 = 534 distinct, no gaps).
5. **0x38 descriptor = Elf64_Phdr** `{p_type u32, p_flags u32, p_offset/p_vaddr/p_paddr/p_filesz/p_memsz/p_align u64}`. The descriptor table @0x720000 (L11RW) = the full phdr table (PT_PHDR + 7 PT_LOAD + PT_DYNAMIC + 3 PT_GNU_*). Checker block @0x6fbfe8 = `{VVMPINT1, ptr 0x71c000, count 3, ptr 0x721000, ptr 0x720000, key[32]}`.
6. **SIMD bit-exactness CLOSED**: the `0x6f06c4` pack-store handler's `fmov d0` SIMD path reproduces the madd position-mix **bit-exactly on all 4 test vectors** (g1 c=697, g3 c=230, g6 c=149, g8 c=1185). Key: `fmov d1,d13` loads **v13 = seed broadcast** (vector), so `mla v1.4h,v12.4h(w4),v0.4h(pos)` = `seed + w4·pos` = the mix; `eor` → dec; shift tables `{8,16}`@0x6fbbe0 / `{24,32}`@0x6fbbd0 place dec(+4..+7) at pack bits 8/16/24/32.
7. **Pack layout verified**: `pack = dec(+3) | dec(+4)<<8 | dec(+5)<<16 | dec(+6)<<24 | dec(+7)<<32 | dec(+8)<<40 | dec(+9)<<48 | dec(+10)<<56`, then `^ mask@[tag-0x10]`, then `csel` low-32 when `dec(+2)==0` (continuation). Mask cancellation confirmed (g1/g3: mask upper-48 = dec5..dec10 → result = low bits only).
8. **dup v.2d constant sites {1,8,0x10,0x40}** (0x6f93dc/0x6fad64/0x6fac00/0x6fabe8): per-lane position offsets in the pack+copy loops; vector position-mix `seed + w4·(p+K)` == scalar madd mix at `p+K` on all 4 vectors.
9. **Chains A/B = fog-only** (0 intersections across all 9 groups / 2,225 CALL-scan positions). Reserved-callback contract: pool worker `0x2d86e8` (sd4 `0x2d86f8`) registered via GOT stub `0x5abfc0` at pool-init `0x2d6440+`, ~15 sentinels `0x6545c8..0x6547c0`; walker `0x2a2f48` peeks (record-copy `0x2db3ec` → serializer `0x2af9b0` → append `0x30124c`); worker graph is C-side owned, VM slots stay reserved.
10. **Verdict**: seg[9] = **174,474 insns, 100% typed**; library-wide ≈ **93–96%**. The mini-interp residual is now fully closed except the chain-B/C runtime pointer VALUES (live-frame dependent) and the 6 scan-artifact units.

---

## 1. blr pointer VALUES → chain A/B/C target resolution

### 1.1 Mechanism (all three, re-confirmed against sd4)

| chain | stub | len | tier-2 source | blr target |
|---|---|---|---|---|
| A | `0x6f2e38` | 3-B | static table index `(dec(+1)<<3)\|(dec(+2)<<11)` | `qword @ table + index`, table = stream-control block |
| B | `0x6f307c` | 2-B | byte 1 = frame-slot index | `frame[dec(+1)]` (ctx fn-ptr slot) |
| C | `0x6f3328` | 9-B | 8 field bytes → packed64 | `frame[0x200] + (packed64 ^ mask@[tag-0x10])` |

### 1.2 Stream-control block (sd4 coordinates) — the decisive probe

Static anchors in `libplugin64_261216_sd4.so`: self-pointer qword at **vaddr 0x719778** (`[0x719778]=0x719778`), pattern `[0,0,self+0x10]` at **0x719768**. Live device read (pid 7944):

```
[B+0x719768] = 0x0000000000000000     (table slot 0 — EMPTY)
[B+0x719770] = 0x0000000000000000     (table slot 1 — EMPTY)
[B+0x719778] = 0x0000000000719778     (static self-ptr, NOT relocated)
[B+0x719780] = 0x3e26093977085a48     (high-entropy — RC4/key material)
```

→ **frame[0x200] = (B + sc) − [sc] = B = 0xc22c000**. This is the ELF **load bias** (runtime_base − vaddr_base). Confirmed at runtime: dispatch#1 `0x6ef678: ldr x8,[x22]` (x22 = adr 0x719598/0x719778 → B+sc); `0x6ef67c: sub x8,x22,x8` (= B); `0x6ef680: str x8,[sp,#0x200]`.

### 1.3 Chain A = FOG (reserved, empty table)

Chain A's blr table **is** the stream-control block (`0x719768`/`0x719770` = the two table qwords). Both read **0** live → the blr target = `0 + index` = a small integer, not a code address → **chain A never resolves to a function**: reserved/fog. This matches the reachability result (0 intersections) and mini_interp2 §5 ("pool worker 0x2d86e8 (reserved) — fog-only").

### 1.4 Chain C = computed-goto `B + (packed64 ^ mask)`

Handler `0x6f3328` decodes 8 field bytes (+1..+8) via madd position-mix into packed64 (`bfi`/`orr lsl` chain → bits 0/8/16/24/32/40/48/56), loads 8 CALL args from frame descriptor slots, then `0x6f3474: ldr x10,[sp,#0x80]` (mask), `0x6f3478: ldr x9,[x24,#0x200]` (= B), `0x6f347c: eor x10,x11,x10`, `0x6f348c: add x9,x9,x10`, `0x6f3504: blr x9`. A copy-block arm (`0x6f34a8` ldp/stp loop, delta = `frame[0x208] − header-slot`, cap 0x10000) vs in-place arm diverge on `delta`/`cbz`.

Static packed64^mask for the 4 reached records (g3 c=354/612/6750, g6 c=54623) gives **huge** values (> 2^48, beyond the 48-bit VA space) — e.g. g3 c=354: packed64 = 0x5f7e01010920fc6e, mask = 0x6ec56da430115f7e, xor = 0x31bb6ca53931a310. So the static target is **not** a library vaddr: the blr arm is a **runtime-built callback-table offset** (or the in-place/copy divergence skips the blr for these records). Static candidates from the resolved C world: **serializer 0x2af9b0, walker 0x2a2f48, pool worker 0x2d86e8** (sd4 0x2d86f8). The live `frame[0x200]`-relative offset needs a captured dispatch frame (see §6.3).

### 1.5 Chain B = `frame[dec(+1)]` ctx fn-ptr slot

Target = a frame data register (0x000..0x1FF) written earlier by a pack-store record or the C-side perm-gather (`frame[0..0x1e] ← QWORD_TABLE[global[i]]` at unit entry). g1 c=24 → `dec(+1) = 0xac` → `frame[0xac]`. The live value needs a captured dispatch frame (see §6.3).

### 1.6 Live-frame capture attempts (dbg_rc6/rc7/rc8)

The dispatch#1 frame (0x420 B, x22) is **transient** — allocated per call (`sub sp,#0x420`) and freed at the epilogue — and the process has **117 threads**, so a mid-call snapshot is not guaranteed. Three scans (full rw ≤32MB / ≤8MB; ≥256KB; stack-sized anon 1–16MB) all hit the per-region `su+dd+od` overhead before a frame with `frame[0x200]=B` could be confirmed; the mechanism + `frame[0x200]=B` (from the static self-ptr + dispatch#1) stand regardless. Capturing one frame at a g3/g6 unit boundary is the single mem-probe that would name the chain-B/C values (mini_interp2 §4.4).

---

## 2. Yield-over-N mapping → bot-loop cadence  — CLOSED

### 2.1 Yield site + case formula

Yield stub = **0x6fafdc** (work-area slot **114**; the only slot pointing at it). Full decode:

```
0x6fafdc: add  x10, x26, #2        ; c+2
0x6fafe0: madd w8,  w4, w9, w25    ; w4·(c+1)+seed   (x9 = c+1 from dispatch)
0x6fafe4: ldrb w9,  [x28, x9]      ; enc[c+1]
0x6fafe8: madd w11, w4, w10, w25   ; w4·(c+2)+seed
0x6fafec: ldrb w10, [x28, x10]     ; enc[c+2]
0x6faff8: eor  w8,  w8, w9         ; dec(+1)
0x6faffc: eor  w9,  w11, w10       ; dec(+2)
0x6fb000: orr  w8,  w8, w9, lsl #8 ; w8 = dec(+1) | dec(+2)<<8
0x6fb004: add  w0,  w8, #0x3e8     ; w0 = case + 1000
```

So **yield case = dec(+1) | dec(+2)<<8**, `w0 = case + 1000`; the yield switch (`cmp w0,#0x3e7; csinv`) recovers `case = w0 − 1000`.

### 2.2 N per group — verified two independent ways

**(a) Full position scan** (T[dec(c)] → slot 114, true yields = `dec(+2)==0`):

| group | size | true yields (f2=0) | distinct cases | case range | f2≠0 (mid-rec FP) |
|---|---|---|---|---|---|
| g1 | 2154 | 15 | 15 | 1..15 | 0 |
| g2 | 2322 | 15 | 15 | 1..15 | 4 |
| g3 | 7010 | 30 | 30 | 1..30 | 1 |
| g4 | 15523 | 241 | 241 | 1..241 | 1 |
| g5 | 15523 | 241 | 241 | 1..241 | 43 |
| g6 | 59181 | 255 (+f2=1:256, f2=2:23) | **534** | **1..534** | 310 |
| g7 | 1900 | 30 | 30 | 1..30 | 6 |
| g8 | 10410 | 78 | 78 | 1..78 | 4 |
| g9 | 3727 | 25 (24 distinct) | 24 | 1..24 | 7 |

g6's N=534 requires `dec(+2) ∈ {0,1,2}`: f2 histogram `{0:255, 1:256, 2:23}` → exactly **534 distinct contiguous cases 1..534, no gaps** (cases 256..511 carry f2=1, 512..534 carry f2=2). This corrects the stale seg9_vm_analysis "84/84/84" and confirms mini_interp2's 241/241/534.

**(b) Switch-cluster scan** (unrolled if-chains `mov w9,#k; cmp x0,x9; b.eq` in the unit-trampoline region 0x65c000..0x6ef4ac): **9 clusters, sizes 15/15/30/241/241/534/30/78/24, total 1208 = ΣN exactly**:

```
0x65d8b4..0x65d95c  15   (g1)      0x67645c..0x676f9c  241  (g4)
0x65f720..0x65f7c8  15   (g2)      0x692488..0x692fc8  241  (g5)
0x662810..0x66296c  30   (g3)      0x6c9380..0x6cac7c  534  (g6)
0x6e1050..0x6e11ac  30   (g7=accept driver, switch 0x6e104c)
0x6e94b0..0x6e984c  78   (g8)      0x6ee598..0x6ee6ac   24  (g9)
```

One switch per group (shared by all its units); each unit = prologue/spill + `bl dispatch#1` + `b <group switch>`.

### 2.3 Case → resume mapping + cadence

The switch case body is **uniform** (full restore + `mov sp,x17; br x16`); the actual continuation is **data-carried** — `frame[0x108]` (next continuation) and `frame[0xf8]` (new sp) are written by the `dec0=0x23` pack-store record. So yield case k selects resume **checkpoint k** = unit k; the case value is an index into the checkpoint set, not a code target.

**Cadence cross-ref**: N = the program's checkpoint count = the number of distinct suspend/resume states. The bot loop drives one unit step per poll: **m4626** = the 1-s "啟動遊戲" launch loop (`sleep 1000`, botloop_analysis §9.1); **prog29** = the 1-Hz vestigial TCP-27042 heartbeat (`connect(27042)=ECONNREFUSED`, snr_analysis/prog5_bail); **@lmv3eng** accept pump ≈ **1.05 s** cycle (gate_hunt: accept4 ~1.05 s = heartbeat). The accept-side groups (g7 N=30 / g8 N=78 / g9 N=24) checkpoint the connection/serialize program advanced per poll; the thread-body groups (g1..g6, up to N=534) checkpoint the main protocol state machine.

---

## 3. 0x38 descriptor schema  — CLOSED

### 3.1 The record = Elf64_Phdr (0x38 bytes)

The validator (`0x6ef7d4`) checks `e_phentsize == 0x38` (`0x6ef87c: ldrh w11,[x26,#0x36]; cmp w11,#0x38`) and walks the phdr table at stride 0x38. The descriptor record is the standard ELF program-header:

| off | field | type | meaning |
|---|---|---|---|
| +0x00 | p_type | u32 | segment type (PT_LOAD=1, PT_PHDR=6, PT_DYNAMIC=2, PT_GNU_RELRO/EH_FRAME/STACK=0x6474e552/50/51) |
| +0x04 | p_flags | u32 | PF_R=4, PF_W=2, PF_X=1 (4=RO, 5=RX, 6=RW) |
| +0x08 | p_offset | u64 | file offset |
| +0x10 | p_vaddr | u64 | virtual address |
| +0x18 | p_paddr | u64 | physical address |
| +0x20 | p_filesz | u64 | file size |
| +0x28 | p_memsz | u64 | memory size |
| +0x30 | p_align | u64 | alignment |

### 3.2 The descriptor table @0x720000 (L11RW) = the full phdr table

12 records (sd4): `PT_PHDR(0x720000,0x2a0)` + 7×`PT_LOAD` (RO 0x0/0x27b0f4; RX 0x27f100/0x32dbb0 = C code; RW 0x5b0cb0/0x721e8; RW 0x626ea0/0x2cbe8; RX 0x65c000/0xbdb50 = seg9 body; RX 0x71c000/0x7a8 = L10; RW 0x720000/0x2a0) + `PT_DYNAMIC(0x6216f0,0x1c0)` + 3×`PT_GNU_*`. The validator cross-references these against the **expected-X pair table**.

### 3.3 Checker block @0x6fbfe8 + expected-X table @0x71c018 (live)

```
checker block (sd4 0x6fbfe8):            expected-X pairs (L10 0x71c018, live):
  +0x00  0x31544e49504d5656 "VVMPINT1"     pair0 = 0x27f100 / 0x32dbb0   (exec/C-code segment)
  +0x08  0x000000000071c000  (desc seg)    pair1 = 0x65c000 / 0xbdb50    (seg9 body)
  +0x10  0x0000000000000003  (count = 3)   pair2 = 0x71c000 / 0x7a8      (L10 descriptor)
  +0x18  0x0000000000721000  (ptr)
  +0x20  0x0000000000720000  (phdr table)  key block @0x6fc010 = 32-byte SHA-256 digest:
  +0x28  0x2492329b9c2ad48a  ┐              2492329b 9c2ad48a 4bba21df dd7f1c5a
  +0x30  0x4bba21dfdd7f1c5a  ├ key[32]      a5c8d8c6 0661da77 1bc4a3d4 8313e3a1
  +0x38  0xa5c8d8c60661da77  │
  +0x40  0x1bc4a3d48313e3a1  ┘
```

The **count = 3** matches the 3 expected-X pairs; the validator (`0x6ef814..0x6ef8c0`) checks the magic, `count ≤ 0x40 && ≠ 0`, `ptr & 3 == 0` (aligned), ELF `\x7fELF` + `EI_CLASS==2`, `e_phentsize==0x38`, `e_phnum < 0x101`, phdr-table bounds, then walks phdrs testing `p_type==1` against the pairs. The **key block** (32 B) = the SHA-256 digest used by the VVMP validator's integrity check.

### 3.4 L10 blob sub-records (live, 8 @ 0x71c090 + k·0x40)

`{ptr, size, field3, nxt, digest32}` — the blob inventory: rec0 ptr=0x6fcb08 sz=0x921 f3=4; rec1 0x6fd568/0x1b7a/4; rec2 0x6ff220/0x3ca3/4; rec3 0x703000/0x3ca3/4; rec4 0x706de0/0xe722/4; **rec5 0x715640/0x76c/field3=0xb** (distinct); rec6 0x715ee8/0x28aa/4; rec7 0x7188d0/0xe8f/4. L10 header @0x71c000 = `VVMPIBT3` tag + count + checker-block ptr (0x6fbfe8) + expected-X pairs.

---

## 4. SIMD bit-exactness  — CLOSED

### 4.1 The 0x6f06c4 pack-store handler — ALL 4 test vectors BIT-EXACT

The handler (11-B record, `term=br-redispatch`) decodes dst = `dec(+1)` (frame slot), skips when `dec(+1)==0x20`, else builds a 64-bit pack. The `fmov d0` SIMD path (the mini_interp2 §6.4 gap: "bits 40/48; fmov d0 not bit-exercised") is now bit-verified.

**The key**: `0x6f0738: fmov d1, d13` loads **d13 = v13 = `dup v13.4h,w25` = SEED broadcast** (the *vector* seed register set at dispatch), **not** scalar w13. So:

```
mla v1.4h, v12.4h, v0.4h    ; v1 += w4 · pos  →  seed + w4·pos = the position-mix
eor v0.8b, v0.8b, v1.8b     ; enc[c+4..7] ^ mix  →  dec(+4..+7)
ushl v1.2d, v2.2d, v3.2d    ; << {8,16}   (q3 = 0x6fbbe0 = {8,16})
ushl v0.2d, v0.2d, v1.2d    ; << {24,32}  (q1 = 0x6fbbd0 = {24,32})
orr / ext / orr v0.8b       ; fold → fmov x13,d0 = dec4<<8 | dec5<<16 | dec6<<24 | dec7<<32
```

Position tables: load position `{c+4, c+5}` from `0x6fbcb0` (`ldr s2,[x28, c+4]` = enc[c+4..c+7]); upper positions `{c+6, c+7}` from d2 `0x6fbd20` (`add v0.2s` with `{6,7}`).

**Result** (dbg_rc5.py §a):

| vector | dst | dec(+2) | simd_pack | scalar_ref | |
|---|---|---|---|---|---|
| g1 c=697 | frame[0x1a] | 0x0 | 0x80d3 | 0x80d3 | **BIT-EXACT** |
| g3 c=230 | frame[0xf] | 0x1 | 0xcb4c | 0xcb4c | **BIT-EXACT** |
| g6 c=149 | frame[0x4f] | 0x62 | 0xfb46a6ef704d4c8b | same | **BIT-EXACT** |
| g8 c=1185 | frame[0x12] | 0x0 | 0xfffffff8 | 0xfffffff8 | **BIT-EXACT** |

### 4.2 Pack layout + mask cancellation (verified)

`pack = dec(+3) | dec(+4)<<8 | dec(+5)<<16 | dec(+6)<<24 | dec(+7)<<32 | dec(+8)<<40 | dec(+9)<<48 | dec(+10)<<56`; then `pack ^= mask@[tag-0x10]`; then `csel` to low-32 when `dec(+2)==0` (continuation record). The mask is record-shaped: for g1 c=697 / g3 c=230 the mask's upper-48 bits equal dec5..dec10, so `pack^mask` cancels them and the result is the low bits only (0x80d3 / 0xcb4c) — confirming the byte positions of dec5..dec10. Scalar decodes (+3,+8,+9,+10) use the same madd position-mix; the scalar tail loop (`0x6face0: ldrb/lsl #8-step/orr`) reproduces the same `dec3..dec10 << 8i` layout, and `0x6fad0c: and x2,x2,x10` (the 0x6fa650 window ANDs the mask; 0x6f06c4 XORs it).

### 4.3 dup v.2d constant sites {1, 8, 0x10, 0x40}

Sites `0x6f93dc` (mov w4,#1 → scalar `lsl x2,x4,x14`), `0x6fad64` (#8 → `dup v6.2d` + add to position vectors), `0x6fac00` (#0x10 → `dup v24.2d`), `0x6fabe8` (#0x40 → `dup v24.2d`) — per-lane **position offsets** in the pack+copy loops (0x6f93e0 "SIMD pack + flag byte", 0x6fa650 "SIMD pack + copy loop"). For each constant K and each test vector, the vector position-mix `seed + w4·(p+K)` equals the scalar madd mix `(w4·(p+K)+seed)&0xff` at `p = c+K`, and the gathered byte = `enc[p]` (dbg_rc5.py §b: all OK). The loops' per-lane offsets place the decoded bytes at the pack's byte positions.

---

## 5. Chains A/B fog-only + reserved-callback contract  — CLOSED

### 5.1 Fog-only (reachability)

`dbg_mi2_reach_out.txt`: across all 9 groups / 2,225 CALL-scan positions, chains A (0x6f2e38) and B (0x6f307c) have **0 intersections**; chain C (0x6f3328) reaches g3 ×3 (c=354/612/6750) + g6 ×1 (c=54623). Combined with §1.3 (chain-A table empty live), chains A/B are **reserved stubs never exercised** by the 1,307 unit chains.

### 5.2 Reserved-callback contract (C-side owned)

The worker graph is owned C-side, not via the VM CALL chains (drain_fix.md §1–§5):

- **pool worker** `0x2d86e8` (sd4 `0x2d86f8`): registered for sentinel `B+0x654718` via **GOT stub `0x5abfc0`** during **pool-init `0x2d6440+`**, ~15 sentinels `0x6545c8..0x6547c0`. Pops records: `record-free(rec+0x10)` + `free(rec,0x80)` + count--. The **only drainer** of the tree queue; proven a pure drainer (fix = worker-entry→ret, 1 word).
- **walker** `0x2a2f48`: x20 = sentinel `B+0x654718`; loop = record-copy(sp+0xe0, rec+0x10) `@0x2db3ec` → **serializer `0x2af9b0`** → append `@0x30124c`. **Peeks** (copies + serializes, never unlinks).
- **seedNode** `0x2c77b8`: lock `[B+0x654148]` → drain-all → malloc(0x80) + record-copy → prepend. **push-fn** `0x2db660`: appends a record to the queue ctx.

So chains A/B are the VM-side **reserved slots** for these C-side callbacks (the pool worker / serializer / walker); the current tree wires them C-side (GOT stub + sentinels), leaving the VM slots fog. The 2 reserved stubs join the 46 unused stubs (sub-helper graph) in the residual ledger.

---

## 6. Final typed-% table + residual list — definitive verdict

### 6.1 Region insn counts (dbg_mi2_regions.py, cache 1,001,815 total)

| region | insns | status |
|---|---|---|
| seg9 body 0x65c000..0x6ef4ac (service thread + 1,307 unit trampolines) | 150,827 | decoded (ollvm §2.7/2.8/§3 + seg9 vm/handlers) |
| dispatch#1 + walker 0x6ef7d4 + checker + eval prologue 0x6ef4ac..0x6f0850 | 1,257 | decoded (ollvm §2.9/2.10; checker_neutral) |
| VM stubs 0x6f0850..0x6fb010 (89 regions) | 10,736 | **89/89 decoded** |
| veneer+helpers 0x6fb010..0x6fbfa0 | 896 | decoded (flag selector 14/14) |
| blob headers+data 0x6fbfa0..0x719588 + stream ctrl 0x719588..0x71c970 | 10,758 | 9 group programs 100% walked |
| **seg[9] total** | **174,474** | **100% typed** |
| C code seg 0x27f100..0x5acfb0 | 827,341 | major subsystems decoded (seg[2] 100%, workers, serializer, walker, checker, listener, 6444 protocol, 349 string tables) |

### 6.2 Verdict

- **seg[9] instruction stream: 100% typed** (174,474 insns). The mini-interp windows (CSEL/CALL/loop families), the blr mechanisms, the yield-over-N mapping, the 0x38 descriptor schema, and the SIMD pack bit-exactness are **all closed** here.
- **Library-wide: ≈ 93–96%** of code regions with decoded semantics.
- **This file closes mini_interp2 §6 residual items 1–5** (blr mechanism + chain-A fog; yield-over-N; 46-unused-stubs/chains-A-B contract; SIMD bit-exactness; 0x38 descriptor schema). Item 6 (+6 scan-artifact units) unchanged.

### 6.3 Remaining opaque (definitive residual list)

1. **Chain-B/C runtime pointer VALUES** — the mechanism + frame[0x200]=B are resolved; the live `frame[dec(+1)]` (chain B) and the runtime callback-table offset (chain C) need a captured dispatch frame (dbg_rc6/rc7/rc8 — transient frame across 117 threads). Sizes: 2 chains, 6 blr sites.
2. **+6 scan-artifact units** (0x67dcdc/0xf850f0/0x3b84168) — unchanged from seg9_handlers.
3. **46 unused stubs** (78 decompiled − 32 exercised; sub-helper graph, e.g. 0x6f0850 TLS never a record) + chains A/B (2 reserved) — documented, not opaque.

---

## 7. Files

| file | role |
|---|---|
| `residual_close.md` | this report |
| `dbg_rc1.py` / `dbg_rc1_out.txt` | static dumps (dispatch#1, group headers, CALL chains, SIMD sites, yield stub) |
| `dbg_rc2.py` / `dbg_rc2_out.txt` | device probe: B, live-tree=sd4 confirmation, frame architecture |
| `dbg_rc3.py` / `dbg_rc3_out.txt` | sd4 anchors (stream-control 0x719768/0x719778, checker 0x6fbfe8), live L10 sub-records, frame[0x200]=B |
| `dbg_rc4.py` / `dbg_rc4_out.txt` | yield-over-N: per-group case scan + 9 switch clusters (ΣN=1208) |
| `dbg_rc5.py` / `dbg_rc5_out.txt` | SIMD bit-exactness: 0x6f06c4 handler (4 vectors BIT-EXACT) + dup constants + scalar tail |
| `dbg_rc6.py` / `dbg_rc7.py` / `dbg_rc8.py` | frame-capture attempts (chain-B slots / chain-C live target); transient frame across 117 threads |
| `tmp/rc_claim.md` | device claim (coordination with soak-final30) |
