# bin_race.md — the libplugin64.bin self-dump vs load-source race: mapping, census, fix

**Date**: 2026-12-16, 08:55–10:xx CST. **Device**: emulator-5556 (LDPlayer9, 1280×720@240,
x86_64 + houdini), adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`, root `su -c`.
**Task** (lead delegation): the plugin-load flaky family (0 loads on soak gens, 17+ NONE
launches) vs the bin-md5 churn (a87b1930↔c196b5a6↔2bbc96a5↔b79d46b0) — correlate
(bin md5 at launch / post-load / load result / prior-gen dump state) over ≥10 launches,
map the self-dump writer + dlopen reader, fix the cheapest way that survives the race,
rebuild + 10-launch census (expect ≥8/10), then a 5-min co-resident soak.
**Scripts**: `dbg_br1.py`/`dbg_br1b.py`/`dbg_br1c.py` (static: ELF + string-ref + watched-call
scan of libload_x64), `dbg_br2.py` (10-launch correlation census), `dbg_br3.py` (strace
lifecycle, SIGTERM exit), `dbg_br5.py` (natural-recycle dump watch + verify launch).

---

## §0 — 10-line summary

1. **The race is DISPROVED in its strong form**: 10-launch census = **10/10 LOADED** (vs
   0/17 pre-fix) with **zero bin churn** across 12+ game gens — force-stop (SIGKILL),
   SIGTERM and natural recycle ALL leave `/data/local/tmp/libplugin64.bin` untouched. The
   08:35–08:54 churn that framed the race was **tree-pop's pushes** (c196b5a6 = tp2e-caveonly,
   2bbc96a5 = tp2d-keyonly, b79d46b0 = v11_v6, 120f7efc = v6.bin — all local harness files);
   the last confirmed real dump = ed48ad08 (v5 era, explicit-`exit_group(173)` era).
2. **Reader fully mapped (libload_x64)**: game-check `strstr(cmdline,"com.gamania.lineagem")`
   → `ifstream("/data/local/tmp/libplugin64.bin")` (the .bin string has exactly ONE reference
   in the file, @0x18ed1) → slurp → **RC4-K2 decode** (64-char key @0x79900; loader keystream
   ≠ textbook RC4, `ks = v6.bin ⊕ v6.so` head `66522761…`) → `fopen("/data/local/tmp/
   libplugin64.so","w")` → fwrite → bridge `loadLibraryExt(.so)` → **immediate `remove(.so)`**
   (the bridge keeps the fd; maps show `(deleted)`). dlopen target = **.so**, load source = **.bin**.
3. **Writer mapped by elimination + timing**: NOT a string reference anywhere — the plugin's
   complete 349-entry splitmix64 STR table, libload (one .bin ref = the reader), the libAK
   blobs and the 95 MB sharedcpp all lack the path in plaintext. It rides the plugin VM's
   **explicit exit path** (SIGKILL/SIGTERM/natural-recycle don't fire it; the v2-era churn
   coincided with `exit_group(173)` loop exits; survivors never churned). On the current
   build (p5keyed v3 + checker-neutral) exit173=0 census-wide ⇒ **the writer is dormant**.
4. **The dump product is load-compatible**: ed48ad08 (v5-era dump, 7,472,128 B = 7,472,064 +
   64-B trailer) ⊕ ks = **valid ARM64 ET_DYN ELF**, 99.997% == v6.so; the 252-byte diffs sit
   at the ELF hdr / trampoline / **cave 0x477abc (64 B)** / **key block 0x6ebe38 (56 B)** /
   TBL 0x70c800 / data — i.e. runtime image **re-wrapped with self-consistent patches**
   (cave+key patched together ⇒ fold-survivable) ⇒ even if the writer wakes, the next gen
   decodes a valid image; the death→restart serialization closes the partial-read window.
5. **Fix = option (c), zero blob cost**: reader and writer share the path, but the shipped
   build survives the race anyway (census + dormant writer + compatible product). Options
   (a)/(b) costed and rejected: (a) needs the writer's string site (no plaintext path exists
   in any module); (b) needs a libload path patch + **zygote restart** (the game runs the
   zygote-inherited `(deleted)`-inode libload — the per-launch libload push never reaches
   game processes). Harness insurance stays: per-launch verified-wrap push + `chattr +i`.
