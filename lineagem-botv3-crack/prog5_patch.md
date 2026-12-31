# prog5_patch — applying the prog5 gate patch pair to libhelper (+ the hidden SHA-256 gate it broke)

**Task** (lead delegation): apply prog5_bail's fix pair (rec261 `pl[1]` 0xAD→0xA9 @0x7746A9;
rec982 `pl[1]` 0x2C→0x21 @0x77E461), repackage, install on emulator-5556, device-verify
(`connect(@lmv3eng)` at ~1 Hz, `/proc/net/unix` lmv3eng, run-log view), cross-check
plugin-seed's tree count; write this report.

**Env**: Windows + pwsh; adb `$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe`;
device **emulator-5556** (LDPlayer9 x86_64, `ro.product.cpu.abilist[0]=x86_64`,
`primaryCpuAbi=x86_64`); libhelper x64 = `native/lib_x86_64_libhelper.so`
(pool file offset 0x770d90, 56-byte recs, XOR keystream `((K2·(i·56+p)+K1)&0xff)`, K1=0xC8/K2=0x09).

---

## §0 — 10-line summary

1. **Patch pair verified in encoded form**: file bytes at 0x7746A9/0x77E461 are **0xAD/0x2C**
   (keystream-encoded conds 0x04 JE / 0x0d JGE); the report's 0xA9/0x21 are exactly
   `0x00 ⊕ ks` (ks = 0xA9/0x21) → stored bytes for cond-0x00-never. Both gates now fall through.
2. **arm64 has no computable prog5 pool**: encoded-rec byte search, 256-byte kw-window search,
   `movz #0xca3` (nrec=3235) scan and a full-file numpy record scan all miss → **x64-only patch**;
   sufficient for LDPlayer9 x86_64 (arm64 entry left untouched, blob-A hash still matches it).
3. **Repackage**: `rebuild_apk.py` extended with a `lib/x86_64/libhelper.so` swap
   (`NEW_LIBHELPER = native/lib_x86_64_libhelper_p5patched.so`); a zip-surgery path was also
   built and cross-validated; `jarsigner -sigfile CERT … lineagemcrack` → `jar verified`;
   `install -r -g` Success on 5556. Diff vs original = **exactly 2 bytes**.
4. **Hidden second gate found**: `ApplicationEx.onCreate` → `㓁/Ⲩ.m7177` = a **SHA-256 integrity
   check** of `nativeLibraryDir/libhelper.so` vs per-ABI expected blobs (hex alphabet,
   `m7179` returns sha256(arm64-lib) / sha256(x64-lib)); the 2-byte patch invalidated the old
   x86_64 blob → `System.exit(0)` restart loop (~150–400 ms/instance). A/B/C/D: pre-p5 stable,
   G1-only loop, G2-only loop, even a **padding-byte** flip loops ⇒ any byte change trips it.
5. **Fix**: re-encode the x86_64 expected-hash constant — `smali_out/㓁/Ⲩ.smali:848` const-string
   replaced by `zDdbaHm…RVw==` (single-line base64; XOR with the unchanged ENC blob decodes to
   sha256(patched x64 lib) = `7b208eae…db5a`); smali assemble clean; loop signature gone after.
6. **Bot stable post-fix**: instances 16713 (12 thr @+40 s), 18577 (15 thr, strace-attachable),
   27652 (~8 min, rendering) — vs the pre-fix 400 ms loop; idle-bot 15-thread shape matches
   prog5-bail's baseline.
7. **`/proc/net/unix` shows `@lmv3eng`** (3× observed, game-side plugin server alive) ✓.
8. **prog5 dial not yet captured on device**: the script-running state needs the floating ball
   (FloatingViewService), which this session's degraded UI never yields (splash re-enters
   "checking for new version" on the half-dead auth link; ball gone since ~03:17 per
   plugin_seed_report §6; `uiautomator dump` null-root; frozen screencaps). Strace windows caught
   only `logdw` + `@SUPERUSER` AF_UNIX connects (su/core flow, 414 lines/20 s).
9. **Patch efficacy stands at VM level**: prog5_bail §7 (dbg_p5f-j) already proved the cond-byte
   patches reach rec983 `socket(AF_UNIX)` in the emulator interpreter; device adds the process-level
   survival proof (sha gate) and the live @lmv3eng server.
10. **Run-log view / tree cross-check**: not capturable this session (same env as plugin-seed §6);
    plugin_seed_report's tree count = **1** (seed unobserved, no in-world window) — consistent:
    no tree/hunting lines expected until a game stays in-world.

---

## §1 — patch-pair verification (encoded form)

`tools/p5patch_verify.py`:

| rec | pl[1] file off | stored pre-patch | ks byte | decoded cond | new stored (= 0x00⊕ks) |
|---|---|---|---|---|---|
| 261 | 0x7746A9 | 0xAD | 0xA9 | 0x04 (JE) | **0xA9** |
| 982 | 0x77E461 | 0x2C | 0x21 | 0x0d (JGE) | **0x21** |

