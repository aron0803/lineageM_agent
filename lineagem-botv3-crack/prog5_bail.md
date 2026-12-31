# prog5_bail — why libhelper **prog5** makes zero socket syscalls today

**Task** (lead delegation): explain why prog5 (`nativeSendRequest`, pool 0x780d90, 3235 recs,
TBL idx5, K1=0xC8/K2=0x09, interpreter 0x438000, wrapper 0x12b2e0, thunk 0x59c2f0) bails in its
preamble **before** `socket()` at rec983 — zero socket syscalls today — while *yesterday* it
connected `@lmv3eng` at ~1 Hz (gate_hunt.md: bot 25574 / thread 25829, 115 B request → 95 B
response → close, ~1.05 s cycles).

**Env**: Windows + pwsh; adb = `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`;
**two emulators attached → always `-s emulator-5556`**. libhelper =
`native\lib_x86_64_libhelper.so` (pool file offset **0x770d90**; rec *i* @ 0x770d90+56·*i*;
56-byte records; XOR keystream `((K2·(i·56+p)+K1)&0xff)`). Python 3.11 + capstone.
Device: LDPlayer x86_64, bot `com.lineagem.botv3`, game `com.gamania.lineagem`.

**Scripts / outputs** (all under `tools\`): `dbg_p5a.py` (opcode census + rec0-982 decode +
global footprint + cond census → `dbg_p5a_out.txt`), `dbg_p5b/c/d/e.py` (instrumented runs),
`dbg_p5f.py` (gate matrix → `dbg_p5f_out.txt`), `dbg_p5g.py` (frame dump @rec240-247),
`dbg_p5h.py` (full record-visit sequence + event trace → `dbg_p5h_out.txt`), `dbg_p5i.py`
(gate matrix b0×e0 → `dbg_p5i_out.txt`), `dbg_p5j.py` (flags/r0 dump @rec246-268 →
`dbg_p5j_out.txt`). Device: `tmp\p5_strace.sh`, `tmp\p5_strace2.sh`.

---

## §0 — 10-line summary

1. prog5 is **not** dying at the rec975-982 timestamp gate first — it exits even earlier, at
   **rec2002/2063**, via the **rec252-261 string gate**: `r0 = [0x4330b0] & 1` → 0 → rec254
   (JE) taken → rec259-260 keep r0 = 0 → rec261 (JE) taken → **2002 → 2063 EXIT**, never
   reaching rec975/socket.
2. **G1 = rec252-261** (`[0x4330b0]&1` / `[0x4330b8]`): today `[0x4330b0] = 0` and
   `[0x4330b8] = 0` in **both** the long-running bot (pid 5123, 19 min) and the fresh bot
   (pid 30442) → gate closed → early exit. Emulator (real interpreter) reproduces exactly.
3. **G2 = rec975-982** (`[0x4330e0]` vs 5001): `[0x4330e0] = 0x1A27B0E225B ≈ 1.797e12 ≥ 5001`
   today → rec982 (JGE) would bail to the null path — but G1 exits first, so G2 is *dormant*
   today. `[0x4330e0]` is a **wall-clock ms/1000 timestamp** written by prog3 rec1936 /
   prog4 rec2687 (AAsset block) + the x86 init block — always ≈1.8e12 after the first write.
4. **Device evidence**: 15 s strace of all 25 bot threads → **zero** `@lmv3eng`/AF_UNIX dials
   from prog5 (only prog29's 1 Hz `connect(27042)=ECONNREFUSED` + `fwmarkd` AF_UNIX). The
   main-thread 5 Hz `recvfrom(63)` poll loop **is** alive (m3928 poll works — m4402fix intact).
5. **Fresh start does not revive prog5**: force-stop + `airplane_mode_on 1→0` + monkey start
   (pid 30442) → at T+6 min still 15 threads, idle, strace 0 lines (run loop not yet started);
   globals identical (`b0=0, e0=1.8e12`) → **revival is event-driven, not process-start driven**.
6. **Yesterday's dial requires** `[0x4330b0]` odd (G1 open) **and** `[0x4330e0] < 5001` (G2
   open, i.e. the AAsset/initialize timestamp writer had **not** run yet). Today both flipped.
7. **Writer map**: `[0x4330e0/e8]` ← prog3 rec1936 / prog4 rec2687 / x86 init block
   (0x14432b/0x144336, via `0x145130` = `gettimeofday`-based ms/1000). `[0x4330c8]` ←
   **prog 0x7ad240 rec106** (Abf store; built the "9"/"0"/ptr object in the old bot).
   `[0x4330b0]/[0x4330b8]` ← **no writer found** (records: all loads; x86 rip-rel: no stores;
   only `lea` refs) → read 0 in every observed process → G1 is effectively opaque-false today.
8. **Fix candidate (byte patch, K2 asset)**: rec261 `pl[1]` @ **0x7746A9** `0xAD→0xA9`
   (cond 0x04 JE → 0x00 never) forces the main path (rec262); rec982 `pl[1]` @ **0x77E461**
   `0x2C→0x21` (cond 0x0d JGE → 0x00 never) forces the dial (rec983 socket). Keystream bytes
   0xA9 / 0x21. (Single-patch alternatives noted in §5.)
9. **Fix candidate (re-init sequence)**: keep `[0x4330b0]` odd **and** dial before the first
   `[0x4330e0]` write — i.e. trigger the string-builder (prog 0x7ad240 / the 0x142de0
   constructor registered via the 0x3e578 table) before prog5's first call, and defer the
   AAsset/initialize timestamp write. This is the "candidate (b) prog4/FVS.initialize state"
   reading: both gates read the **same struct block 0x4330a0-0x433160** that
   initialize/heartbeat/the string constructor write.
10. **"rec 0xb9" dependency (option e)** = emulator artifact, not a program gate: the old
    `bad insn @0xb9` death was `jmp 0` (null JNI continuation) before the IFACE-table fix;
    with the fix the VM runs rec0→2063 cleanly. Not (a) network state (fwmarkd OK), not (c)
    t1/t2 (continuation tables intact), not (d) fd/errno (no socket attempted).

---

## §1 — Record encoding recap (solved earlier; confirmed here)

- `pl[0]` = KEY into the 256-byte kw window `data[pool_off-0x108 : pool_off-8]`; **op =
  kw[pl[0]]**. `pl[1]` = **CJMP/JMP condition byte**. `f0` u32 @ `pl[0x34]`.
- Operand fields A@4, B@0x14, C@0x24: `t = pl[bo]`, `w = pl[bo+1]>>8`, `reg = pl[bo+2..4]`,
  `q3 = qword@bo+8`, imm @bo+0xc.
- Types: t1 = reg, t2 = imm, t3 = `[reg+disp]`, t5 = fn ptr (PLT/wrapper), **t4 = absolute
  global addr G[q3]** (reg field = 255 dummy), t0 = null.
- **STORE (0xf9): A = dest, B = src** → B = t4 means LOAD from G; A = t4 means STORE to G.
  **Abf/A7f/Acf/Af1 with A = t4 also store** (the shared applier writes the result to A) —
  this is how prog 0x7ad240 rec106 writes `[0x4330c8]`.
- Condition bytes (handler @0x43c4d0; flags word @frame+0x80): `0x00` never, `0x01/0x05` JNE,
  `0x02` JC, `0x03` JNC, **`0x04` JE/JZ**, `0x06` ZF|CF, `0x07` !(ZF|CF), `0x08` JS, `0x09`
  JNS, `0xa` JP, `0xb` JNP, **`0x0c` JL (SF≠OF)**, **`0x0d` JGE (SF==OF)**, `0xe` JLE, `0xf` JG.
- Interpreter: binary-search dispatch @0x438f70+ on r9d = op; CALL handler @0x43b56d+; CMP
  applier @0x43c3b0 (sets ZF/CF/SF/OF/PF in the frame flags word); operand resolver @0x43c0c0
  (t4 with reg=255 → absolute q3). Frame = the VM register file (r0..r15 ↔ rax..r15 slots);
  `[frame+0x80]` = flags; `[frame+0x88/0x98]` = CALL continuation plumbing.
- **Thunk 0x59c2f0** (prog5): saves regs+xmm, sets `frame[0x90/0x98]`, `frame[0x88] =
  0x6f70e8 - [0x6f70e8]` (= 0 on device), then `rdi = frame; rsi = 0x780d90 (pool);
  edx = 0xca3 (3235); ecx = 0; r8 = 0x8909b0 (t1); r9 = 0x8910b8 (t2); call 0x438000`.
  **Correction to snr_analysis.md**: the tables the interpreter actually uses are
  **t1 = 0x8909b0, t2 = 0x8910b8** (hardcoded in the thunk), *not* 0x891910/0x8920b8 (those
  are the Y-block metadata pair). t1[k] = continuation stubs (t1[2] = 0x12b739 = the resume
  point after rec247's JNI call); t1[0] = 0 (slots start at 1).
- **CALL mechanism**: interpreter loads the target (JNI fn via `[r0+off]`, or PLT/wrapper ptr),
  stores `frame[0x88] = target`, `frame[0x98] = t1[slot]`, jumps to target; the target's `ret`
  pops `t1[slot]` → VM resumes after the CALL record. (The ~180 stubs @0x59c5ab-0x5b7f77,
  0x2f2 apart, are prog5 **resume-from-record-N** thunks passing `ecx = N` to entry 0x43b690.)

## §2 — Preamble gate decode (rec 0-982) and the two failing gates

Full rec0-982 decode in `dbg_p5a_out.txt` / `dbg_snr5_prog5_allrecs.txt`. Gate map:

| recs | what | today's verdict |
|---|---|---|
| 0-9 | A8e prologue: save r5/r4/r15/r14/r13/r12/r3; `r4 = 0x118`; spill `[r5-0x130]=r2`, `[r5-0xe0]=r7` | runs |
| 10-13 | `r2=[0x433118]; r0=[0x43311c]; CMP r0,10; CJMP→125 cond=0x0c (JL)` — **opaque predicate**: `[0x43311c]` is never written (BSS 0, 284 record loads + 510 x86 loads, **0 stores**) → 0 < 10 always → **skip rec14-124** | taken (skip) |
| 14-124 | SSO/string frame-setup variant A — **skipped** by rec13 | — |
| 125-242 | frame-setup variant B (the executed one): A7f/STORE chain computing stack slots from `r4 = 0x118`; ends `r0 =` a stack address | runs |
| 243-246 | spill r0/r7/r6; `r0 = [r0+0]` → r0 = IFACE (0x3000100) | runs |
| 247 | `CALL [r0+0x548]` = **GetStringUTFChars** (JNI idx 169) → chars ptr (JSTR in emu) | runs |
| 248-251 | spill/deref chain (r0 = chars) | runs |
| **252-261** | **G1 — the string gate**: `r0 = (byte)[0x4330b0]; r0 &= 1; CJMP→259 (JE)`; alt path `r0 = qword[0x4330b8]; r0 &= r0; CJMP→262 (JNE); JMP→2002`; taken path `Acf r0,1; Abf r0,r0; CJMP→2002 (JE)` | **CLOSED** → 2002 |
| 262-345 | main path: CALL 0x16b280/0x1632a0/0x163ad0/strlen/0x167350/0x1643d0; `r0=[0x4330b0]` again @rec334; SSO checks | **not reached** |
| 298-306 | `CALL 0x145070` (state machine A); CMP 0xb; `CALL 0x1d41f0` (prog27) | not reached |
| 309-322 | `CMP r0,0xa; CJMP (JL)` opaque gates on `[0x433110]`-family | not reached |
| 336-343 | `CALL 0x1d4530` (prog28); syscall(102=getuid), syscall(39=getpid) | not reached |
| 347-399 | string helpers 0x359b50/0x35d8a0/0x358a40/0x3bba80 + CMP-0xa gates | not reached |
| 931-945 | CMP-0xa gates; `CALL 0x13ad00`; JMP→970 | not reached |
| **975-982** | **G2 — the timestamp gate**: rec975 `CALL 0x145130`; rec976 `r1 = r0`; rec977-979 `r0=[0x433118]; r0=[0x43311c]; CMP r0,10` (noise); rec980 `r1 = [0x4330e0]` (**overwrites** the saved result); rec981 `CMP r1, 0x1389 (5001)`; rec982 `CJMP→1045 cond=0x0d (JGE)` | **dormant** (G1 exits first); would bail (`e0 = 1.8e12 ≥ 5001`) |
| 983-992 | `r7=1; socket(1,1,0)` AF_UNIX; fd==-1 check → CJMP→1045 (JE) | **not reached** |

**G1 detail (the decisive gate).** `rec252: r0 = (byte)[0x4330b0]; rec253: r0 &= 1` → flags
ZF = (r0 == 0). With `[0x4330b0] = 0` (today, both bots): ZF=1 → **rec254 (cond 0x04 = JE)
taken → 259**. rec259 `Acf r0, 1` (shift/AND applier → 0), rec260 `Abf r0,r0` (→ 0, ZF=1) →
**rec261 (cond 0x04 = JE) taken → 2002** → rec2002-2063 = ReleaseStringUTFChars +
NewStringUTF + register-restore (A9e ×6) + **rec2063 EXIT** — the "return empty result, no
dial" path. Emulator record-visit sequence (dbg_p5h): `0-13, 125-254, 259-261, 2002-2011,
2015-2027, 2052-2063` — confirms G1 exits before rec262 and before rec975.

For the main path (rec262) yesterday, **either** `[0x4330b0]` odd (rec254 JE *not* taken →
rec255: `r0 = [0x4330b8]`; if `[0x4330b8] ≠ 0` → rec257 JNE taken → 262) **or** rec259-260
producing r0 ≠ 0 (they don't — Acf/Abf give 0). So yesterday: `[0x4330b0]` odd **and**
`[0x4330b8] ≠ 0`.

**G2 detail.** `0x145130` = `gettimeofday(&tv)` → returns `tv_sec*1000 + tv_usec/1000`
≈ wallclock_ms/1000 ≈ **1.797e12** on device (Dec 2026). rec980 loads `[0x4330e0]` (the
*last written* timestamp, **not** rec975's fresh result — rec976's save is dead code, an
OLLVM artifact). rec981 CMP vs 5001; rec982 JGE → bail if `[0x4330e0] ≥ 5001`. Today
`[0x4330e0] = 0x1A27B0E225B` → would bail. The only way G2 passes is `[0x4330e0] = 0` (BSS,
before any write) — i.e. **yesterday's dial window preceded the first AAsset/initialize
timestamp write**.

## §3 — Device evidence (emulator-5556)

**Globals read via `su 0 dd /proc/<pid>/mem`** (bias from `/proc/<pid>/maps`; the struct lives
in the anonymous BSS gap just past the rw-p mapping, vaddr 0x433000-0x438000):

| global | old bot (5123, 19 min) | fresh bot (30442, T+15 s and T+75 s) | meaning |
|---|---|---|---|
| `[0x4330b0]` (G1 byte) | **0** | **0** | G1 input — never written |
| `[0x4330b8]` (G1 qword) | **0** | **0** | G1 input — never written |
| `[0x4330c8]` | **0x39 ('9')** | 0 | string object — prog 0x7ad240 ran (old) / not yet (fresh) |
| `[0x4330d0]` | **0x30 ('0')** | 0 | string object |
| `[0x4330d8]` | **0x76388a391600** (ptr) | 0 | string object |
| `[0x4330e0]` (G2) | **0x1A27B0E225B** ≈1.797e12 | **0x1A27B13FDB6** ≈1.797e12 | timestamp — written early in every process |
| `[0x4330e8]` | 0x1A27B0DD83D (≈e0−19 s) | 0x1A27B13FEAC (≈e0−3.85 s) | second timestamp |
| `[0x4330f0]` | 1 | 0 | heartbeat counter |
| `[0x433118]/[0x43311c]` | 0 / 0 | 0 / 0 | opaque-predicate globals (never written) |
| `[0x433148]/[0x43314c]` (G1/G2 of 0x145130) | 0 / 0 | 0 / 0 | state-machine inputs (never written) |

**strace (15 s, all threads)** — old bot 5123 (`p5_strace.sh`): 536 lines; thread 5361 =
prog29's 1 Hz `socket(AF_INET) + connect(127.0.0.1:27042) = ECONNREFUSED` plus
`socket(AF_UNIX) + connect(/dev/socket/fwmarkd) + recvfrom(4)`; main thread 5123 = 5 Hz
`recvfrom(63, …, MSG_DONTWAIT) = 104` (the m3928 poll loop — **alive**). **Zero `@lmv3eng`
connects, zero prog5 AF_UNIX dials.** Fresh bot 30442 (`p5_strace2.sh`): **0 lines / 15 s**
(16→15 threads, idle — run loop not yet started at T+6 min).

**Game-side state**: `com.gamania.lineagem` = pids 28830/28849; **no `lmv3eng` in
/proc/net/unix**; **no 27042 listener** (hence ECONNREFUSED). So even a revived prog5 would
find no `@lmv3eng` server today — the server registration is also event-driven.
**Airplane mode**: was `1` → set `0` (`settings put global airplane_mode_on 0`) before the
fresh start, per task.

## §4 — Writer map for the struct block 0x4330a0-0x433160

Complete scan (all 31 programs' records × A/B/C fields × t4; all x86 segments rip-relative;
RELA relocs; init_array):

- `[0x4330e0]` ← **prog3 (0x72b808 heartbeat) rec1936** (A=`t4`, after rec1935 `CALL
  0x145130`, inside the AAsset block rec1915-1949), **prog4 (0x74d528 initialize) rec2687**
  (same pattern, AAsset block rec2661-2672), **x86 init block** @0x14432b (`call 0x145130;
  mov [0x4330e0], rax`). All store ≈1.8e12. Read by prog5 rec980 (G2).
- `[0x4330e8]` ← prog1 (0x7019e8) rec2275, prog3 rec1525, prog4 rec2276, x86 init block
  @0x144336. Read by prog3 rec1520.
- `[0x4330f0]` ← prog3 rec1937/1939 (w=1 byte).
- `[0x4330c8]/[0x4330d0]/[0x4330d8]` ← **prog 0x7ad240** (the string builder, 796 recs):
  rec106 `Abf A=t4 [0x4330c8]` (store!), rec108/125/131 load `[0x4330d8]`, rec109 loads
  `[0x4330d0]`, rec128/134 `0xe9` ops on `[0x4330c8]`. Read by prog4 rec2828. **Ran in the
  old bot** ('9'/'0'/ptr present), **has not run in the fresh bot** (all zero at T+75 s) →
  its trigger is a later event, not process start.
- `[0x4330b0]` ← **no writer**: prog5 rec252/rec334 (loads), prog 0x7ad240 rec600 (load),
  x86 `lea rsi,[0x4330b0]` @0x1442f2 (init block, passed to `__cxa_atexit` as a destructor
  arg). **`[0x4330b8]`** ← prog5 rec255 only (load). → **G1's inputs are never written** →
  read 0 in every observed process → G1 opaque-false today.
- `[0x433118]/[0x43311c]` ← 284 record loads + 510 x86 loads, **0 stores** (the rec12-13 /
  DT_INIT opaque predicates). `[0x433148]/[0x34c]` (G1/G2 read by `0x145130`/`0x145070`) ←
  ~104/106 loads, **0 stores** → stay 0.
- The x86 **init block** (0x1442e8-0x14434e, part of the OLLVM-flattened function @0x142de0 —
  a `strlen`-based std::string constructor, referenced only via the descriptor table
  **0x3e578 = {8, 0x142de0, 0x3ef808}**): writes `word [0x4330ae] = 0`, `word [0x4330c6] = 0`,
  `[0x4330e0]/[0x4330e8]` = two `0x145130` timestamps, and registers `__cxa_atexit(0x357fd0,
  &obj@0x4330b0/&obj@0x4330c8, r14)` destructor pairs. `0x357fd0` = `test byte[rdi],1;
  jne; mov rdi,[rdi+0x10]; jmp free-ish` (a string destructor).

**The open item**: yesterday's dial requires `[0x4330b0]` odd + `[0x4330b8] ≠ 0`, but no
static writer exists for them. Most likely an **indirect (pointer-resolved) store** from the
C++ string-construction family — the 0x142de0 constructor (via the 0x3e578 table) or prog
0x7ad240's builder — whose trigger fired in yesterday's bot but not (yet) in today's. This is
consistent with option **(b) prog4/FVS.initialize state**: both gates read the same struct
block that initialize/heartbeat/the string constructor write.

## §5 — Fix candidates

**(i) Byte patch in the K2-encrypted asset** (two cond-byte neutralizations; plaintext →
stored byte given the keystream):

| what | rec | pl[1] file offset | stored now | patch to | effect |
|---|---|---|---|---|---|
| G1 exit gate | rec261 | **0x7746A9** | 0xAD (cond 0x04 JE) | **0xA9** (cond 0x00 never) | rec254 taken → 259-260 → rec261 never → **fall through to rec262 main path** |
| G2 timestamp gate | rec982 | **0x77E461** | 0x2C (cond 0x0d JGE) | **0x21** (cond 0x00 never) | rec981 CMP → rec982 never → **fall through to rec983 socket(AF_UNIX)** |

(Keystream bytes: rec261 ks = 0xA9, rec982 ks = 0x21; new stored = 0x00 ⊕ ks = ks.)
Single-patch alternatives: rec254 cond 0x04→0x00 alone still exits (rec255-258 → 2002 because
`[0x4330b8] = 0` → rec257 JNE not taken); rec255→non-zero alone doesn't help (rec254 jumps
past it). So **rec261 + rec982 are the minimal pair** that forces dial with today's globals.
Optionally also rec257 cond 0x05→0x00 if you patch rec254 instead.

**(ii) Re-init sequence (no patch)**: make `[0x4330b0]` odd **and** dial before the first
`[0x4330e0]` write — i.e. trigger the string builder (prog 0x7ad240 / the 0x142de0
constructor) before prog5's first `nativeSendRequest`, and defer the AAsset/initialize
timestamp write (prog3 rec1936 / prog4 rec2687) past the first dial. Then G1 opens
(`b0` odd, `b8 ≠ 0` → rec257 JNE → 262) and G2 opens (`e0 = 0 < 5001` → rec982 not taken →
rec983 socket). This is the "yesterday" state.

**(iii) State-order note**: because G1 exits at rec2002/2063 *before* rec975, patching only
G2 (rec982) would have no effect today — G1 must open first (or be patched, as in (i)).

## §6 — Cross-references

- **gate_hunt.md** — yesterday's alive window (bot 25574 / thread 25829, 1 Hz
  connect(@lmv3eng), 115 B → 95 B → close, ~1.05 s cycles; server in the GAME process;
  "port slot 0", struct[+0x20] = "lmv3eng" SSO). Today's strace shows the same bot shape but
  **no `@lmv3eng` in /proc/net/unix** and **27042 = ECONNREFUSED** → the game-side server
  registration is also event-driven and currently absent.
- **snr_analysis.md** — prog5 = pure AF_UNIX one-shot; "rec981 CMP 5001 / 5001 = not-ready
  sentinel" → confirmed: G2 bails iff `[0x4330e0] ≥ 5001`, and `[0x4330e0]` is a wall-clock
  timestamp (never < 5001 once written). **Correction**: the interpreter's continuation tables
  are t1 = 0x8909b0 / t2 = 0x8910b8 (thunk-hardcoded), not 0x891910/0x8920b8.
- **tree_probe.md (N2)** — the m3928 poll loop (main-thread 5 Hz `recvfrom(63)`) is alive in
  both bots today; prog5's silence is *not* a poll-loop failure (m4402fix patch #32 intact).
- **m4402fix_report.md §4-6** — patch #32 made m3928 poll every second; prog5 still silent →
  consistent: the poll fires, prog5 runs, G1 exits at rec2002 before any socket.

## §7 — Emulator methodology (dbg_p5f-j)

`emu17x86.py` (x86-64 capstone emulator) with the dbg_snr4-style setup (VM = 0x3000000,
IFACE = 0x3000100, ENV = 0x3001000, ENVFT = 0x3001100, ret @0x438060, GOT fill, stack
0x2000000+0x600000). Two fidelity fixes were required to get past rec247:
1. **IFACE function table**: the VM's r0 at rec247 = IFACE (0x3000100), so the JNI fn table
   must live **at IFACE** (`IFACE + i*8 = CB + i*0x100`), not only at ENV/ENVFT.
2. **frame-rax**: entry `rax = P` with `[P] = ENV` (the rec243-246 chain derefs through a
   stack slot; with rax = 0 the old runs died at rec247 `jmp 0` → the "bad insn @0xb9"
   artifact = rip 185 garbage-walk).

With those, the VM runs rec0→2063 deterministically. Gate matrix (dbg_p5i): priming
`[0x4330b0]`/`[0x4330e0]` in isolation never produced a `socket()` hit — because G1's taken
branch (rec254→259→261→2002) dominates regardless of `e0`, and `b0 = 0x39` still routes
through rec259-260 (Acf/Abf → 0) → rec261 → 2002. Only the **cond-byte patches** (§5-i) or
the **re-init sequence** (§5-ii) reach rec983. Flags dump (dbg_p5j) at rec252-261 confirms:
rec253 sets ZF=1/PF=1 (r0 = 0 & 1 = 0), rec254 JE taken, rec261 JE taken (r0 = 0) → 2002.