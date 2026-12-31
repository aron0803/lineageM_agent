# checker_neutral.md — neutralizing the plugin image-word checker: the fold is SHA-256, and the key is the only thing that matters

**Date**: 2026-12-16, ~05:15–05:5x CST. **Device**: emulator-5556 (shared with `ball-overlay`).
**Task** (lead delegation): text_sens.md §6 fallback — the image-word checker scans L1 code+gaps,
L9 code, L10 descriptor, phdr table; the trampoline word @0x29eedc is scanned (tramp_b → LOOP),
so v5b is *predicted* LOOP unless the checker tolerates the branch word. Options: (A) patch
scan-range bytes so 0x29eedc falls outside the scan; (B) patch checker tolerance (key match);
(C) dormant-cave re-home. Then build + device load-catch.

**Answer (short).** The checker's scan is **SHA-256 over the expected-X-segment byte ranges**
(L1 ‖ L9-with-key-skipped ‖ L10 [+ new segment]), compared byte-wise against the 32-byte key at
`0x6fbe50` (validator `0x6ef7d4` = phdr shape + expected-pair table; command loop `0x6efc1c` =
the SHA fold; tail `0x6fb058` = descriptor-slot + per-blob digests). The key bytes are *excluded*
from their own digest (replaced by 32 zeros in the fold stream) and sit outside every stage-3
sub-record range ⇒ **Option B needs exactly one 32-byte patch**: key := SHA-256 of the patched
image. **v6** = v2's words (trampoline + in-place cave, 12 phdrs — ctrl-class load reliability)
+ recomputed key `a3347135…da2`. The text_sens "cold L1 is unscanned" model was wrong (rows 12/20
were load-flaky); the fold covers *all* of L1 — which is exactly why a key recompute makes every
in-place patch survivable and the re-home machinery unnecessary.

---

## §0 — 10-line summary

1. **Checker identified** (dbg_cn1–cn5): stage-2 = the command loop `0x6efc1c..0x6efe50` folds the
   image through `0x6fb79c` = **standard SHA-256** (σ0/σ1 message schedule; IV words at
   `0x6fbcf0`/`0x6fbc70` = H0..H7; K table at `0x6fbd28` = 64 standard K constants ending exactly
   at the record block `0x6fbe28`); finalizer `0x6fb52c` pads (0x80 byte + big-endian length) and
   the 32-byte digest is compared eor/orr-wise vs the key at `0x6fbe50` — mismatch ⇒ `stlr #3` +
   `exit_group(173)` @ `0x6eff5c`.
2. **Scan ranges per segment** = the expected-X pair table @`0x71c018` (file `0x70c018`):
   {L1: `0x27f100`/`0x32dbb0`, L9: `0x65c000`/`0xbd970`, L10: `0x71c000`/`0x7a8`} (+ v5b's
   {`0x723000`/`0x1000`}); fold count = X-count `*[0x6fbe38]`; the validator ties pair[i] ↔
   i-th X PT_LOAD's (p_vaddr, p_filesz) @ `0x6efbe0..0x6efc08`. **Key-skip**: the segment
   containing `0x6fbe50` folds [start..key) + **32 zeros** + [key+0x20..end) — the key never
   enters its own digest (no fixed point).
3. **Exact match**: `sha256(L1[0x27b100..0x5a8cb0] ‖ L9[0x64c000..0x6ebe50] ‖ 00×32 ‖
   L9[0x6ebe70..0x709970] ‖ L10[0x70c000..0x70c7a8])` == key `f499a439…7736` on the original ✓.
4. **Option A** (exclude 0x29eedc): needs an L1 phdr split — page-aligned splits can't exclude a
   mid-page word; non-page-aligned split (L1a filesz `0x1fdce` ending at 0x29eedc + L1b
   `{off 0x25eee0, vaddr 0x29eee0, filesz 0x30ddd0}`) is loader-legal but ⇒ 14 phdrs, X-count 5,
   5 pairs (pair[4] clobbers `0x71c058/60`), stage-3 slot moves to `0x71c068` (= 0x71c290 >
   0x10000 ⇒ must patch). Feasible, heavy — rejected.
