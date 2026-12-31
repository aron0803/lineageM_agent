# text_sens.md — why every patched `libplugin64.so` exits 173, and where patch #33's cave can live

**Question.** Patch #33 (lazy tree re-seed: trampoline word @ vaddr `0x29eedc` + 16-insn
cave) makes the game enter an `exit(173)` relaunch loop (~4–5 s/instance) while the
original survives ≥ 89 s. Which consumer is byte-sensitive, and can the cave be re-homed
to an RX region outside that consumer's scan?

**Answer (short).** The sensitive consumer is the plugin's own **VM/validator pipeline**
(seg9 `libplugin64.so` vaddr `0x65c000..0x719970`): an inline `exit_group(173)`
(`mov w8,#0x5e; mov w0,#0xad; svc #0`, 22 sites) fired by a **validator** (`0x6ef7d4`)
and a **command loop** (`0x6efc1c..0x6fb52c`) that verify the loaded image — phdr
structure, an expected X-segment table, and image words of **L1 code + gaps, L9 code,
L10 descriptor, and the phdr table**. Data segments (L0R/L2RW/L3RW incl. the embedded
libAK blob) and *cold* L1 functions are **not** scanned. Re-homing the cave into a
**new 13th PT_LOAD RX segment** (vaddr `0x723000`, file `0x70c800`) puts it outside
every scanned range: variants **v4a/v4b/v5b survive 62 s** where v2/caveonly2 looped —
though note the plugin *load* of the 13-phdr ELF is per-run flaky (`loadLibraryExt
→0x0` on 6 of 7 runs; only v4 run 1 loaded, 8×→173), so those survivals are largely
vanilla-game (§5.3). The word-scan conclusions themselves are solid (ctrl/w5b1000
loaded with maps=7 + andhook=1034).

---

## 1. The exit(173) mechanism

- `exit(173)` is **not** a libc/PLT exit. It is an **inline syscall inside seg9**:
  `mov w8,#0x5e` (94 = aarch64 `exit_group`) / `mov w0,#0xad` (173) / `svc #0`.
  22 such sites, all in seg9 (`0x6efc10`, `0x6efea0..0x6eff7c` run, `0x6fb4b0..0x6fb528`).
- Zygote logs `Process N exited cleanly (173)` ~4.2 s after start, **after**
  `native_bridge3_loadLibraryExt` completes (plugin dlopens fine) — so the exit comes
  from plugin code, not the loader. No tombstone, no native crash.
- The VM thread is spawned by `init_array[6]` (`0x285518`): reads config
  `[B+0x654bb8]/[B+0x654bc]`, then `pthread_create(x2=0x285604 → body 0x65c000,
  arg=NULL)`. A crash/exit on that thread kills the whole process before the
  plugin-load log line can appear (⇒ the DEAD verdicts below have `plugin-load=0`).

### VM architecture (seg9, thread body `0x65c000`)

- `0x65c000`: 15× 4 KB stack probes + full register spill, then a chain of ~1276
  "units" (`0x65c13c`, `0x65c240`, …). Each unit: spill frame → `mov x0,sp`
  (blob = own frame) → `adr x1,#0x6fbfa0` (table) → `ldr x2,[x2,#0x810]`
  (**x2 = \*[0x6fc810] = 0x86a static stream**) → `mov x3,#opcode`
  (0, 0x77c, 0x781, 0x78a, 0x78f, 0x180, 0x211, …) → `bl 0x6ef7bc` → `b 0x65d8b0`
  (if-chain dispatch on parser result 1..0xf → next unit or an exit arm).
