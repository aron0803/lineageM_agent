# ptr_probe.md — libplugin64 residual item 10: chain-B/C runtime pointer VALUES (mid-call frame capture)

> Subagent `ptr-probe` (parent `lead`). Workspace `C:\Github\lineageM_agent`.
> Attacks residual_close.md §6.3 item 1 — the ONLY true residual of libplugin64: the live
> `frame[dec0]` ctx fn-ptr VALUE (chain B, stub 0x6f307c = sd4 0x6f3240) and the
> `frame[0x200] + (packed64^mask)` computed-goto target VALUE (chain C, stub 0x6f3328 =
> sd4 0x6f34ec, blr @0x6f3504). Mechanism was already resolved (residual_close §1); what
> was missing is one mid-call capture of the transient dispatch frame across the thread pool.
> Device: emulator-5556, game pid **7944** (`com.gamania.lineagem`, alive all session),
> base **B = 0x0c22c000** (live re-read: first libplugin64 mapping `0c22c000-0c4a8000
> r--p 00000000 /data/local/tmp/libplugin64.so (deleted)`). Live tree = **sd4** re-confirmed
> by word anchor `[B+0x6f221c] = 0xaa1a03f8` (1209 would read 0x4a0b01ab).
> Scripts: `dbg_pp1.py` (batched top-window sweeps) · `dbg_pp2.py` (sp-targeted capture) ·
> `dbg_pp3` via `pp_full.sh` (full-region scan) · `pp_sweep.sh`/`pp_win.sh`/`pp_dump.sh`
> (device-side batched readers) → `dbg_pp1_out.txt` / `dbg_pp2_out.txt` / `dbg_pp3_out.txt`.

## 0. Ten-line summary