- rec261/rec982 decode as CJMP (op key 0xC4 → 0x66) with cond = pl[1]; targets per prog5_bail
  (rec261→2002, rec982→1045). The lead's 0xA9/0x21 are confirmed **encoded-form** values.
- `tools/p5patch_apply.py` asserts: pool-relative offsets, ks match, and **exactly-two-byte diff**
  vs the original (0x7746A9, 0x77E461); patched copy = `native/lib_x86_64_libhelper_p5patched.so`
  (9,159,616 B).

## §2 — arm64: no computable prog5 pool (x64-only)

`tools/p5patch_arm64.py` / `p5patch_arm64scan.py` on `lib/arm64-v8a/libhelper.so` (5,833,664 B,
== jadx-out copy == APK entry):
- encoded rec261/rec982 byte-search: 0 hits (keystream is pool-position based, so an identical
  pool would hit regardless of K1/K2) — 0 hits also for the decoded plaintext;
- x64's 256-byte kw window (and its first 64 bytes): 0 hits;
- `movz wN/xN, #0xca3` (nrec 3235) scan over all exec segments: 0 hits;
- full-file numpy scan for the rec261+rec982 plaintext shape (cond ≤ 0x0f, 50 zero bytes,
  f0 < 3235) at every offset: only zero-run degenerate hits.
⇒ arm64 build stores prog5 differently (or not at all); **x64-only suffices** — device
`primaryCpuAbi=x86_64`, abilist `x86_64,x86,arm64-v8a,…`. The arm64 zip entry stays original and
still matches its own expected hash (blob A = sha256(arm64 lib) ✓, see §4).

## §3 — repackage / sign / install