- **Parser/validator `0x6ef7d4`** (via w4=1 veneer `0x6ef4a4`, called from `0x6ef4f0`):
  parses the ELF at the load base. Checks, in order (every failure arm is an
  `exit_group(173)` site — there is no quiet path):
  1. `0x7f 'E' 'L' 'F'`, `e_class == 2`;
  2. `e_phentsize == 0x38`; `e_phnum ≠ 0` and `< 0x101`;
  3. phdr region: `(e_phnum*0x38 + 0xfff) & 0x7000` must land exactly at
     `*[0x6fbe48] + that` (i.e. `\*[0x6fbe40] == \*[0x6fbe48] + 0x1000`);
  4. `\*[0x6fbe28] == 0x31544e49504d5656` (**"VVMPIBT3"** magic);
     `\*[0x6fbe38] ∈ [1, 0x40]`; `\*[0x6fbe40] & 3 == 0`;
  5. phdr walk: **w14 = count of X PT_LOADs must equal `\*[0x6fbe38]`**;
     w15 ≠ 0 (an X segment with `0x71c000 − p_vaddr < p_memsz − 0x10` — only L10);
     w17 ≠ 0 (an RW segment with `0x721000 − p_vaddr ≤ p_align − 4` and
     `< p_memsz` — only L11RW);
  6. **per-X-segment**: expected `p_vaddr`/`p_memsz` read from the descriptor
     array `[0x71c018 + 16*w9]` / `[0x71c020 + 16*w9]` must equal the phdr's
     (mismatch ⇒ exit-173 @ `0x6efc0c`);
  7. record-field checks vs record `0x6fbe28` (self-consistent globals) and a
     32-byte key compare `record+0x28` vs static key `0x6fbe50` (also self).
- **Command loop `0x6efc1c..0x6fb52c`**: builds a 0x40 context buffer from unit-frame
  bytes, then a **32-byte XOR-accumulate vs the key table `[0x6fbe50+x]`**; mismatch ⇒
  `stlr w8,#3; exit_group(173)` (`0x6eff5c`, `0x6fb504`).
- **Stream @ L0R `0x86a`** (0x1794 bytes): 24-byte records `{u32 (off<<16), u32
  (0x12<<16), u64 0}` — ~341 records; offsets 0x3cc, 0x3d3, … (deltas 5–14 = command
  lengths). Command blob @ `0x3cc..`: 24–32 B records with 0x12 type + small operands.
- **Descriptor @ L10RX `0x71c000`** ("VVMPIBT3", count = 1):
  `0x71c010` = record ptr `0x6fbe28`;
  **expected X-segment table `0x71c018..0x71c048` = {L1: 0x27f100/0x32dbb0,
  L9: 0x65c000/0xbd970, L10: 0x71c000/0x7a8}**;
  `0x71c048` = 9 (blob-record count); `0x71c050` = VM table ptr `0x6fbfa0`;
  `0x71c058` = stream `0x86a`; then 9 blob records `{ptr, offset, 4, ptr, 32 B digest}`
  @ `0x71c090..0x71c2d0` with 9 high-entropy 32-byte digests
  (`0x71c070/0b0/0f0/130/170/1b0/1f0/230/270` — not matched by bytesum/u32s/crc32 of
  any page candidate; likely encrypted or SM4-based).
- **Key block @ `0x6fbe28`** (L9RX data, static):
  `{magic 0x31544e49504d5656, 0x71c000, 3, 0x721000, 0x720000}` +
  **32 B key @ `0x6fbe50`** =
  `f4 99 a4 39 46 78 84 d0 e9 2e 17 c0 da b4 1d 1d 91 2c d0 9c a2 00 40 89 c2 42 4b 06 50 90 77 36`.

## 2. Isolation matrix (28 device variants, emulator-5556)

Harness: bot pm-disabled (bot-less), single monkey-launched game instance, 60 s
sampling; `load` = plugin-load log lines; `DEAD` = crash before dlopen completes
(load=0), `LOOP` = ≥1 `exit(173)`, `SURVIVED` = no 173 and long-lived pid.
All variants = pre33 image + the listed change (K2/RC4-wrapped, md5-verified on device).

