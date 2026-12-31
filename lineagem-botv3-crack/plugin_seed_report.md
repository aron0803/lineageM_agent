# Patch #33 report — lazy-seed of the cmd-101 UI tree (`libplugin64.so`)

- **Date / device**: 2026-12-16, emulator-5556 (LDPlayer, 1280×720@240, x86_64+houdini)
- **Target**: `decrypted/libplugin64.so` (arm64 stripped ET_DYN, 7,472,064 B) inside `assets/libplugin64.bin` (RC4-K2 wrapped)
- **APK**: `天堂M助手+1209_cracked.apk` (rebuild_apk.py + jarsigner crack.keystore/lineagemcrack), `install -r` OK
- **Goal**: when the plugin's cmd-101 tree-record count ≤ 1, re-seed the tree from the
  already-built scene (H1: the single record was seeded at plugin load, before the scene
  existed, and never refreshed); verify count > 1 in-world; dump the run-log view.

## 1. Patch design (shipped = v2; variants v1/v3/T2 tested on device)

**Insertion point** — the cmd-101 request path's mutex-trylock block at **vaddr 0x29eedc**
(reached only via `cbz x0` from 0x29eee8; walker body 0x2a2f48; unlock 0x2a2fa4).
`seedNode` = **0x2c77b8** locks the *same non-recursive* mutex internally (lock 0x2c78e4,
unlock 0x2c79a0), so the seed must run **before** the trylock → trampoline replaces the
block's first instruction (`adrp x0,#0x654000`, word `0xd0001da0` @ file 0x29aedc) with
`b <cave>` (`0x140772f8`), and the cave re-executes that `adrp` before `b 0x29eee0`.