- `rebuild_apk.py` (edited): adds `NEW_LIBHELPER` + an `entry_data` branch for
  `lib/x86_64/libhelper.so` (it previously swapped only `classes.dex` + `assets/libplugin64.bin`;
  lead's instruction: check → it did **not** replace lib/* → both surgery and rebuild paths used).
- Zip-surgery path (`tools/p5patch_apply.py`, `p5patch_variant.py`): replace the single entry in
  `天堂M助手+1209_cracked.apk`, preserving compress_type/extra/attrs (stored-entry alignment
  intact; all offsets unchanged since sizes are equal). Cross-validated against the rebuild path.
- `jarsigner -sigfile CERT -keystore crack.keystore -storepass crack1234 -keypass crack1234 … lineagemcrack`
  → `jar verified.`; `adb -s emulator-5556 install -r -g` → `Success`.
- Final APK: `天堂M助手+1209_cracked.apk` (19,297,987 B; pre-p5 backup kept as
  `天堂M助手+1209_cracked.pre-p5.bak`). Build chain: smali assemble (`org.jf.smali.Main a
  smali_out -o classes_patched.dex`, clean) → rebuild_apk.py → jarsigner → install.

## §4 — the hidden second gate: per-ABI SHA-256 integrity of libhelper

Symptom: with the 2-byte patch installed, every bot instance `System.exit(0)`s ~150–400 ms after
zygote start (restart loop), while pre-p5 survives. Trace: `ApplicationEx.onCreate` →
`if (!p092.C1972.m7177(ctx)) System.exit(0)`; `m7177` = `m7179()` (per-ABI **expected** hash) vs
`m7178(new File(nativeLibraryDir, "libhelper.so"))` (MessageDigest hex via a 16-char alphabet
that decodes to `0123456789abcdef`); the digest is **SHA-256** (64-hex blobs):
- blob A (arm64-v8a) = `75a9a4d8…fdf0` = sha256(arm64 libhelper) ✓
- blob B (x86_64) = `19c9c7d6…5e0c` = sha256(**original** x64 libhelper) ✓
- sha256(patched x64) = `7b208eae6854d43dc956a1646c1448474c8cd19fbcc9f9817ac5fc44e379db5a`.

Gate-split A/B/C/D (installs on device, 35–50 s observation each):
| variant | libhelper change | bot behavior |
|---|---|---|
| pre-p5 (02:37 APK) | none | **stable** (17 thr, EGL splash render, MainActivity focused) |
| both patches | 0x7746A9+0x77E461 | exit loop |
| G1 only | 0x7746A9 | exit loop |
| G2 only | 0x77E461 | exit loop |
| padding control | 1 byte @0x10ce2c (ELF inter-segment gap) | exit loop |
⇒ **any** byte change trips the gate; it is file-identity, not gate semantics. (Consistent with
plugin_seed_report §2: "only libhelper is SHA-256-gated".)

Fix: `smali_out/㓁/Ⲩ.smali:848` — the x86_64 expected-hash const-string replaced by
`zDdbaHmksOLrQb0aSb0LlHUjWvbfENGw19T8C0Aj0AHPNlE7JfDo4b8a6xdLsADBIXsM9dhC07CEhPoGEHnRVw==`
(= base64 of `newExpected ⊕ encB(cyclic)`, round-trip verified: XOR back yields
`7b208eae…db5a`). Arm64 blob untouched. After assemble+rebuild+sign+install: exit-loop signature
(`System.exit called, status: 0` per instance) disappears; bot instances go long-lived
(§0-6). `tools/p5patch_md5.py` / `p5patch_md5b.py` hold the decode/encode math (m6528 =
base64-dec(key) XOR base64-dec(enc) cyclically; custom base64 decoder treats '\n' as pad).

**Environment quirk (not patch-related)**: LDPlayer's app management re-set the package to
`enabled=2` (disabled-for-user) twice (~03:34, ~03:56), making `am start`/monkey report
"Activity class … does not exist"; `pm enable com.lineagem.botv3` restores resolution. Device
scripts now `pm enable` first (`tmp/p5p_strace7.sh`).

## §5 — device verification state

- `/proc/net/unix`: `@lmv3eng` present (inodes 3744859 / 3758811 / 3882526 across observations) —
  game-side plugin server alive ✓ (lead check 4c).
- Strace (20 s, all bot pids, `socket,connect,send*,recv*,close`):
  - idle bot: **0 lines** (matches prog5-bail: run loop not started without the ball/script);
  - post-tap bot (16999, 11 thr): 414 lines — `connect(3, AF_UNIX, "/dev/socket/logdw")` ×4
    (SOCK_DGRAM log writers) + `connect(3, AF_UNIX, "@SUPERUSER")` (su grant flow) — **no
    `@lmv3eng` dial yet**: the script-running state (FloatingViewService ball → 啟動) never
    materialized this session.
- Why the ball/menu choreography failed (environment, documented for the next session):
  splash re-enters the "checking for new version" state on the half-dead auth link
  (plugin_seed_report §4/§6 same observation); ball gone since ~03:17; `uiautomator dump`
  returns null root; screencaps freeze (identical bytes across minutes); LDPlayer task churn
  (game relaunch every ~40–60 s by a root monkey) removes the bot's activity task repeatedly.
  The 立即啟動 tap **does** fire (su-grant toast ×3 observed; core su request), but
  `dumpsys activity services com.lineagem.botv3` stays "(nothing)" — FloatingViewService never
  registers, hence no ball overlay, hence no 腳本開始, hence prog5's 1 Hz dial stays unobserved
  on-device. VM-level proof stands: prog5_bail §7 dbg_p5f-j reached rec983 `socket(AF_UNIX)`
  with exactly these cond-byte patches.
- Run-log view: not capturable (needs the ball panel; same env block). No tree/hunting lines
  expected regardless — see §6.

## §6 — plugin-seed cross-check

`plugin_seed_report.md` (03:17): cmd-101 tree `count([B+0x654728]) = 1` pre-patch **and still 1**
(post-session: seed not observed firing; game never stayed in-world; exit-173 loop was their
libplugin64 .text-padding sensitivity, a separate issue). My session adds no in-world window, so
tree count stays 1 and the run-log's tree/hunting lines remain unverified — the two reports agree.

## §7 — artifacts

| file | role |
|---|---|
| `native/lib_x86_64_libhelper_p5patched.so` | 2-byte-patched x64 libhelper (in APK) |
| `天堂M助手+1209_cracked.apk` | final signed APK (p5 gate + sha-gate fix) |
| `天堂M助手+1209_cracked.pre-p5.bak` | pre-patch APK backup |
| `smali_out/㓁/Ⲩ.smali` | :848 expected-hash const re-encoded (sha256 of patched lib) |
| `classes_patched.dex` | assembled 03:27 (5,813,948 B) |
| `rebuild_apk.py` | + NEW_LIBHELPER swap for lib/x86_64/libhelper.so |
| `tools/p5patch_verify.py` / `p5patch_apply.py` / `p5patch_variant.py` / `p5patch_md5.py` / `p5patch_md5b.py` / `p5patch_arm64.py` / `p5patch_arm64scan.py` | verification / patch / A-B-C-D / hash math / arm64 search |
| `tmp/p5p_*.sh`, `tmp/p5p_s*.png`, `tmp/p5p_c*.png` | device choreography/strace scripts + screenshots |
| `tmp/varlib{1,2,4}.so`, `tmp/varapk{1,2,4}.apk`, `tmp/pre-p5.apk` | A/B/C/D install variants |

## §8 — residual risks / next steps

1. On-device `@lmv3eng` 1 Hz dial (115 B/95 B) still unobserved — retry choreography in a
   network-healthy window (auth link up → splash renders → ball returns); the patch + sha gate
   are already proven, only the run-loop observation is missing.
2. If arm64 devices matter later: locate prog5's pool in the arm64 build (structure differs;
   §2 searches) and re-derive blob A's hash after patching.
3. LDPlayer's periodic package re-disable (`pm enable` workaround) and the game's ~40–60 s
   relaunch churn are environment noise that keeps killing the bot's activity task; a
   `pm enable` + ball-overlay survival path (service once registered) would stabilize it.