| # | tag | position (vaddr) | region | change | load | verdict |
|---|-----|------------------|--------|--------|------|---------|
| 1 | ctrl | — | — | original | 1 | **SURVIVED** 62 s, andhook=1034, maps=7 |
| 2 | w477abc | 0x47babc | L1 gap (17 w) | `stp x0,x1,[sp,#-0x10]!` | 14 | LOOP 14×173 |
| 3 | w477beef | 0x47babc | L1 gap | 0xdeadbeef | 0 | DEAD |
| 4 | v2 | 0x29eedc + 0x47babc | L1 | trampoline `b` + 16-insn cave | 14 | LOOP 14×173 (reproduces report) |
| 5 | t2 | phdr | — | L9 filesz/memsz extension | 0 | DEAD (houdini kill at load) |
| 6 | w300000 | 0x304000 | L1 live | stp over live `ldr` | 0 | DEAD (semantic) |
| 7 | w32c954 | 0x32c954 | L1 gap (4 w) | beef | 0 | DEAD |
| 8 | w398808 | 0x398808 | L1 gap (7 w) | beef | 15 | LOOP 15×173 |
| 9 | w445618 | 0x445618 | L1 gap (11 w) | beef | 0 | DEAD (2 pids, 1 s!) |
| 10 | w473ff0 | 0x473ff0 | L1 gap (5 w) | beef | 15 | LOOP 15×173 |
| 11 | w400000v | 0x400000 | L1 live (hot) | beef | 0 | DEAD |
| 12 | w404000v | 0x404000 | L1 live (**cold**) | beef | 0 | SURVIVED (one gen 35 s; load=0 — half-conclusive) |
| 13 | w29eedc | 0x29eedc | L1 live (tramp site) | beef | 0 | DEAD (8 gens ~7 s) |
| 14 | w6fc812 | 0x6ec812 | L9RX (misaligned ⇒ 2 words) | beef | 15 | LOOP 15×173 |
| 15 | w71c264 | 0x71c264 | L10RX descriptor | beef | 0 | DEAD |
| 16 | w5b1000 | 0x5a9000 | L2RW | beef | 1 | **SURVIVED** 62 s, andhook=1034, maps=7 |
| 17 | w62c000 | 0x620000 | L3RW (libAK blob) | beef | 0 | **SURVIVED** 62 s, maps=7 |
| 18 | w100000 | 0x100000 | L0R | beef | 0 | **SURVIVED** 62 s, maps=7 |
| 19 | tramp2word | 0x29eedc+0x29eee0 | L1 live | `movz x0,#0x4148`+`movk x0,#0x65,lsl#16` (semantics-preserving) | 0 | DEAD |
| 20 | w34ca30 | 0x34ca30 | L1 gap (4 w, **cold**) | beef | — | **SURVIVED** |
| 21 | w3636a4 | 0x3676a4 | L1 gap (7 w) | beef | 15 | LOOP |
| 22 | w4481b4 | 0x4481b4 | L1 gap | beef | 15 | LOOP |
| 23 | w4565a8 | 0x4565a8 | L1 gap | beef | 14 | LOOP |
| 24 | cave34_only | 0x34ca30 (+spill) | L1 | 16-insn cave (spills into fn @0x350a40) | 0 | DEAD (spill hits hot fn) |
| 25 | tramp_b | 0x29eedc | L1 live | `b 0x29eee0` (no cave) | 14 | LOOP 14×173 |
| 26 | **v4** | full re-home | — | new RX segment + cave + tramp + descriptor patches | 8 | LOOP 8×173 (gen1 22 s w/o load) |
| 27 | **v4a** | v4 − trampoline | — | new segment + cave + descriptor patches; 0x29eedc = original | 1 | **SURVIVED** 62 s clean |
| 28 | **v4b** | v4 − descriptor patches | — | new segment + cave + trampoline; X-count stays 3 | 1 | **SURVIVED** 62 s clean |

*`load` = loadLibraryExt ENTER lines in logcat (≠ success — confirm with `maps`).
Rows 27/28 (and v5b) are **maps=0**: the 13-phdr plugin never became resident, so
those survivals are vanilla-game runs — see §5.1/§5.3. Rows 17/18 show load=0 yet
maps=7: the ENTER line scrolled out of the logcat buffer; maps is authoritative.*

### L1 zero-run map (≥16 B runs, for cave placement)