**Cave semantics** (16–17 insns): save x0–x3; if `count = [B+0x654728] <= 1` then
`node = [[B+0x654718] + 0x10]` (first record's node); if `node != 0` → `bl 0x2c77b8`
(seedNode); restore; continue. Count > 1 → untouched (no-op fast path = 4 loads + cmp + branch).

**Cave homes tried** (all inside already-mapped RX L1, no new segments needed except v1):

| variant | cave home | phdr edit | trampoline | device result |
|---|---|---|---|---|
| v1 | L4 file gap 0x709970..0x70c000 (34-insn full save/restore) | PT_LOAD[9] filesz/memsz 0xbd970→0xc0000 | yes | exit(173) loop |
| T2 | (none) | same extension | no | exit(173) loop |
| **v2 (in APK)** | **0x44 zero-run @ vaddr 0x47babc (file 0x477abc), L1 .text padding** | none | yes | exit(173) loop |
| caveonly2 | same run, stp-based saves, no trampoline | none | no | exit(173) loop |
| one-word | single stp word at 0x477abc only | none | no | exit(173) loop |
| v3 | same run, stur/ldur saves (17 insns = 0x44 exact), no trampoline | none | no | exit(173) loop |
| **control (original .so)** | — | none | no | **survives ≥ 89 s, zero exit-173** |

**v2 cave disassembly** (capstone round-trip verified; encoders template-derived:
STP-pre from `0x2c77b8` with signed imm7, LDP-post = bit24=0 + bits[23:22]=11 from the
`ldp x20,x19,[sp,#0x70]` template @0x28a24c, CBZ64 0xB4000000, cmp64 from `cmp w0,#1`
@0x2c7880 with sf flipped):

```
0x47babc: stp  x0, x1, [sp, #-0x10]!
0x47bac0: stp  x2, x3, [sp, #-0x10]!
0x47bac4: adrp x8, #0x654000
0x47bac8: ldr  x9, [x8, #0x728]        ; count
0x47bacc: cmp  x9, #1
0x47bad0: b.gt #0x47baec               ; count>1 → restore
0x47bad4: ldr  x8, [x8, #0x718]        ; record-list header
0x47bad8: ldr  x10, [x8]               ; header.next
0x47badc: cbz  x10, #0x47baec
0x47bae0: ldr  x0, [x10, #0x10]        ; rec[0] = node
0x47bae4: cbz  x0, #0x47baec
0x47bae8: bl   #0x2c77b8               ; seedNode(node)
0x47baec: ldp  x2, x3, [sp], #0x10     ; restore
0x47baf0: ldp  x0, x1, [sp], #0x10
0x47baf4: adrp x0, #0x654000           ; re-execute overwritten insn
0x47baf8: b    #0x29eee0
```

**v3 variant** (same run, no stp at all — tests prologue-detection theories):
`stur x0,[sp,#-0x10] / stur x1,[sp,#-8] / …10 seed insns… / ldur x1,[sp,#-8] /
ldur x0,[sp,#-0x10] / add sp,sp,#0x10 / adrp x0,#0x654000 / b 0x29eee0` (17 insns = 0x44).

## 2. Packaging / integrity checks

- `rebuild_apk.py` now swaps **both** `classes.dex` and `assets/libplugin64.bin`
  (from `decrypted/libplugin64_patched.bin`).
- K2 round-trip: `rc4(K2)(patched .so) == asset` ✓; device `/data/local/tmp/libplugin64.so`
  md5 == host patched md5 (v1 `db44ca99…`, v2 `9c608983…`, pre33 `74665eea…`) ✓ →
  libload's RC4-K2 decrypt path is byte-exact.
- Differing bytes v2 vs pre33: 59 (trampoline word @0x29aedc + 16 cave words @0x477abc..0x477afc).
- No checksum gate on the plugin (only libhelper is SHA-256-gated; native_analysis §3.2);
  splitmix64 decryptor sub-tables live in RW 0x626ee0–0x6288xx, not in .text.

## 3. Pre-patch state (tree_probe, boot 01:31–02:15, pid 6403)

- `count([B+0x654728]) = 1`; list head `[B+0x654718] = 0x76386f68ed00`;
  record node `[+0x10] = 0x6f6460e8` — the node seeded at plugin load — now carries a
  children vector at +0x160/+0x168 (5 children) → **H1 confirmed**: seeded before the scene
  was built, never re-seeded while in-world.

## 4. Device timeline (post-install)

| time | event |
|---|---|
| 02:18 | v1 APK installed; bot 11494 running since 02:19 (v1 asset copied at its start) |
| 02:20–02:28 | bot run-loop stuck in `AuthService.sendAuthSync` → `poll` (auth server linkapi.gdlmg.net half-dead; OkHttp SSL resets); yellow-star started, no game |
| 02:28:57 | auth poll times out → bot launches game → **exit(173) relaunch loop** (~4 s/instance) begins; continues through v1→T2→v2 pushes |
| 02:36 | v2 APK installed (kills bot 11494); v2 .bin pushed; game keeps looping |
| 02:41–02:49 | bot 5123 relaunch + choreography; second auth stall (~8 min); v2 loops again |
| 02:49:40 | **control**: original .bin pushed → game pid 13310 survives ≥ 89 s, 0× exit-173 |
| 02:52–03:00 | caveonly2 / one-word / v3-caveonly3 / w@0x300000 probes: loop or no-launch |
| 03:00–03:16 | bot 30442 + third auth stall; game pid 1081 up ~03:16 with v2 .bin |
| 03:17+ | bot UI resets (ball gone); run-log view not reachable; probes end |

**exit(173)** = clean self-exit (`Zygote: Process N exited cleanly (173)`), ~4.2 s after
start, right after the plugin dlopens **successfully** (`native_bridge3_loadLibraryExt`
completion line present) and `liblineage_sharedcpp.so` loads; the bot's m4626 mismatch loop
relaunches the activity → the ~4 s loop. No tombstone, no native crash.

## 5. Byte-sensitivity finding (open question)

A/B in the same minute, same bot: original survives; **every** modified .so loops —
including *dead-code-only* changes (caveonly2, one-word). A single dead stp word at the L1
padding offset 0x477abc reproduces the loop; stur-based v3 does not avoid it; the phdr-only
extension (T2) also loops. Ruled out: RC4/K2 (md5-exact), plugin checksum gate (none),
decryptor sub-table overlap (RW-only), strace capture (attach produced empty output),
 houdini segment validation of the extension (v2 has no extension yet loops).
**Unresolved**: which consumer is sensitive to .text padding bytes (candidate: a function/
padding scan in libAK or the plugin VM). Consequence: the lazy-seed code is in place and
loads, but the game never stays up long enough (in-world) for the bot's cmd-101 poll to
reach the walker during this session → **count still 1; seed not yet observed firing**.

## 6. Run-log view

Not captured this session: the bot's MainActivity kept re-entering its splash "checking for
new version" state (network half-dead), the floating ball disappeared after ~03:17, and
`uiautomator dump` returns a null root on the custom splash/settings views (only the version
stamp text node dumps). Logcat-based run-log lines captured instead: repeated
`W .lineagem.botv: Unknown chunk type '200'.` (×10, 02:20:28) and SIGQUIT thread-dump
notices; **no hunting lines** (`開始掛機（%s）` / 記錄掛機中心 / 切換掛機點 …) because the
bot never left its management loop (game not in-world). Per botloop_analysis §9.5 those
lines appear only when actually hunting → full unfreeze still unverified.

## 7. Next steps (suggested)

1. Isolate the .text-padding sensitivity: single word at a second .text offset (test was
   started, window missed the game launch); if all .text bytes are fatal, hunt the verifier
   (libAK function scan / VM operand read) or move the cave to a non-.text mapped-RX home
   (needs a runtime mprotect or a new PT_LOAD that survives houdini).
2. Once the game stays up: re-run `tmp/p33_state.sh` (count at `[B+0x654728]`, list head,
   record-node dump) after in-world + a cmd-101 poll; expect count 2 (seeded record +
   re-seed) or > 1.
3. Re-attempt the run-log view (設定 → 使用說明 → 查看運行日誌, edt_log_history) in a
   network-healthy window; look for 開始掛機 lines.

## 8. Artifacts

- `decrypted/libplugin64_pre33.so` (backup), `decrypted/libplugin64.so` (v2 patched),
  `decrypted/libplugin64_patched.bin` (K2 blob in APK)
- `tmp/p33_patch.py` (v1), `tmp/p33_patch2.py` (v2), `tmp/p33_patch3.py` (v3),
  `tmp/p33_variants.py` (T2/T3), `tmp/p33_cave_scan.py` (zero-run scan)
- `tmp/p33_state.sh` (globals/count probe), `tmp/p33_gp.sh` (game-pid probe),
  `tmp/p33_trace.sh` (ANR thread stacks), `tmp/p33_ex.sh` (exit-173 strace attempt)
- `tmp/libplugin64_{orig,caveonly,one,caveonly3,tramp,w300000}.bin` (device test blobs)
- Screenshots `p33_s0..s11.png`; probes `p33_s5.png` etc. under workspace root.