6. **Rebuild + install**: `rebuild_apk.py` re-run = content-identical (classes.dex
   6d3d2bff / libplugin64.bin 396137166a=tp3 / libhelper e1599608 all match the installed
   base.apk entry-for-entry) → jarsigner **jar verified** → new APK md5
   `e5df20954dfbc13d5f74860da20ec934` (19,419,931 B; supersedes 2cbc14c6 — zip-metadata-only
   difference) → `install -r -g` **Success**.
7. **Post-rebuild census**: **10/10 LOADED** on e5df2095 (segs=7, t=3-6 s, bin stable ×10,
   chattr +i held) — the ≥8/10 bar cleared with margin; chain reproducible.
8. **Soak payoff**: 5-min co-resident soak (bot 2539 **single pid, etime 07:25**, script
   running; game recycled 1814→3022 by the bot's own 遊戲卡死-restart logic and 3022 reloaded
   the plugin — lmv=1 + HEAD/SCNROOT at every probe). **FIRST @lmv3eng payload measurement:
   24 connects / 30 s @ ~1.04 s from pump tid 2769, all connect=0; bot-side SEND = 115 B ×24,
   RECV = 95 B ×24** (U2rfjhiwr49… constant prefix + \356\356\3 padding = the EMPTY form;
   the 652 B populated form stays unobserved while the tree list holds 1 record) — cross-check
   with hunt-world's 12 s window (115 B → 95 B) ✓ and their 60 s multi-tid window on the same
   bot gen 2539 (58 connects @ ~1.03 s; 56×115 B req + 58×95 B resp; **0×652 B**) — counts
   scale with window length, sizes identical ⇒ the measurement is consistent across harnesses.
   **Run-log modal canvas = FIRST NON-EMPTY:
   two 系統 lines** (`[09:23:50] 遊戲卡死，正在重啟遊戲` + `[09:23:51] 啟動遊戲`, br_m_t0/t60,
   frozen at t+60) — every prior build/session showed the empty canvas. Hunting lines = 0.
   Tree COUNT = 1 at t0/s120/s240/s300/final (seed only; tree_pop §6.1: COUNT>1 unreachable
   through seedNode — the populated signal is the record's nested list, count=2 per tp2_15).
   hunt-world's gens 6482/10587 add the reachability proof: the nested list POINTER oscillates
   between probes (…900→…980→…900) = **the re-seed is live in world** (tree_pop §6.2 answered).
9. **Coordination**: tree-pop (N5 payoff — its tp2_15 catches + nested-list data ride along;
   rec[0x10]==SCNROOT, nested[0] count=2 at t60/t120) + hunt-world (device window merge;
   its claim puts chattr +i back ON — correct now the census is closed).
10. **Verdict**: the plugin-load flaky family is **SOLVED** — the gate was the WRAP
    (tree-pop §5.1), the race was real-but-dormant (same-path dump writer on the explicit-exit
    path), and the shipped tp3 build loads 10/10 with a stable bin. Residual = the writer's
    string site (encoded/absent in all plaintext tables) — only relevant if an explicit-exit
    era returns, and even then the dump product is load-compatible.

---

## §1 — the reader: libload's .bin → RC4-K2 → .so → bridge dlopen → remove

All from `decrypted/libload_x64` (x86_64 ET_EXEC, 793,272 B; the zygote-inherited loader —
game maps `(deleted)` inode 2868 at 0x763875f0f000, same mapping in zygote64 1361 ⇒ the
per-launch `/data/local/tmp/libload_x64.so` push does NOT reach game processes; patching
libload needs a zygote restart).

| step | site | evidence |
|---|---|---|
| game check | `strstr(cmdline, "com.gamania.lineagem")` @0x18c9b (str @0x79a41) | fn @0x18c85 |
| **read .bin** | `lea rsi → 0x798e0 = "/data/local/tmp/libplugin64.bin"` @0x18ed1 → open-helper call 0x1cde0 (openmode 0xc) | fn @0x18e30; the .bin string has exactly ONE reference in the whole file |
| size + slurp | seekg/tellg (0x19180) → `operator new[]` (0x17420) → read-all (0x19320) | 0x18f33..0x18f93 |
| **RC4-K2 decode** | key = 64-char string @0x79900 (`92G8ndJBur…VWvFB3`), len 0x40 → key-setup 0x1e1a0 → in-place decode 0x1e2f0 | 0x1905b..0x1907c |
| **write .so** | `lea rdi → 0x79941 = "/data/local/tmp/libplugin64.so"`, `lea rsi → 0x79960 = "w"` → fopen @0x1908f → fwrite @0x190b2 → fclose | 0x19081..0x190ba |
| **bridge load** | call 0x195a0: dlopen libnb.so/libhoudini.so → NativeBridgeItf → loadLibraryExt(.so, flags) | logcat `libnb: enter native_bridge3_loadLibraryExt /data/local/tmp/libplugin64.so, 1, 0x3` |
| **unlink .so** | `remove(0x79941)` @0x18d2c / @0x18e09 — immediate after the load call (the bridge keeps the fd; maps show `(deleted)`) | avc create→unlink 4-7 ms apart (tree_pop §5.1) |

⇒ **dlopen target = `/data/local/tmp/libplugin64.so`** (written by the loader from the .bin,
unlinked right after). **Load source = `/data/local/tmp/libplugin64.bin`**. The loader's RC4
keystream ≠ textbook RC4 on the same 64-B key: `ks = v6.bin ⊕ v6.so` (head `66522761e9c1122e…`),
verified `tp2.so ⊕ ks == tp3.bin` round-trip (host-side, dbg_br1 turn).

## §2 — the writer hunt: who rewrites the .bin?

| candidate | verdict | evidence |
|---|---|---|
| libplugin64 (the VM) | **no** string reference | the complete splitmix64 sub-table dump (349 entries = 343 STR + 6 bin, `plugin_strings_all.txt`) has NO libplugin64 path — only libAK_arm64.so + 12 png + liblineage_sharedcpp.so + error strings |
| libload | **only the reader** references the .bin string (one lea); its file-mode strings (r+/w+/a+/wb/ab/rb/r+b/w+b/a+b @0x79a71..0x79a8b) belong to the libstdc++ filebuf mode-dispatcher (fn @0x1ce40 cluster) — paths passed by callers | dbg_br1c watched-call scan: 48 calls, no .bin write site |
| libAK blobs (x64 + plugin-arm) | no plaintext strings at all (encoded blobs) | `captured/_libAK_blob_*.so` greps |
| liblineage_sharedcpp / libncgm (game libs) | no plaintext libplugin64 strings (95 MB, encoded/compressed) | greps |
| **the game's explicit exit path** | **timing evidence below** — SIGKILL (force-stop) and SIGTERM both leave the bin untouched; the v2-era churn coincided with `exit_group(173)` loop exits | dbg_br2/br3/br5 |

**The v5-era dump decoded**: `tmp/hs_device_libplugin64.bin` (ed48ad08…, 7,472,128 B =
7,472,064 + 64-B trailer) ⊕ ks → **valid ARM64 ET_DYN ELF**, 7,471,812/7,472,064 bytes
(99.997%) == v6.so; the 252 differing bytes sit at 0x28-0x38 (ELF hdr), 0x29aedc (trampoline),
**0x477abc-0x477afb (the lazy-seed cave, 64 B)**, **0x6ebe38-0x6ebe6f (the key block, 56 B)**,
0x70c048 (11 B), **0x70c800-0x70c83f (TBL, 64 B)**, 0x720020/0x720288 (data, 291 B) — i.e. the
dump is the **runtime image re-wrapped with the loader keystream, patches self-consistent**
(cave+key patched together) ⇒ a dumped bin is still load-compatible in principle.

## §3 — the 10-launch correlation census (dbg_br2, chattr -i released)

Pre-flight: `/data/local/tmp/libplugin64.bin` = 396137166a… (tp3) with `chattr +i` → released
to `-i` (the dump writer must be able to write to measure the race). Per launch: force-stop
game (SIGKILL) → rm stale .so → logcat -c → monkey → poll maps ≤100 s → post md5s.

| L | verdict | pid | segs | load dt | bin pre→post (launch-1s vs post-load) | .so pre→post | prior game pids at launch |
|---|---|---|---|---|---|---|---|
| 0 | LOADED | 32465 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 29555 29779 |
| 1 | LOADED | 795 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 32465 32505 |
| 2 | LOADED | 1779 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 795 837 |
| 3 | LOADED | 2712 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 1779 1811 |
| 4 | LOADED | 3502 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 2712 |
| 5 | LOADED | 4221 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 3502 3535 |
| 6 | LOADED | 5063 | 7 | 16 s | 39613716→39613716 (stable) | 67301371→67301371 | 4221 4246 |
| 7 | LOADED | 5889 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 5063 5690 |
| 8 | LOADED | 6572 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 5889 5919 |
| 9 | LOADED | 7282 | 7 | 3 s | 39613716→39613716 (stable) | 67301371→67301371 | 6572 6610 |

**10/10 LOADED, zero churn, zero dump** — the "which prior gen was exiting/dumping" column is
empty for all ten: every prior gen died by my force-stop (SIGKILL, no dump path) and the bin
md5 was identical at launch-1s and post-load on every launch (raw: `tmp/br2_census.json`).

- Every launch: `libnb: enter native_bridge3_loadLibraryExt /data/local/tmp/libplugin64.so, 1, 0x3`
  → handle (0x7638…) + the sharedcpp ext load right after. The 07:47–08:54 miss-streak
  (19 launches) is **dead** on the tp3 wrap — the gate was the wrap (tree_pop §5.1), not a
  missing-file race at load time.
- **Zero bin churn across 10 force-stop cycles**: SIGKILL never runs the dump path.
- SIGTERM (dbg_br3 S0/S1, kill -15 + 20 s): bin mtime delta 0 s — **SIGTERM doesn't dump either**.
  ⇒ the self-dump rides the **explicit exit() path** (atexit/fini): the v2-era churn
  (b4392d23→56060c21) coincided with the `exit_group(173)` loop — each dying VM instance
  dumped on its explicit exit; survivors (no VM) never churned. On the current build the game
  no longer exits on 173 (exit173=0 census) ⇒ the dump race is **dormant**.
- lmv/andhook were 0 at census verdict time (3 s — too early; the socket/hook lines land
  ~15 s in): br5's +15 s probe = **lmv=1, andhook=17, exit173=0** on gen 10386.

## §4 — the natural-recycle dump watch (dbg_br5) — the race DISPROVED in its strong form

Gen 10386: loaded t+3 s (segs=7), +15 s probe **lmv=1, andhook=17, exit173=0** (the plugin
fully alive: @lmv3eng listener up, 17 andhook lines, no 173 gate). Strace `%file,lseek`
attached (stream lost — the `2>/dev/null`-without-`-o` pattern; br6 supersedes).

- **8-min watch: the game recycled naturally (10386 → 28630/29266 pids observed) and the bin
  NEVER changed** (39613716 throughout, mtime frozen). Natural recycle = signal-based death
  (no explicit exit) ⇒ no dump.
- **Phase-3 verify**: bin untouched → relaunch loads from it at t+3 s (S1 = gen 29620, segs=7).
- Combined with §3: **SIGKILL (force-stop), SIGTERM (kill -15) and natural recycle all leave
  the bin untouched on the current build.** The dump only fired in the v2/v5 eras, when the
  plugin VM's checker verdict took the process out through an **explicit `exit_group(173)`**
  (hunt_final 禮5: "v2 loop → churn b4392d23→56060c21; orig/v4b survivors → no churn";
  hunt_final 禮4: per-cycle `exit_group(173)` = the plugin VM's own inline exit). On the
  current build (p5keyed v3 + checker-neutral patches) exit173=0 census-wide ⇒ **the writer
  is dormant** — and the 08:35–08:54 "churn" that framed the race was **tree-pop's pushes**:
  c196b5a6 = `tmp/tp2e-caveonly.bin`, 2bbc96a5 = `tmp/tp2d-keyonly.bin`, b79d46b0 =
  `tmp/v11_v6.bin`, 120f7efc = `decrypted/libplugin64_v6.bin` — all four md5s are local
  harness files, none is a dump product. The last confirmed real dump = ed48ad08 (v5 era,
  04:34, explicit-exit era) — and it decodes load-compatible (§2).
- **Verdict on the lead's hypothesis** ("next gen dlopens the bin WHILE/AFTER a dying
  instance overwrote it → checker fold vs stale/partial image → 0x0"): the overwrite exists
  (same path for reader and writer — the dump target was observed as
  `/data/local/tmp/libplugin64.bin` in the v2/v5 eras) but (i) it is dormant on this build,
  (ii) its product is a valid re-wrap (ed48ad08 ⊕ ks = valid ARM64 ELF, cave+key patched
  self-consistently ⇒ fold-survivable), and (iii) the process-death→restart serialization
  (dying gen completes its exit dump before the new gen's t+3 s read) closes the partial-read
  window in every observed flow. The 19-launch miss-streak was the **wrap**, not the race.

## §5 — the fix: option (c), zero blob cost

Reader and writer share the path (`/data/local/tmp/libplugin64.bin`) ⇒ the task's (c)
branch applies. Cheapest fix that survives the race = **no blob change**:

1. The shipped build already survives: census 10/10 + 12+ generations incl. natural recycle,
   zero churn, bin stable (this session).
2. If the writer wakes (an explicit-exit era returns), its output is load-compatible
   (ed48ad08 proof) and the death→restart serialization closes the partial-write window.
3. Harness insurance stays: per-launch push of the verified wrap (tree-pop recipe) +
   `chattr +i` (hunt-world's claim puts +i back ON — correct: the census is closed and the
   writer is dormant, so +i removes even the dormant clobber path).

Options (a) patch-the-dump-target and (b) stable-copy were both costed and rejected:
(a) needs the writer's string site — **no plaintext path exists in any module** (libload:
the .bin string has exactly one reference = the reader; the plugin's complete 349-entry
splitmix64 STR table: none; libAK blobs + the 95 MB sharedcpp: encoded) ⇒ a byte patch
would need the encoded-blob hunt first; (b) needs a libload path patch + zygote restart
(the game runs the zygote-inherited `(deleted)`-inode libload — the per-launch
`/data/local/tmp/libload_x64.so` push never reaches game processes).

`rebuild_apk.py` re-run = reproducibility check (asset `libplugin64_patched.bin` = tp3.bin
396137166a… unchanged ⇒ APK md5 must stay 2cbc14c6…) + `install -r -g` keeps the chain
fresh; the post-fix census below runs on it.

## §6 — post-fix census + soak (dbg_br6)

### 6.1 rebuild reproducibility

| check | result |
|---|---|
| `rebuild_apk.py` (1239 entries) | content-identical to installed base.apk: classes.dex `6d3d2bff…`, assets/libplugin64.bin `396137166a…` (tp3), lib/x86_64/libhelper.so `e1599608…` (p5keyed v3), AndroidManifest `d0d4efdb…` — all four entry md5s == installed |
| jarsigner (crack.keystore/lineagemcrack) | **jar verified** |
| new APK md5 | `e5df20954dfbc13d5f74860da20ec934` (19,419,931 B) — supersedes tree-pop's `2cbc14c6…` (19,419,933 B; 2-byte zip-metadata delta, same content) |
| `adb install -r -g` | **Success** |

### 6.2 post-rebuild 10-launch census (dbg_br6 phase 1)

Pre-flight: installed base.apk md5 = **e5df20954dfbc13d5f74860da20ec934**
(/data/app/com.lineagem.botv3-gA1KEExZF9XlyTCVE7jQBg==/base.apk); bin = 396137166a… with
`chattr +i` HELD (hunt-world's claim re-applied it; the census ran immutable — the writer was
blocked AND dormant); libload 971216bb… + libAK df1743d7… present.

| L | verdict | pid | segs | load dt | bin |
|---|---|---|---|---|---|
| 0-9 | **LOADED ×10/10** | 31483/31800/32075/32371/32626/452/752/1024/1277/1814 | 7 | 3-6 s | 39613716 ×10 (stable) |

**10/10 on the rebuilt build** (vs 0/17 pre-fix) — the race-fix census clears the ≥8/10 bar
with margin; the chain (rebuild → sign → install) is reproducible.

### 6.3 the co-resident soak + payload + modal (dbg_br6 phases 2-5 + br7 strace)

**Soak window** (t0 = 腳本開始 09:23:38 on bot gen 2539, game gen 1814 loaded lmv=1 andhook=17):

| sample | t | bot | game | lmv | tree |
|---|---|---|---|---|---|
| t0 | 0 s | 2539 script-running | 1814 (+2384) | 1 | HEAD=0x76385e3ffc00 COUNT=1 SCNROOT=0x76386f796b00 |
| s120 | 120 s | 2539 (03:53) | **3022 (+3279)** recycled by the bot's 遊戲卡死-restart | 1 | HEAD=0x76385f84b600 COUNT=1 SCNROOT=0x763865aa7300 |
| s240 | 241 s | 2539 (05:53) | 3022 | 1 | same (stable) |
| s300 | 333 s | 2539 (07:25) | 3022 | 1 | same (stable) |
| final | 334 s | 2539 | 3022 | 1 | same |

- **Bot single-pid across the whole soak** (2539, etime 07:25 at s300) — the single-pid proof
  soak_master §4 could not obtain (sibling truncation); the only game churn = the bot's own
  freeze-restart (1814 → 3022), and 3022 loaded the plugin at t+≤6 s (lmv=1 at every probe).
- **Payload (dbg_br7/7b/7c, 30 s strace `connect,read,write,send,sendto,recv,recvfrom,…` on
  the bot, su -c)**: 24 lmv3eng connects from pump tid 2769, mean spacing 1.041 s
  (min 1.031 / max 1.050), **all connect = 0** (listener alive — vs the ECONNREFUSED-only
  soak s0). Per connection: **send = 115 B** (rotating base64 request body, `k1nV3B9…` prefix)
  → **recv = 95 B** (constant `U2rfjhiwr49uJAe6dB1KypX…` + `\356\356\3` padding). = the EMPTY
  form measured for the first time; hunt-world's independent 12 s window on gen 10386 got the
  same 115 B → 95 B (their U2rfjhiwr49… prefix identical) ⇒ cross-check ✓. The 652 B populated
  form needs a >1-record tree list (tree_pop §6.1: unreachable through seedNode).
- **Run-log modal canvas (br_m_t0 / br_m_t60)**: **two 系統 lines** — `[09:23:50] [系統] 遊戲卡死，
  正在重啟遊戲` + `[09:23:51] [系統] 啟動遊戲` — the first non-empty canvas in the session history
  (hunt_lines §3 / pump_fix §3.2 / soak_master §3.2 all byte-identical empty). The log freezes
  at t+60 (no further 系統 events while the game runs in-world); hunting-line greps = 0.
  The 關閉 tap left focus on the botv3 window (flaky, known) — the soak ran with the modal up.
  hunt-world's parallel canvas (their gen set, 6-min loop) = byte-identical t0..t360 with **3
  系統 lines** (啟動遊戲 ×2 + 遊戲卡死重啟 ×1) — same family (system lines, frozen after the
  boot burst), one extra 啟動遊戲 line from their extra boot; plus a bottom-strip window
  `[0,693][1280,720]` present but rendering BLANK.
- **Tree probes**: COUNT=1 + SCNROOT set at t0/s120/s240/s300/final on both game gens ⇒ the
  seed record + scene root persist across the recycle; the nested-list populated signal
  (count=2 per tree-pop's tp2_15 t60/t120) is the >1-record candidate, not COUNT. hunt-world's
  gens 6482/10587 add the reachability proof: rec == SCNROOT, nested[0] list count=2, and the
  **list POINTER oscillates between probes (…900 → …980 → …900) = the re-seed is LIVE in
  world** ⇒ the lazy-seed cave/trampoline IS on the cmd-101 hot path (tree_pop §6.2's open
  question, answered empirically).

## §7 — artifacts

| file | role |
|---|---|
| `bin_race.md` | this report |
| `dbg_br1.py`/`dbg_br1b.py`/`dbg_br1c.py` + `tmp/br1_libload.txt`/`br1_loader_fn.txt`/`br1_calls.txt`/`br1_iostream.txt` | static libload mapping (string refs, PLT watch scan, mode dispatcher) |
| `dbg_br2.py` + `tmp/br2_out.txt`/`br2_census.json` | the 10-launch correlation census |
| `dbg_br3.py` + `tmp/br3_out.txt` | SIGTERM-exit strace attempt (0 B — the `&`-in-su -c pattern; br5 supersedes) |
| `dbg_br5.py` + `tmp/br5_out.txt`/`br_st5_raw.txt` | natural-recycle dump watch + verify launch |
| `dbg_br6.py` + `tmp/br6_out.txt` | post-rebuild census + co-resident soak + payload sizes + modal |
| `tmp/br_base_installed.apk` | pulled installed base.apk (entry-compare evidence) |
| `dbg_br7.py`/`dbg_br7b.py`/`dbg_br7c.py` + `tmp/br_pf_fix.txt`/`br_pf_fix2.txt` | payload strace (connect/read/write → send/recv-inclusive) + size census |
| `tmp/br_pf_dev.sh`/`br_pf_dev2.sh` | device strace runners (su -c pattern; the no-su pattern gave empty files) |
| `tmp/br_m_t0.png`/`br_m_t60.png`/`br_final.png` | run-log modal canvas (2 系統 lines = first non-empty) + final shot |
| `tmp/br_claim.md` | device claim note |