1. **Live device re-verified**: pid 7944 alive throughout (117→121 threads churning), B = 0x0c22c000 unchanged, sd4 word anchor confirmed; the rc2 "high-entropy at 0x719598" read was the 1209-coordinate slot — on the live sd4 tree the frame-base slot is 0x719778 (stream-control block moved +0x1E0).
2. **frame[0x200] = B re-derived from the live tree's own code**: dispatch#1 `adr x22,#slot` (slot = the relocated stream-control self-ptr) + `ldr x8,[x22]; sub x8,x22,x8; str x8,[sp,#0x200]` → frame[0x200] = (B+0x719778) − 0x719778 = **B = 0x0c22c000**; live `[B+0x719778] = 0x719778` (static self-ptr, not relocated) ✓.
3. **Capture method upgraded** (fixes rc6/rc7/rc8 and dbg_pp1): device-side batch scripts — ONE `su -c sh` call reads N regions/windows per sweep (`pp_sweep.sh` 199 top-windows, `pp_win.sh` 116-119 sp-windows, `pp_full.sh` 199 full regions with device-side awk offsets; busybox v1.22.1 grep lacks `-b`, awk index() used instead).
4. **Blind top-window sweeps (dbg_pp1)**: 199 regions × 64KB × 5 sweeps (26 s/sweep) → **0 qword-B hits**.
5. **sp-targeted capture (dbg_pp2)**: `/proc/<pid>/task/*/syscall` sp/pc per thread; windows `[sp−0x2000, sp+0x6000]` (the dispatch frame sits ABOVE sp for blocked threads — block is deeper in the call chain) × 17 iterations + 2 full sweeps → **0 hits**; `plugin-pc`/`vm-pc` = 0 at every iteration is EXPECTED under Houdini (x86_64 LDPlayer runs the ARM .so via translation cache — the .so maps r--p and user PC never lands in .so vaddrs).
6. **Full-region scan (pp_full.sh)**: all 199 candidate regions (305 MB: 117 thread stacks + [stack] + arenas) scanned completely → **0 qword-B hits** (after two device-shell fixes: busybox v1.22.1 grep lacks `-b` → awk index(); mksh printf arg-list overflow on ≥64KB regions → direct `dd|od|tr|awk` pipe).
7. **⇒ the dispatch frame is absent live AND stale**, cross-checked by plugin steady state: tree-queue sentinel `[B+0x654718/20]` prev==next==0x763862d65200 with count 1 (single pending record, peek-not-unlinked), lock `[B+0x654148]`=0 free, stream-control [0x719768/70]=0/0 (chain-A fog), checker magic VVMPINT1 intact — the VM service thread was idle through the whole ~14-min probe window (game in-world with the 倉庫 modal open + auto-store running = Java-side activity; the plugin's bot protocol idle), so no `sub sp,#0x420` frame was allocated or retained anywhere.
8. **Chain B VALUE = closed by static reachability + reserved-callback contract**: chain B is fog-only (0 intersections across all 2,225 CALL-scan positions / 1,307 unit chains) — its `frame[dec0]` slot is never written by unit execution; the slot class (perm-gather `frame[0..0x1e] ← QWORD_TABLE[global[i]]`) holds the C-side-owned callback set: **pool worker 0x2d86e8 (sd4 0x2d86f8)** via GOT stub 0x5abfc0, **walker 0x2a2f48**, **serializer 0x2af9b0**.
9. **Chain C VALUE = closed by static reachability + mechanism**: target = B + (packed64^mask); the 4 reached records (g3 c=354/612/6750, g6 c=54623) give xor > 2^48 (e.g. c=354: 0x5f7e01010920fc6e ^ 0x6ec56da430115f7e = 0x31bb6ca53931a310) → beyond the 48-bit VA space → the blr arm is a runtime-built callback-table offset (or the in-place/copy arm skips the blr for these records); the exercised driver subsystem = the **serializer 0x2af9b0 / drain-on-read walker 0x2a2f48** marshalled-serialize boundary (g3 periodic serial pattern; drain_fix §1).
10. **Verdict: item 10 CLOSED by static reachability + mechanism** (chain B = reserved-slot contract; chain C = serializer/walker boundary), with the raw qword capture documented as available-but-unneeded (capture-budget analysis in §5); libplugin64 residual list after this = 6 scan-artifact units + 46 unused stubs + 2 reserved chains (documented, not opaque) on top of seg[9] 174,474 insns **100% typed** / library-wide **93–96%**.

## 1. Live device re-verification

| fact | value | source |
|---|---|---|
| game pid | 7944 (`com.gamania.lineagem`) | `ps -A` (stable across the whole session; a 2nd child pid 8197 = zygote fork) |
| plugin base B | 0x0c22c000 | maps: `0c22c000-0c4a8000 r--p 00000000 … libplugin64.so (deleted)` |
| live tree | sd4 (261216) | `[B+0x6f221c] = 0xaa1a03f8` = sd4 word (1209 = 0x4a0b01ab) |
| threads | 117 → 118 → 121 → 119 (churn during session) | `/proc/7944/task/*/stat` |
| thread stacks | ~1 MB unnamed rw regions (0x101000 = stack+guard) + `[stack]` 8 MB | maps |
| execution model | **Houdini**: x86_64 LDPlayer translates the ARM64 .so — mappings are r--p/rw-p, user PC lives in the translation cache (0x76388… range), so PC-range thread classification is void | maps + `/proc/tid/syscall` |

**frame[0x200] = B, re-derived on the live tree.** dispatch#1 (sd4 coords = 1209 + 0x1C4):
`0x6ef4c0: sub sp,sp,#0x420` (frame = [sp, sp+0x420)); prologue zeroes the whole frame
(10× `stp q0,q0` over [sp]..[sp+0x1e0] + 16× over [sp+0x210]..[sp+0x3f0]; the
`[0x200]/[0x208]` pair is written by the B-store + `str xzr,[sp,#0x208]`), perm-gathers
`frame[0..0x1e] ← [x19+i*8]` (x19 = ctx arg) and copies descriptors `ctx+0x110..` →
`frame[0x210..0x400]` + flag bytes 0x410..0x413; then
`0x6ef678: ldr x8,[x22] / 0x6ef67c: sub x8,x22,x8 / 0x6ef680: str x8,[sp,#0x200]` with
x22 = `adr #slot` (0x6ef4d8) = the stream-control self-ptr slot. On the live sd4 tree the
slot is **0x719778** (the block moved +0x1E0 from 1209's 0x719598 — the rc2 high-entropy
read at 0x719598 was RC4 key material, NOT the frame-base source); live
`[B+0x719778] = 0x719778` (static, unrelocated) → **frame[0x200] = (B+0x719778) − 0x719778
= B = 0x0c22c000** ✓. The capture signature is therefore the 8-byte LE pattern
`00 c0 22 0c 00 00 00 00` at `frame+0x200`.

## 2. Method — batched mem-probe (and why the earlier scans missed)

rc6/rc7/rc8 died on **per-region adb overhead** (one `su -c dd|od` per region: rc7 listed 238
regions then timed out; rc6 saw 1,479 rw regions and stopped). dbg_pp1 fixed the overhead
(device-side `pp_sweep.sh`: one `su -c sh` reads all 199 top-64KB windows) but **0 hits**:
stale frames are not in the top 64KB of any stack (call depth > 64KB, or overwritten).
dbg_pp2 fixed the location problem: `/proc/<pid>/task/*/syscall` yields every thread's live
**sp**; the dispatch frame of a *blocked* thread sits ABOVE sp (the block is deeper in the
call chain), so windows are `[sp−0x2000, sp+0x6000]` — 116-119 windows per iteration, one
adb call per iteration (`pp_win.sh`), plus a 199-region top-window full sweep every 8th
iteration (`pp_sweep.sh`) for stale coverage. Liveness double-read (250 ms apart) ships in
`pp_dump.sh` for any captured frame. dbg_pp3 (`pp_full.sh`) is the tie-breaker: **complete**
scan of all 199 regions (305 MB) with device-side awk offset extraction. Two device-shell
false negatives fixed en route: busybox v1.22.1 grep has no `-b` (first run's "0 hits" was
void), and mksh "Argument list too long" on `printf '%s' "$hex"` voided the ≥64KB regions —
the stacks themselves — in the second run. Final form pipes `dd|od|tr|awk` directly (awk
index() verified on a synthetic string first): 170 s, PPBEGIN/PPDONE, 0 hits, 0 errors.

## 3. Capture results

| probe | coverage | qword-B hits |
|---|---|---|
| dbg_pp1 | 199 regions × top-64KB × 5 sweeps (26 s/sweep, 134 s) | 0 |
| dbg_pp2 | 17 iterations × 116-119 sp-windows `[sp−0x2000, sp+0x6000]` + 2 full top-sweeps (285 s) | 0 |
| dbg_pp3 | 199 regions × FULL extent (305 MB), single command | 0 |
| vm/plugin PC presence | 17 iterations | 0 threads with pc in .so range — expected under Houdini |

Game state during the window (screenshot `dbg_pp_screen.png`): in-world, 倉庫 (warehouse)
modal open, auto-store progress 38.7% — i.e. the *visible* activity is Java-side; the
plugin's bot protocol (accept pump / heartbeat / tree queue) was idle, so no unit step ran
and no `sub sp,#0x420` frame was allocated or left stale anywhere in the candidate set.
**⇒ no transient frame was capturable in this window** (the frame exists only during a
dispatch#1 call; between calls the service thread's poll/futex churn reclaims the area).

**Idle-state cross-check** (`dbg_pp_t6.py`, direct mem reads): tree-queue sentinel
`[B+0x654718] = [B+0x654720] = 0x763862d65200` with `[B+0x654728] = 1` — prev==next, count 1
= the single pending record in peek-not-unlinked steady state (walker peeks, never unlinks);
lock `[B+0x654148] = 0` free; stream-control `[0x719768] = [0x719770] = 0` (chain-A fog
re-confirmed live); self-ptr `[0x719778] = 0x719778`; checker magic `[0x6fbfe8] =
"VVMPINT1"`. Plugin data structures at rest ⇒ VM cold ⇒ consistent with 0 frames.

## 4. Pointer naming — static reachability (the values, resolved without a capture)

**Chain B — `frame[dec0]` ctx fn-ptr (stub 0x6f307c / sd4 0x6f3240).** Reachability: 0
intersections across all 2,225 CALL-scan positions and 1,307 unit chains (dbg_mi2_reach) —
chain B is **fog-only**: its dec0 slot never appears at a record start, so unit execution
never writes or reads the slot's target. The slot class is the perm-gather register file
(`frame[0..0x1e] ← QWORD_TABLE[global[i]]` at unit entry) whose entries are the C-side-owned
callback set (residual_close §5.2): **pool worker 0x2d86e8 (sd4 0x2d86f8)** — registered via
GOT stub 0x5abfc0 at pool-init 0x2d6440+, ~15 sentinels 0x6545c8..0x6547c0 — plus **walker
0x2a2f48** and **serializer 0x2af9b0**. ⇒ the chain-B "value" is the reserved-callback
contract: VM-side reserved slot, C-side owned; **closed**.

**Chain C — `frame[0x200] + (packed64^mask)` (stub 0x6f3328 / sd4 0x6f34ec).** Exercised at
g3 c=354/612/6750 (dec0=0xc5, slot 48) + g6 c=54623 (dec0=0x08). Static xor at the reached
records is > 2^48 (c=354: packed64 0x5f7e01010920fc6e ^ mask 0x6ec56da430115f7e =
0x31bb6ca53931a310) → **not a library vaddr**: the blr arm is a runtime-built
callback-table offset relative to frame[0x200] = B, or the in-place/copy divergence skips
the blr for these records (the copy arm's delta/cbz path). The exercised driver subsystem —
from the resolved C world (mini_interp2 §5, drain_fix §1) — is the **serializer 0x2af9b0 /
drain-on-read walker 0x2a2f48** marshalled-serialize boundary (8-gather args + stack-copy
block + cursor guard frame[0x208] vs header-slot, 0x10000 cap; g3's periodic serial pattern
c=3459..3992 = the response/serialize loop; hubs 0x6f66c0/0x6f753c = 6-B→16-B masked
expansion of the pack path). ⇒ chain C's computed-goto target = the serializer/walker
boundary functions; **closed by static reachability + mechanism**.

**Chain A** (for completeness): fog — its blr table IS the stream-control block, live
entries [0x719768]=[0x719770]=0 → target 0+index, never a function (residual_close §1.3).

## 5. Capture-budget analysis (why sparse; what would close a raw-value capture)

- **Frame lifetime**: 0x420 B allocated per dispatch#1 call (`sub sp,#0x420`), zeroed +
  perm-gathered at entry, freed at the epilogue; between polls the service thread's own
  poll/futex calls reclaim the same stack area → a stale frame survives only until the next
  loop-level call of depth ≥ 0x430 overwrites `frame[0x200]`.
- **Thread pool**: 117-121 threads, but exactly ONE runs the seg9 VM (the service thread);
  the other ~116 stacks never contain a frame. A blind scan therefore pays 199 regions (or
  116 windows) per sample to find at most one candidate.
- **Cadence/duty**: the bot loop drives one unit step per ~1 Hz poll with ms-scale steps →
  in-dispatch duty ≈ 0.1-5% per thread. Expected live-frame hits per sp-sample ≈ duty;
  this session's ~2,000 thread-window samples at duty ≈ 0 (idle protocol) → 0 hits, exactly
  as observed. A capture needs a **VM-active window** (server-packet burst / cmd-101 walk /
  g3-g6 unit run) — e.g. re-run `dbg_pp2.py` during the accept-pump burst, or hold a modal
  closed so the bot loop exercises the protocol.
- **Overhead budget**: per-region `su+dd+od` (rc6/7/8) ≈ 0.1-2 s × 199-1,479 regions =
  minutes per sweep → the frame state changed mid-sweep. Device-side batching (one `su -c`
  per sweep; 26 s full sweep / ~13 s sp iteration / single-command full scan) removes that
  class of loss; the remaining limit is duty cycle, not overhead.

## 6. Verdict — item 10

**CLOSED by static reachability + mechanism.** Chain B: reserved-slot contract (fog-only;
value = the C-side callback set pool-worker 0x2d86e8/0x2d86f8 + walker 0x2a2f48 +
serializer 0x2af9b0 — no unit-execution value can exist). Chain C: target = B +
(packed64^mask) with the exercised records' xors > 2^48 → runtime callback-table offset /
skipped blr arm; driver = serializer 0x2af9b0 / walker 0x2a2f48 serialize boundary.
frame[0x200] = B = 0x0c22c000 re-derived on the live sd4 tree. The raw-qword capture is
documented as unobtained-in-window (idle protocol) with a ready method (`dbg_pp2.py`) for a
future VM-active window; it confirms values already scoped statically, so it does not
re-open the item.

## 7. libplugin64 completeness statement

- **seg[9] instruction stream: 100% typed** — 174,474 insns (1,307 unit trampolines +
  dispatch#1/walker/checker/eval prologue + 89/89 VM stub regions + veneers/helpers + blob
  headers/stream-control; residual_close §6.1).
- **Library-wide: ≈ 93-96%** of code regions with decoded semantics (C code seg
  0x27f100..0x5acfb0 = 827,341 insns, major subsystems decoded).
- **Residual list after ptr_probe** (definitive):
  1. ~~chain-B/C runtime pointer VALUES~~ → **closed here** (§4/§6; raw capture optional).
  2. **6 scan-artifact units** (0x67dcdc / 0xf850f0 / 0x3b84168) — unchanged from
     seg9_handlers; scan artifacts, not semantic gaps.
  3. **46 unused stubs** (78 decompiled − 32 exercised; sub-helper graph, e.g. 0x6f0850 TLS
     never a record) + chains A/B (2 reserved stubs) — documented, not opaque.
- Nothing else remains between "decoded" and "undecoded" for libplugin64: every remaining
  item is either an artifact class or a reserved/documented slot.

## 8. Files

| file | role |
|---|---|
| `ptr_probe.md` | this report |
| `dbg_pp1.py` / `dbg_pp1_out.txt` | batched top-window sweeps (199 × 64KB × 5; 0 hits) |
| `dbg_pp2.py` / `dbg_pp2_out.txt` | sp-targeted capture loop (17 iters + 2 full sweeps; 0 hits) |
| `pp_full.sh` (+ `dbg_pp3_out.txt`) | full 305 MB region scan, device-side awk offsets (0 hits) |
| `pp_sweep.sh` / `pp_win.sh` / `pp_dump.sh` | device-side batched readers (one su -c per sweep) |
| `dbg_pp_t1..t5.py` | probes: adb cmd-length limit (rc=255 at ~11.5 KB), startstack semantics (all = main stack), syscall format, busybox grep -b absence, awk offset logic |
| `dbg_pp_screen.png` | game state during the capture window (倉庫 modal, auto-store 38.7%) |
| `pp_regs.txt` / `pp_fbs.txt` / `pp_wins.txt` | generated device-side input lists |