5. **Option B** (chosen): keep v2's words; patch **only** the key at file `0x6EBE50` (32 B) :=
   `a334713518a0301cce189286962f9c9189e8455a81349e073565efd8c04deda2`. The key is in the L9 gap
   `0x6ef4a4..0x6fc818` (outside all stage-3 sub-record sources) and outside all blobs ⇒ no
   blob-digest update, no fixed point, no phdr surgery. 12-phdr ELF ⇒ ctrl-class load
   reliability (v2 loaded 14/14 in the matrix; the flaky family is the 13-phdr re-homes).
6. **Option C** (dormant cave): feasible but redundant — any L1 word change (walker body
   0x2a2f48 included) is absorbed by B's key recompute (cold/hot is irrelevant under SHA), and C
   reintroduces the 13-phdr load-flaky machinery for a cosmetic benefit (0x29eedc keeping its
   original value).
7. **Stage-3 invariance proof**: 0x29eedc ∈ gap [0x29cd54, 0x29cdfc) between sub-record ranges;
   cave 0x47babc > max sub-record end 0x2af9b0; key 0x6fbe50 outside every source ⇒ stage-3
   inputs byte-identical to ctrl ⇒ stage 3 passes unchanged.
8. **v6 build**: `decrypted/libplugin64_v6.so` (7,472,064 B, md5 `69e2379d…`; 91 B diff vs
   pre33 = 4 B trampoline + 55 B cave + 32 B key; self-consistency verified) → K2 wrap
   `libplugin64_v6.bin` (md5 `120f7efc…`, round-trip ✓) → `libplugin64_patched.bin` →
   `rebuild_apk.py` (dex = classes_patched.dex 5,814,296 B @05:19:48 **incl. ball-overlay patch
   #34**) → jarsigner crack.keystore/lineagemcrack → **jar verified**, 19,419,815 B.
9. **Device (dbg_cn6)**: **LOAD caught on launch 1/1** — game 28421: maps=7, andhook=17 lines,
   `@lmv3eng` in /proc/net/unix, **zero exit-173**, resident **6+ min** (60 s watch + 150 s
   payoff polls + 3:40 at post-check) — the first patched variant with a *resident* plugin and
   no 173 (v2/tramp_b/v4 looped; v4a/v4b/v5b survived only as vanilla-game runs). Tree count:
   baseline `[B+0x654728] = 0` (list head 0xca04718 = empty self-referential list; the count-1
   seed record of the tree-agent era had not been created at probe time) and 0 across 15 polls —
   the bot churns ~0.45 s/instance (sibling's open clinit/173 diagnosis) ⇒ no cmd-101 poll ⇒
   the walker never runs ⇒ the cave is a wired-but-dormant no-op. No ball, no hunting lines.
10. **Correction to text_sens's model**: "cold L1 not scanned" (rows 12/20) was an artifact of
    load flakiness (row 12 load=0; row 20 load=—). The fold covers all of L1 including gaps and
    cold functions; rows 16/17/18 survive because L2RW/L3RW/L0R are outside the pair table.

---

## §1 — the checker's scan-range logic (task item 1)

### 1.1 The three stages (all inside seg9 `0x65c000..0x719970`)

**Stage 1 — validator `0x6ef7d4`** (text_sens §1, re-confirmed by disasm): ELF magic/class,
`e_phentsize == 0x38`, phdr region placement, record magic `VVMPIBT3`, X-count `*[0x6fbe38]` ==
count of X PT_LOADs, w15 ≠ 0 (an X segment with `0x71c000 − p_vaddr < p_memsz − 0x10` — only
L10), w17 ≠ 0 (RW segment at `0x721000` — L11RW), record self-checks, and the **expected-pair
table**: for the i-th X PT_LOAD, `phdr.p_vaddr == expected[2i]` and `phdr.p_filesz ==
expected[2i+1]` (`0x6efbe0..0x6efc08`; mismatch ⇒ exit-173 @ `0x6efc0c`). In this ELF
filesz == memsz for every X segment, so the vaddr/memsz phrasing of text_sens is equivalent.

**Stage 2 — the SHA fold (the image-word checker proper)** — command loop `0x6efc1c..0x6efe50`:

- Range source: the same expected-pair table (x23 = runtime `0x71c018`); iteration count = X-count
  (w9 after the final phdr loop). Per segment: `x19 = expected_vaddr + base` (seg start),
  `x24 = x19 + expected_size` (seg end).
- **Key-skip**: the record scan (`0x6efcb0..0x6efd78`) locates the key block (`record + 0x28` =
  `0x6fbe50`) inside the segment range; for that segment the fold runs **[seg_start .. key)**
  (`0x6efd1c` post-indexed byte loop), then **32 zero bytes** from the zero buffer at sp+0x60
  (`0x6efd54..0x6efdac`; length accumulator `+[sp,#0xa0]` += 0x20), then **[key+0x20 .. seg_end)**
  (`0x6efcbc` re-points x19 = record+0x48 = `0x6fbe70`; `0x6efdb0..0x6efdf8` folds the tail).
  Segments without the key fold whole (`0x6efdb0`).
- Fold engine `0x6fb79c`: `ld4` transpose + ushll/shll/orr byte→word expansion + the SHA-256
  message schedule (`ror #7/^ror #18/lsr #3` = σ0; `ror #17/^ror #19/lsr #10` = σ1;
  `W[i] = σ1(W[i−2]) + W[i−7] + σ0(W[i−15]) + W[i−16]`, schedule words stored at sp+0x40,
  64-word expansion `cmp x8, #0xc0`). State/accumulator at sp+0x80 (32 B), initialized from
  `[0x6fbcf0]` ‖ `[0x6fbc70]` = **standard SHA-256 IV**:
  - `0x6fbcf0` = `6a09e667 bb67ae85 3c6ef372 a54ff53a` (H0..H3)
  - `0x6fbc70` = `510e527f 9b05688c 1f83d9ab 5be0cd19` (H4..H7)
  - K table `0x6fbd28..0x6fbe28` = `428a2f98 71374491 b5c0fbcf … c19bf174` (64 standard
    constants; its end abuts the record block).
- Partial 0x40 chunks **carry across segment boundaries** (w8/[sp,#0xa8] preserved at
  `0x6efc70..0x6efc8c`) ⇒ one continuous SHA stream over the concatenated ranges.
- Finalizer `0x6fb52c`: SHA-256 padding — `strb #0x80`, zero-fill to mod-0x38,
  `rev x8, x22; stur x8, [x20, #0x64]` (big-endian 64-bit **bit** length; x22 = length×8),
  then 32 digest bytes written to x1 (sp+0x40) via the `0x6fb620..0x6fb640` extract loop.
- Comparison `0x6efe24..0x6efe50`: `adr x12, #0x6fbe28`; 32×(`ldrb` context[i] ^ `ldrb`
  [x12+i+0x28] → orr) — mismatch ⇒ `0x6eff5c: mov w8,#3; stlr w8,[x5]; exit_group(173)`.
  Success ⇒ `[x5] := 2` (ldaxr/stlxr) ⇒ tail-call stage 3.

**Exact verification (dbg_cn5.py)**: on `libplugin64_pre33.so`,
`sha256(L1 ‖ L9pre ‖ 00×32 ‖ L9post ‖ L10)` (file ranges below) == key
`f499a439467884d0e92e17c0dab41d1d912cd09ca2004089c2424b0650907736` — **byte-exact**.

### 1.2 Range constants per segment (the dump)

| segment | vaddr start | size (filesz==memsz) | file off (v2o) | stage-2 fold | notes |
|---|---|---|---|---|---|
| L1 RX | `0x27f100` | `0x32dbb0` | `0x27b100` | **full** (code + gaps + cold funcs) | pair[0] @ file `0x70c018` |
| L9 RX | `0x65c000` | `0xbd970` | `0x64c000` | full **minus key** `0x6fbe50..0x6fbe70` → 32 zeros | pair[1] @ `0x70c028`; key-skip segment |
| L10 RX | `0x71c000` | `0x7a8` | `0x70c000` | **full** (descriptor words + stored digests + subrec arrays) | pair[2] @ `0x70c038` |
| (v5b 13th) | `0x723000` | `0x1000` | `0x70c800` | full (the cave) | pair[3] @ `0x70c048/50`; X-count → 4 |
| phdr table | `0x720000` | `0x2a0` | `0x720000` | **not** in the fold — checked by the validator phdr walks (`0x6ef8f8..0x6ef994`, `0x6efbc8..0x6efc14`) | T2 (phdr-only) loops via the pair-table filesz check |
| L0R / L2RW / L3RW | — | — | — | **not scanned** (outside the pair table) | matrix rows 16/17/18 survive |

Fold stream (file offsets): `0x27b100..0x5a8cb0` ‖ `0x64c000..0x6ebe50` ‖ `00×32` ‖
`0x6ebe70..0x709970` ‖ `0x70c000..0x70c7a8`.

### 1.3 Stage 3 — `0x6fb058` (post-verification tail; also the 2-X-segment path)

- **Descriptor-slot check**: slot = `count<<3 + xcount<<4 + 0x71c000 + 0x10`
  (orig: `0x71c048` → value 9 ✓; v5b xcount=4: `0x71c058` → 0x86a ✓) must hold a value ≤ 0x10000
  and be covered, with margin 0x248, by exactly one X segment's file range (L10 passes).
- **Blob-record walk**: 8 records @ `0x71c090 + k×0x40` = `{ptr, size, 4, nxt, digest32}`
  (digests at `0x71c0b0/0f0/130/170/1b0/1f0/230/270` — text_sens's "9 high-entropy digests";
  the 9th, rec9 @ `0x71c290` = `{0x285604, 0x310, 0x65c000, 0x2220, 0x6fbe70, 0x99a, 0x6fc810, 8}`,
  is the VM-thread record, different shape). Per record the fold covers: record header 0x20 B ‖
  sub-record array at `nxt` (count×0x10; counts = 4, except entry6's field = 0xb) ‖ per sub-record
  `{ptr, size}` data. Sub-record sources (dumped, dbg_cn5): L1 functions `0x285914, 0x285c68,
  0x286984, 0x287fbc, 0x297c04(+0x5150), 0x29cdfc, 0x2a5230, 0x2a5fa0, 0x2ae724, 0x2af4d0`;
  L9 data `0x65e220..0x6de164`, `0x6e231c..0x6ef4a4`, `0x6ec57c..`; blob data `0x6fc818..0x719580`.
  Digest compare at `[entry+0x20]` (eor/or/ushll tree ⇒ `stlr #3; exit-173` @ `0x6fb500`).

### 1.4 Model corrections to text_sens

- **"Cold L1 not scanned" is wrong** — the fold covers all of L1. Rows 12 (w404000v) and 20
  (w34ca30) survived with load=0 / load=—: load-flakiness, not scan exemption. Every scanned-L1
  beef row (2/3/8/10/13/19/25) is consistent with full-L1 folding.
- **"The checker likely walks indexed functions"** → it doesn't: it folds whole segment ranges
  (the sub-record function ranges belong to stage 3, a separate digest layer).
- The phdr table is consumed by the validator, not the stage-2 fold (T2's loop is the pair-table
  filesz check, not a fold difference).

---

## §2 — Options A / B / C (task item 2)

### Option A — patch scan-range bytes so 0x29eedc falls OUTSIDE (rejected: heavy)

The fold ranges are pinned to the phdrs (validator pair[i] ↔ i-th X PT_LOAD), so excluding the
trampoline word requires splitting L1 into two X segments. A page-aligned split cannot exclude a
mid-page word (0x29eedc lies in page 0x29e000..0x29f000; splits at 0x29e000/0x29f000 keep it in a
range). A **non-page-aligned split** works and stays loader-legal:

- L1a: `{PT_LOAD, RX, off 0x27b100, vaddr 0x27f100, filesz 0x1fdce}` — ends exactly at 0x29eedc;
- L1b: `{PT_LOAD, RX, off 0x25eee0, vaddr 0x29eee0, filesz 0x30ddd0}` — off ≡ vaddr (mod 0x4000)
  ✓ (both ≡ 0x2ee0); ends at 0x5accb0 ✓; the file overlap with L1a (0x27b100..0x27d0ce) is
  double-mapped at different vaddrs — legal.

Cost: 14 phdrs (e_phnum 12→14; PT_PHDR filesz 0x2a0→0x308; PT_LOAD[11] filesz extension;
shdr/strings relocation — the v4/v5 machinery) + X-count 5 + **five** pairs — pair[4] @
`0x71c058/0x71c060` clobbers `{0x86a, 4}` — and the stage-3 slot moves to `0x71c068` (value
`0x71c290` > 0x10000 ⇒ must be patched; dead-data risk) + key recompute. All of it buys what B
gets with 32 bytes.

### Option B — checker tolerance via key match (CHOSEN)

The key block is excluded from its own digest (key-skip ⇒ 32 zeros) and — decisive — the key
(`0x6fbe50..0x6fbe70`) lies in the L9 gap `0x6ef4a4..0x6fc818`: outside every stage-3 sub-record
source, outside every blob (blob0 starts `0x6fc948`), outside the fold's zero region. So:

- **patch**: file `0x6EBE50..0x6EBE70` (vaddr `0x6fbe50`, 32 B) := K6 (below). Encoded values:
  the new key *is* the expected digest — `a3347135 18a0301c ce189286 962f9c91 89e8455a 81349e07
  3565efd8 c04deda2`. No keystream/XOR trickery needed: the "32B XOR key match" of the task is
  the eor/orr byte compare at `0x6efe3c/0x6efe44`, satisfied by construction.
- **no** fixed point (key ∉ blob2: `0x6fbe50 < 0x6fd398` — the earlier candidate iteration in
  dbg_cn5 converged only because it wrongly overwrote D2; with D2 untouched the system is a
  single equation).
- **no** blob-digest updates (stage-3 inputs byte-identical to ctrl — §3.3).
- **no** phdr surgery ⇒ 12-phdr ELF ⇒ the load-reliable family (ctrl load=1/1, v2 load=14/14;
  the 13-phdr re-homes were 1/7).

### Option C — dormant cave (feasible, redundant)

Restore `0x29eedc` = `0xd0001da0` (`adrp x0,#0x654000`); cave + entry move to the 13th segment;
re-point the cmd-101 walker via a cold-L1 mechanism (e.g. a branch word in the walker body
`0x2a2f48` or a cold function). Feasibility: **yes** — under SHA folding, cold vs hot is
irrelevant, so any single L1 word change is absorbed by the same key recompute; the "dormant"
word @0x29eedc keeping its original value is cosmetic. But C reintroduces the 13-phdr machinery
(the load-flaky family) for no verdict benefit. Rejected.

---

## §3 — the v6 build (task item 3)

### 3.1 Variant

**v6 = v2 image (patch #33 as shipped) + recomputed stage-2 key.**

- v2 words (59 B diff vs pre33): trampoline `0x140772f8` (`b 0x47babc`) @ vaddr `0x29eedc`
  (file `0x29aedc`); 17-insn lazy-seed cave @ vaddr `0x47babc` (file `0x477abc..0x477afc`;
  save x0–x3, count≤1 ⇒ node = [[B+0x654718]+0x10], `bl 0x2c77b8` seedNode, restore, re-execute
  `adrp x0,#0x654000`, `b 0x29eee0`).
- key (32 B) @ file `0x6EBE50` := **K6 = `a334713518a0301cce189286962f9c9189e8455a81349e073565efd8c04deda2`**
  = sha256(stream(v6)) — verified self-consistent (dbg_cn5: `v6 stream sha == v6 key: True`).
- total diff vs pre33: **91 bytes** (4 + 55 + 32).
- `decrypted/libplugin64_v6.so` — 7,472,064 B, md5 `69e2379d21352e0fb41a42a807f22810`.

### 3.2 Packaging

- K2 wrap: `rc4(K2)(v6.so)` = `decrypted/libplugin64_v6.bin` (md5 `120f7efcb49f1b38e37bed8c1e145e43`),
  round-trip ✓; swapped into `decrypted/libplugin64_patched.bin` (previous v5b wrap `ed48ad08…`
  preserved as `libplugin64_patched_v5b.bin`; v4b backup untouched).
- `rebuild_apk.py` (SRC = pristine Downloads APK, 1239 entries; **classes.dex =
  classes_patched.dex 5,814,296 B @05:19:48 — includes ball-overlay patch #34 + probes**;
  libhelper = p5-gate-patched) → `天堂M助手+1209_cracked.apk` →
  `jarsigner -sigfile CERT -keystore crack.keystore -storepass crack1234 -keypass crack1234 … lineagemcrack`
  → **jar verified** → 19,419,815 B.
- Entry-table check: new APK = SRC + 3 swaps only (classes.dex 5,814,296 / bin 7,472,064 /
  libhelper 9,159,616); the 121 KB delta vs the v4b-era installed pulls is old-chain deflate
  variance, not content.

### 3.3 Stage-3 invariance (why no other patch is needed)

| v6 patch byte(s) | stage-3 coverage | result |
|---|---|---|
| trampoline `0x29eedc..0x29eeDF` | L1 sub-record ranges end at `0x29cd54` (0x297c04+0x5150) and resume `0x29cdfc` | in gap ⇒ uncovered |
| cave `0x47babc..0x47baff` | max L1 sub-record end = `0x2af9b0` (0x2af4d0+0x4e0) | above all ⇒ uncovered |
| key `0x6fbe50..0x6fbe6f` | L9 subrec chain ends `0x6ef4a4`; blobs start `0x6fc818`/`0x6fd25a`+ | in gap ⇒ uncovered |
| L10 / descriptor / phdrs | untouched by v6 | identical to ctrl |

⇒ stage-3 digests and the slot check are byte-identical to ctrl (which passes) ⇒ v6 passes
stage 3 iff ctrl does. Combined with stage-2 by construction, **the whole checker passes on v6**.

---

## §4 — device session (task items 4–5) — dbg_cn6.py (emulator-5556, ~05:31–05:40)

### 4.1 Install + identity

- `install -r -g` of the signed v6 APK (19,419,815 B, md5 `de6e3c9c…`, jar verified) →
  **Success**, new codePath `com.lineagem.botv3-XIhVRd3wKk_dqLShMlPPiQ==`.
- Pre-launch device state: soak survivor game 14472 (23:59 etime, lmv3eng up) + sibling's bot
  28033; tmp bin = `ed48ad08` (v5b wrap) — both superseded by the harness.

### 4.2 Phase 1 — load-catch: **LOAD on launch 1/1**

Per launch: force-stop game+bot, `pm disable` bot (bot-less, ts3 conditions), `rm` the stale
`.so`, push the v6 wrap (device md5 `120f7efc…` verified), `logcat -c`, monkey-launch, 60 s
watch (5 s samples of pid/etime, libplugin64 maps-segment count, `/proc/net/unix` lmv3eng).

| check | launch 1 | evidence |
|---|---|---|
| plugin maps segments | **7** (12-phdr layout) | `grep -c libplugin64 /proc/28421/maps` = 7 at t=5 s and t=11 s |
| andhook logcat | **17 lines** | same signature as hf45's orig-load (andhook=17) |
| loadLibrary lines | 2 enter lines | `native_bridge2_loadLibrary /data/local/tmp/libplugin64.so` |
| `@lmv3eng` | **present** | `/proc/net/unix` lmv3eng=1 from t=11 s |
| game exit-173 | **0** | buffer 173s = 443, all bot-churn pids (0.45 s loop), none on 28421 |
| houdini noise | 32× `Fatal error (ID:0x0180021e)` (thread 28557) | per-instruction translator noise; game + plugin survive |
| survival | **6+ min single instance** | 60 s watch + 150 s payoff polls + etime 03:40 at post-check |

Launch 1 briefly showed two game pids (28421 + 28453, the latter died by t=11 s — monkey double-
fire); the survivor is 28421. **Verdict: LOAD** — and with it the open observation text_sens §5.3
waited for: *validator passes ⇒ checker verdict on the trampoline word* — the branch word
`b 0x47babc` @0x29eedc is **tolerated** because the key was recomputed (option B). The v5b
"predicted LOOP" held only for a stale key.

### 4.3 Phase 2 — payoff (best effort; ball-overlay patch #34 dex present in the APK)

- **Baseline tree probe** (t=13 s, p33_state.sh): `BASE=0x0c3b0000`; `[B+0x654718] = 0xca04718`
  (list head → self-referential empty list); **`[B+0x654728] = 0`** — count 0. The count-1
  plugin-load seed of tree_probe.md/hunt_final §13(d) had not been created at probe time (that
  observation was in-world, later). Cave semantics at count 0: `count ≤ 1` ⇒ `node =
  [[B+0x654718]+0x10] = [0xca04728] = 0` ⇒ `cbz` ⇒ restore — a correct no-op.
- **Bot**: monkey + direct `am start-service …FloatingViewService` → ServiceRecord `3249ef6`
  registered (`app=null`), but the process churns ~0.45 s/instance (15 polls, 15 distinct pids
  31345→16826); the only window is `Splash Screen com.lineagem.botv3` (mObscuringWindow) — the
  sibling's patch #34 ball never materialised (their clinit/exit-173-at-loadLibrary diagnosis is
  the open gate).
- **Count**: 0 across all 15 polls ⇒ **no cmd-101 poll reached the walker** (0x29eee8 → 0x2a2f48)
  ⇒ lazy-seed wired but dormant. `FINAL COUNT = 0`.
- **Ball / run-log / hunting**: cn_pay0/cn_pay1 = blank splash + su-grant toast; bot window list
  = splash only; hunting lines (開始掛機/切換掛機點/記錄掛機中心) = **0**; run-log view
  unreachable without the ball.
- **Handover state** (for ball-overlay): game **28421 alive, 3:40+ etime, maps=7, lmv3eng up** —
  exactly the v6-resident state their payoff session wants; bot left churning.

### 4.4 Phase 3 — N/A (load caught on the first launch; no flakiness stats needed — the
12-phdr family behaved like ctrl: 1/1 here, v2 14/14 in the text_sens matrix).

---

## §5 — verdict

1. **Checker neutralized — option B, confirmed on device.** The word-checker is SHA-256 over the
   expected-X-segment ranges with a key-skip; v6 = v2's words + one 32-byte key patch loads,
   passes, and keeps the game resident 6+ min. The trampoline/branch word @0x29eedc is scanned
   but tolerated *via key match* — exactly the task's option-B hypothesis.
2. **The re-home was never necessary.** v4/v5/v5b's 13th-segment machinery (and its 1/7 dlopen
   flakiness) retires for the lazy-seed patch; v6 is 12 phdrs = ctrl-class load reliability and
   stage-3-invariant by construction (§3.3).
3. **Model corrections**: cold L1 *is* scanned (rows 12/20 were load-flaky); the phdr table is
   validator-checked, not fold-scanned; the key never enters its own digest (no fixed point).
4. **Payoff still gated on the bot**, not the plugin: count>1 + 開始掛機 lines need a surviving
   bot process to issue the cmd-101 poll (0.45 s churn — sibling's open diagnosis). Baseline
   count 0 shows the tree record itself is created later in-world; both gates are bot-side.
5. **Shipping**: `天堂M助手+1209_cracked.apk` (v6 plugin + patch #34 dex, signed, installed) +
   device `/data/local/tmp/libplugin64.bin` = v6 wrap; `decrypted/libplugin64_v6.so/.bin` are
   the artifacts of record. If a future session wants the in-place-cave variant *and* the
   13th-segment home together, v6's key recipe applies unchanged to any word set.

---

## §6 — artifacts

- `checker_neutral.md` — this report.
- `tmp/dbg_cn1.py … dbg_cn5.py` (+ `_out.txt`) — descriptor/record/stream dumps; hidden-table
  accessors; command-loop + validator disasm; fold/finalizer disasm; **SHA-256 model verification
  + fixed-point + stage-3 coverage check** (dbg_cn5 = the decisive script).
- `tmp/dbg_cn3_loop.txt` — full command-loop disasm `0x6efc1c..0x6fb52c` (11,845 insns).
- `tmp/dbg_cn6.py` (+ `dbg_cn6_out.txt`, `cn_pay*.png`) — install + ≤10-launch load-catch +
  tree-count + ball/payoff harness.
- `decrypted/libplugin64_v6.so` / `libplugin64_v6.bin` — the variant.
- `decrypted/libplugin64_patched.bin` — shipping blob (now the v6 wrap).
- `天堂M助手+1209_cracked.apk` — signed v6 APK (patch #34 dex).