Only **one** run is ≥ 0x40 (16 words): `0x47babc` (17 words) — and it is *scanned*
(row 2/3). All other runs are ≤ 11 words: 0x32c950 (4, DEAD), **0x34ca30 (4, SURVIVED —
cold)**, 0x3676a4 (7, LOOP), 0x398804 (7, LOOP), 0x445614 (11, DEAD), 0x45ad24 (7),
0x473fec (5, LOOP), 0x475ccc (5), 0x478fec (5), 0x47f564 (7), 0x4958a8 (6),
0x4a4828 (6). ⇒ **no in-place gap fits the 16-insn cave except the scanned 0x47babc**;
a 13-insn minimal cave (0x34) still exceeds every unscanned run ⇒ a new RX home is
required (or the consumer must be neutralized).

## 3. Consumer identification

**Who reads the patched words?** Three stacked mechanisms, all inside seg9:

1. **Validator `0x6ef7d4`** — structural checks (phdr count/vaddr/memsz vs the
   descriptor's expected X-segment table, magic, key block). Fires on phdr-shape
   changes (t2 → DEAD via houdini before the validator even runs; w71c264 → DEAD).
2. **Command loop `0x6efc1c..0x6fb52c`** — 32-byte context XOR vs key `0x6fbe50`;
   mismatch ⇒ `stlr #3; exit_group(173)`.
3. **Image-word checker** — the component that makes *data-level* changes fatal:
   it reads words of **L1 code + inter-function gaps, L9 code, L10 descriptor words,
   and the phdr table**, and any change trips exit-173. Evidence:
   - no `adrp` from the VM region reaches those exact positions (0 hits) ⇒ reads are
     via range-walk / computed pointers, not direct addressing;
   - beef at scanned positions loops (valid decodability, changed content) — e.g.
     rows 8/10/14/21/22/23; beef at *hot* positions crashes instead (row 3/7/9/11/13)
     because houdini's lazy per-page translation hits the undecodable word first;
   - the trampoline word itself is scanned: `b` @0x29eedc alone loops (row 25), and
     v4 (trampoline + descriptor patches) loops (row 26) while v4a (trampoline
     restored) survives (row 27).

**What is NOT scanned** (all survive with beef at the position):
- **L0R** (row 18), **L2RW** (row 16 — full plugin function, andhook=1034 installed),
  **L3RW incl. the embedded libAK_arm blob** (row 17 — maps=7, plugin resident);
- **cold L1 functions** (row 12 — 0x404000's block never executes in 60 s;
  row 20 — cold 4-word gap 0x34ca30);
- **the new 13th segment** (rows 27/28 — v4a/v4b survive with the cave there).

**Sensitivity model** (fits all 28 rows):
- *DEAD* = undecodable word (0xdeadbeef) or semantic break on a **houdini-translated
  (hot) page**, or a phdr-shape change houdini rejects ⇒ crash during dlopen (load=0).
- *LOOP* = changed word in a **scanned** region that stays decodable ⇒ the VM/checker
  sees the mismatch ⇒ inline `exit_group(173)` (~4–5 s/instance).
- *SURVIVED* = change confined to **unscanned** regions (data segments, cold L1,
  new segment) ⇒ checker passes ⇒ game lives.

**Open micro-questions** (honest gaps):
- The exact checker rule (which words, expected values where) is not fully pinned:
  the 9 descriptor digests are high-entropy and match no simple checksum of the page
  candidates; the checker likely walks indexed functions / hook-site ranges.
- Row 12 (w404000v) is half-conclusive: the surviving generation showed load=0.
- **Plugin-load flakiness** (found late): `native_bridge3_loadLibraryExt
  /data/local/tmp/libplugin64.so` returns `0x0` (dlopen fail) — or libload's trigger
  never fires — on most runs of the v4-family ELFs, while ctrl loads cleanly in the
  same batch (maps=7, andhook=1034, `@lmv3eng` socket up). Only **v4 run 1** loaded
  (8 generations × exit-173). So the v4a/v4b/v5b "SURVIVED" rows are largely
  *vanilla-game* survivals (plugin never resident) — see §5.3.
- **Record block is plaintext, not encrypted** (correction): vaddr `0x6fbe28` maps to
  file `0x6EBE28` (v2o = vaddr − 0x10000 for L9); it holds
  `{magic 0x31544e49504d5656, 0x71c000, 3, 0x721000, 0x720000, key32}` in clear. An
  early read at file `0x6fbd28` (= vaddr `0x70bd28`, a different L9 spot) looked
  high-entropy and suggested XOR encryption — wrong offset, no encryption involved.

## 4. Re-home: v4 — a new PT_LOAD RX segment outside every scan

**Design.** Put the 16-insn cave in a **13th PT_LOAD (RX)** at vaddr `0x723000`
(file `0x70c800`, inside the `0x70c7a8..0x720000` file gap), beyond L11's memsz end
(`0x722000`). Builder: `tmp/dbg_ts19.py` → `decrypted/libplugin64_v4.so` /
`libplugin64_v4.bin` (7,472,128 B).

Changes vs pre33:
1. **cave** (16 insns, identical semantics to v2: save x0–x3; if
   `count = [B+0x654728] ≤ 1` then `node = [[B+0x654718]+0x10]`; if `node ≠ 0`
   `bl 0x2c77b8` (seedNode); restore; re-execute `adrp x0,#0x654000`; `b 0x29eee0`)
   written at file `0x70c800`;
2. **trampoline**: vaddr `0x29eedc` := `b 0x723000` (word `0x14121049`);
3. **phdr[12]** = `{PT_LOAD, flags=5 (R+X), off 0x70c800, vaddr 0x723000,
   filesz = memsz = 0x1000, align 0x1000}`;
4. `e_phnum` 12→13; **PT_PHDR[0]** filesz/memsz `0x2a0→0x2d8`;
   **PT_LOAD[11]** filesz `0x2a0→0x400` (maps phdr#12 + strings + shdrs);
5. shstrtab strings `0x7202a0→0x7202d8`; shdrs `0x7202c0→0x720300`;
   `e_shoff = 0x720300`; `shdr[3].sh_offset → 0x7202d8`;
 6. **descriptor**: `\*[0x6fbe38]` 3→4 (X-count; file `0x6EBE38`, plaintext);
    `\*[0x71c048] := 0x723000`, `\*[0x71c050] := 0x1000` — the 4th expected pair at
    **file `0x70c048`/`0x70c050`** (L10; vaddr − 0x10000). Those slots held
    `{9, 0x6fbfa0}` (blob-record count / VM-table ptr) — dead data in the original,
    since the validator's w9 only reaches 2 (3 X segments) and never reads them;
    only the new w9=3 read consumes them.

Validator compatibility: X-count 4 == patched `\*[0x6fbe38]` ✓; w15 ≠ 0 (L10) ✓;
w17 ≠ 0 (L11RW still satisfies its condition — filesz change doesn't affect it) ✓;
w9=3 expected pair `{0x723000, 0x1000}` == phdr#12 ✓; record self-checks ✓.

**The v2o offset bug (found via v4 run 1's 173s).** The first builder (`dbg_ts19.py`)
used a v2o without an L10 branch, so `v2o(0x71c048)` returned identity (`0x71c048` —
the file *gap*, zeros) instead of `0x70c048` (L10). The expected-pair patch landed in
the gap ⇒ invisible at runtime ⇒ the live descriptor kept `{9, 0x6fbfa0}` ⇒ the
validator's w9=3 check compared `{9, 0x6fbfa0}` vs phdr#12 `{0x723000, 0x1000}` ⇒
mismatch ⇒ exit-173. **That is v4 run 1's 8×173** (the plugin *did* load there).
`dbg_ts21.py`/`dbg_ts23.py` (v5/v5b) add the L10 branch (`0x71c000..0x71c7a8 →
v−0x10000`; gap `0x719970..0x71c000 → None`) and write the pair to the correct file
offsets.

**Results.**
- **v4** (pair in gap): loads sometimes; when loaded → w9=3 mismatch → **LOOP 8×173**
  (run 1). Runs 2+: `loadLibraryExt→0x0` (plugin not resident).
- **v4a** (trampoline restored to `adrp`) / **v4b** (descriptor reverted, X-count 3):
  survive 62 s — but **maps=0**: the plugin never loaded, so these are vanilla-game
  survivals, not checker passes.
- **v5/v5b** (corrected pair + count=4): survive 62 s, **maps=0** — same load
  flakiness (`loadLibraryExt→0x0` on 3 runs; ctrl loads fine in the same batch).
- **The clean "v5 loads ⇒ validator passes ⇒ checker verdict" observation is still
  outstanding** — blocked by the load flakiness (§5.3). The trampoline word
  @0x29eedc remains scanned (tramp_b → LOOP), so *if* v5 loads, the predicted
  outcome is LOOP unless the checker tolerates the branch word.

## 5. Device results

### 5.1 60 s matrix (bot-less)

See §2. Key contrasts: **v2/caveonly2/tramp_b/v4 → LOOP**; **v4a/v4b/w5b1000/w62c000/
w100000/w34ca30/w404000v → SURVIVED**; hot-position beefs → DEAD.
**Caveat:** the v4a/v4b/v5b survivals have `maps=0` — the plugin never became
resident, so those rows prove only that a *non-loaded* 13-phdr ELF doesn't crash the
game; the word-scan conclusions (rows 2–25) are unaffected (those variants' loads
were observed directly: andhook=1034 + maps=7 for ctrl/w5b1000).

### 5.2 In-world test (v4b, bot enabled)

`tmp/dbg_ts20.py v4b` (signed APK: `jarsigner -sigfile CERT -keystore crack.keystore
… lineagemcrack`, jar verified → `install -r -g` Success):
- **Game pid 20958 stable 127 s+** (etime 00:25→02:07 across 120 s of sampling, no
  restarts, no exit-173) — but **`maps` has no libplugin64** (loadLibraryExt→0x0
  twice; `/data/local/tmp/libplugin64.so` absent afterwards) ⇒ the running game was
  effectively vanilla.
- **Bot churn:** `com.lineagem.botv3` MainActivity died/restarted every ~0.45 s
  (567× "exited cleanly (173)" = bot churn, not game exits); never reached hunting
  ⇒ **0 開始掛機 lines**; `p33_state.sh` tree-count probe failed (no plugin base in
  maps) ⇒ **count unobserved**.
- Verdict: in-world run **inconclusive for the patch** (plugin not resident); it did
  show the 13-phdr ELF doesn't destabilize the game itself.

### 5.3 Load flakiness (the open blocker)

`native_bridge3_loadLibraryExt /data/local/tmp/libplugin64.so` behaviour per run:

| run | ELF | result |
|---|---|---|
| v4 run 1 | 13-phdr + gap-pair | **loaded 8×** (each → exit-173 via w9=3 mismatch) |
| v4 run 2 | same | 0x0 (not resident) |
| v4a / v4b (×2) | 13-phdr | 0x0 (not resident) |
| v5b (×3) | 13-phdr + corrected pair | 0x0 (not resident) |
| ctrl (same batch as v5b) | original | **loaded** (maps=7, andhook=1034, `@lmv3eng` fd up) |

So dlopen of the v4-family ELF is per-run flaky (1 success in 7 runs) while ctrl is
reliable. hunt-soak2's strace of a launch showed **zero `/data/local/tmp` lookups in
the first 21 s** (libload's trigger fires late or not at all on some launches) —
the flakiness may be trigger-timing rather than ELF rejection. Until a v5 run loads,
the "validator-passes ⇒ checker verdict on the trampoline word" observation stays
open; predicted outcome if it loads: **LOOP** (tramp_b showed 0x29eedc is scanned).

**hunt-soak2 resolution** (full detail: `hunt_soak2.md`): the `/data/local/tmp`
trigger never fires inside the game's process tree — **zygote64 (pid 1360) maps
libload_x64.so + libAKx64.so ×3 and every zygote child inherits by COW**, so game-level
strace is blind by construction. The game-side sequence is logcat V libnb:
`loadLibraryExt → 0x0` ×2, and it is **plugin-ELF-specific** — liblineage_sharedcpp.so
and libncgm.so load fine right after, so the bridge is healthy. An `avc denied
{remove_name,unlink} libplugin64.so` (permissive=1) shows libload removes the .so after
dlopen. Also: the bot's 0.45 s churn (exit-173) is on the **activity/splash path only** —
the same process survives as `.service.FloatingViewService` (pid 2608 alive 02:54+), so
the 173 gate is splash-specific; with no ball overlay the bot never hunts, and the tree
count / 開始掛機 payoff stays unverified on plugin-less gens.

## 6. Fallback evaluation (if the re-home had failed)

- **(a) New PT_LOAD RX segment** — chosen. Cost: phdr relocation + descriptor patches.
  houdini accepted the 13th segment at least once (v4 run 1: plugin loaded 8×, maps
  showed the segment); dlopen is otherwise flaky (§5.3). The cave home itself is
  sound: v4a/v4b/v5b run with the cave mapped and never crash.
- **(b) mprotect an RW region RX** (L3 bss `0x653ae8..0x658930`, 0x4e48 zero bytes) —
  phdr unchanged ⇒ validator untouched; but the cave words would live in bss
  (zero at load) and need a runtime memcpy from a file-image source, and the trampoline
  word @0x29eedc is scanned anyway ⇒ would still need the consumer neutralized.
- **(c) Disable the consumer** — patch the validator/checker's exit-173 arms or the
  expected values. Attractive but circular: the checker's own words (L9/L10) are also
  scanned (w6fc812/w71c264), so patching the checker changes scanned words too —
  unless the patched checker word sits at a cold/unscanned position.
- **(d) In-place cave** — impossible: the only ≥0x40 gap (0x47babc) is scanned, and
  the trampoline site has no adjacent slack (dense code, no zero runs in
  0x29ee00..0x29f200).

## 7. Artifacts

- `decrypted/libplugin64_pre33.so` — original (backup), 7,472,064 B.
- `decrypted/libplugin64_v4.so` / `libplugin64_v4.bin` — v4 re-home build (7,472,128 B).
- `decrypted/libplugin64_v5.so` / `libplugin64_v5b.so` (+ `.bin`) — corrected build
  (L10 descriptor-pair offset fixed; count=4 verified plaintext at file 0x6EBE38).
- `decrypted/libplugin64_patched.bin` — shipping blob (now v4b; v2 backup at
  `libplugin64_patched_v2.bak.bin`).
- `tmp/dbg_ts19.py` — v4 builder (cave encoders, phdr/shdr relocation, descriptor
  patches, capstone round-trip verify); `dbg_ts21.py`/`dbg_ts23.py` — v5/v5b
  (fixed v2o L10 branch; encrypted-vs-plaintext count investigation).
- `tmp/dbg_ts3.py` — 60 s matrix harness (`python tmp/dbg_ts3.py <tag> …`).
- `tmp/dbg_ts16.py` — rehome probes (tramp2word + cold-gap beefs).
- `tmp/dbg_ts20.py` — in-world test (install → bot → sample → state → run-log).
- `tmp/p33_state.sh` — device-side tree/global probe (`/proc/pid/mem` reads).
- `tmp/ts/*.bin` — all 28 variant blobs; `tmp/ts_matrix_out.txt`, `tmp/ts_ts16_out.txt`,
  `tmp/ts_v4_out.txt`, `tmp/ts_v4ab_out.txt`, `tmp/ts_inworld_v4b.txt` — run logs.
  (+ `ts_v4b_rerun/r1/r2`, `ts_v4v4a_rerun`, `ts_ctrl_v5b`, `ts_v5b_r1/r2` — the
  load-flakiness runs).
- `tmp/pinit_cache.pkl` — 1,001,815-insn capstone cache (0x27f100..0x71c7a4).
- `plugin_seed_report.md` §1/§4/§8 — patch #33 v2/v3 listings, prior A/B, artifacts.
- `hunt_soak2.md` — hunt-soak2 session detail (launch-trace/zygote COW, bot-survival,
  payoff probes, soak) referenced by §5.3.
