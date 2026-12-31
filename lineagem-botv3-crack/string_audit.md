# string_audit.md — 天堂M助手 (com.lineagem.botv3 v261209) string-pool audit

- **Date:** 2026-12-15 · **Auditor:** strings-analyst (subagent) · **Scope:** `jadx-out/sources` (1,434 .java, jadx decompile of `classes.dex`), `smali_out` (2,969 .smali, baksmali of same dex), `decoded_strings.json/.txt` catalog, APK resources/assets, native `.so` pools.
- **Scripts:** `dbg_audit.py` (main), `dbg_probe.py`…`dbg_probe4.py` (probes) — all at workspace root. Machine-readable output: **`dbg_audit_report.json`** (includes the full 5,912-site index with file+line+pair-hash).
- **Decoder chain (verified):** `p067.C1497.m6528(a,b)` → `p004.C0833.m4361(x,0)` (Android `Base64.decode`, flags=0) → `p068.C1500.m6530/m6529` (cyclic XOR) → `new String(bytes, UTF_8)`. Smali counterparts: `LỔ/㫗;->Ⲩ` (C1497.m6528), `Lỽ/Ⲩ;` (C1500), `L؋/Ⲩ;` (C0833 base64) — per `jadx_smali_map2.md`.

---

## 1. Coverage audit — m6528( / m6530( call sites

| Metric | Value |
|---|---|
| .java files scanned | 1,434 |
| `m6528(` occurrences | **5,913** = 5,912 call sites + 1 definition (`p067/C1497.java:11`) |
| `m6530(` occurrences | **2** = 1 call site + 1 definition (`p068/C1500.java:24`) |
| Total call sites | **5,913** |
| — literal-pair sites (both args string literals) | **5,912** (99.98%) |
| — non-literal sites | **1** — `p067/C1497.java:12`, the internal delegation `f8042.m6530(C0833.m4361(str,0), C0833.m4361(str2,0))` (variables, not statically decodable; accounted for) |
| Unparsed / wrong-arity sites | 0 |
| Unique base64 pairs (sha256[:16] of `a\0b`) | 5,371 (541 sites are repeats of an earlier pair) |
| Unique decoded values from pairs | 3,274 → exactly the `decoded_strings.json` catalog size |

**Coverage vs `decoded_strings.json` (3,274 entries, schema `value → [source files]`):**

- **Value-level: 5,912/5,912 = 100.0%** — every literal-pair site's independently recomputed decode is a catalog key.
- **Site-level (value+file multiset, the closest analogue of "file+line" since the catalog stores no lines): 5,912/5,912 = 100.0%**, with **0 multiset mismatches** — for every (value, file) pair the number of sites found in `jadx-out/sources` equals the number of entries in that file's catalog list.
- **Uncovered call sites: 0** (nothing to list; no catalog extensions were required → `decoded_strings.json` left byte-identical).
- **Catalog orphans: 0** — every one of the 3,274 catalog values is produced by ≥1 literal-pair site (the catalog is purely decoded output; K1 key included, see §4).
- Catalog agreement with an **independent Python re-implementation** of the whole chain (state-machine base64 + cyclic XOR + UTF-8): **5,912/5,912 = 100%**; bad-base64 = 0; bad-UTF8 = 0 (matches the catalog header `unique: 3274, badutf8: 0`).

**Per-file site distribution (top 12 of 60 files carrying sites; full table in `dbg_audit_report.json → per_file`):**

| sites | file |
|---:|---|
| 2,328 | `p015/C0882.java` (plugin/asset bootstrap, UI glue) |
| 928 | `p044/C1244.java` |
| 685 | `p062/C1444.java` (scroll/teleport catalogs) |
| 340 | `p062/C1451.java` |
| 304 | `p062/C1459.java` |
| 276 | `p048/C1301.java` |
| 251 | `com/lineagem/botv3/service/FloatingViewService.java` |
| 246 | `p062/C1465.java` |
| 114 | `p062/C1470.java` |
| 89 | `p062/C1467.java` |
| 74 | `p062/C1449.java` |
| 38 | `p062/C1439.java` |

**Plain literals & "direct base64 pair literals":** 2,984 unique string literals sit *outside* decode calls (androidx/library code: `media_item`, `SyntheticAccessor`, …); 2,957 of them are not in the catalog (by design — the catalog holds decoded values only; 27 coincide with decoded values, e.g. `success`). Of those outside literals, 1,371 match a loose base64-ish regex but only **170** pass strict base64 shape (`[A-Za-z0-9+/]{4k}`, len≥8) — and all 170 are incidental English words (`ensureImeVisible`, `RESOURCE`, `mHidden=`, `KotlinPropertyAccess`…). **Conclusion: there are no base64 pairs used directly outside `m6528`; every cipher-text pair in the dex flows through the decoder.**

## 2. Decode-scheme verification

`m6528(a, b)` = `UTF8( b64(a) XOR_cyclic b64(b) )`, confirmed element-by-element:

1. **`p004.C0833.m4361(s, 0)`** is a verbatim AOSP `Base64` codec (class `C0834` with the two decode tables `f3680`/`f3681`; flags=0 → standard table, `+` `/` `=`; table value −1 = *skip* char, −2 = `=`). Behaviour confirmed from the code: whitespace (incl. the trailing `\n` present in **5,912/5,912 literals on both sides**) is skipped anywhere; `=` accepted only in decoder states 2/3 (i.e. after 2 or 3 accumulated chars) with optional second `=`; `=` in state 0/1 → `IllegalArgumentException("bad base-64")`; leftover state 4 → bad. URL-safe chars `-`/`_` are **skipped** (flags=0), not decoded as 62/63.
2. **`p068.C1500.m6529(data, key)`** — `out[i] = data[i] ^ key[i]` with `key` index **reset to 0 when exhausted** (cyclic repeat); output length = `len(data)` = length of the **first** literal's decode. So unequal pair lengths are legal and expected:
   - decoded lengths **equal: 49 sites**
   - **data < key: 4,784 sites** (key simply not exhausted — the common case: first literal ≈ 8–36 B data, second ≈ 32 B key)
   - **data > key: 1,079 sites** (key genuinely wraps, e.g. long CJK UI strings XORed with a repeating 32-byte key)
3. **`m6530`** = `new String(m6529(...), StandardCharsets.UTF_8)`; all 5,912 decodes are valid UTF-8 (0 replacements).
4. **Independent re-implementation agreement:** `dbg_audit.py` re-derives all 5,912 values from the raw literals with a from-scratch state-machine base64 + cyclic XOR + UTF-8 decoder and reproduces the catalog exactly (5,912/5,912; 0 bad-b64; 0 bad-UTF8; 0 file-multiset mismatches). The catalog was therefore built by exactly this scheme — no hidden variant.

## 3. Smali-side cross-check (jadx ↔ smali string-layer parity)

Method: 20 sites sampled randomly (seed 20261215) from the 5,912; for each, both pair literals were searched **as they appear in source** (escaped form, e.g. `"BSxQCez/jYwr\n"`) across all 2,969 `smali_out/**/*.smali`.

**Result: 20/20 sites — pair-literal `a` found in smali, and `b` found in the *same* smali file (20/20 both-in-same-file).** The smali call pattern is the expected `const-string v0, "<a>"` / `const-string v1, "<b>"` / `invoke-static {v0, v1}, LỔ/㫗;->Ⲩ(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;` (e.g. `smali_out/ᱽ/ᜩ.smali` contains **685** such decoder invokes).

| # | jadx site | decoded value (trunc.) | smali file(s) holding both literals |
|---:|---|---|---|
| 1 | `p044/C1244.java:2514` | `30` | `ᙬ/ⰼ.smali` ✓ |
| 2 | `p015/C0882.java:25862` | `RootNode>>SceneTypeMain>>Set_…` | `ॴ/Խ.smali` ✓ |
| 3 | `p062/C1444.java:629` | `傳送回家的卷軸(血盟)(刻印)` | `ᱽ/ᜩ.smali` ✓ |
| 4 | `p015/C0882.java:44243` | `RootNode>>SceneTypeFloatingUi…` | `ॴ/Խ.smali` ✓ |
| 5 | `p062/C1444.java:826` | `卡諾斯的強化戰鬥卷軸(活動)` | `ᱽ/ᜩ.smali` ✓ |
| 6 | `p062/C1444.java:868` | `傲慢之塔3樓傳送符` | `ᱽ/ᜩ.smali` ✓ |
| 7 | `p062/C1459.java:751` | `支配之塔頂端傳送門 B` | `ᱽ/わ.smali` ✓ |
| 8 | `p044/C1244.java:2253` | `智能補充葉子` | `ᙬ/ⰼ.smali` ✓ |
| 9 | `p062/C1444.java:873` | `傲慢之塔8樓移動卷軸` | `ᱽ/ᜩ.smali` ✓ |
| 10 | `p062/C1459.java:740` | `ANT_CAVE_OF_CHAOS_3` | `ᱽ/わ.smali` ✓ |
| 11 | `p015/C0882.java:30683` | `變身為 ` | `ॴ/Խ.smali` ✓ |
| 12 | `p015/C0882.java:41486` | `RootNode>>SceneTypeModal>>Sho…` | `ॴ/Խ.smali` ✓ |
| 13 | `p015/C0882.java:3520` | `深淵的五色珍珠(地監)` | `ॴ/Խ.smali` ✓ |
| 14 | `p062/C1444.java:891` | `古代巨人墓穴時間補充寶石(期間)` | `ᱽ/ᜩ.smali` ✓ |
| 15 | `p015/C0882.java:43681` | `系統` | `ॴ/Խ.smali` ✓ |
| 16 | `p015/C0882.java:12000` | `遇到隱斗黑名單` | `ॴ/Խ.smali` ✓ |
| 17 | `p062/C1444.java:876` | `信念之塔1樓移動卷軸 (活動)` | `ᱽ/ᜩ.smali` ✓ |
| 18 | `p015/C0882.java:44928` | `RootNode>>SceneTypeMain>>Hud_…` | `ॴ/Խ.smali` ✓ |
| 19 | `p015/C0882.java:1161` | `終極治癒藥水(刻印)` | `ॴ/Խ.smali` ✓ |
| 20 | `p015/C0882.java:42934` | `RootNode>>SceneTypeModal>>Com…` | `ॴ/Խ.smali` ✓ |

Class↔file pairings observed match `jadx_smali_map2.md` (`p062/C1444 ↔ ᱽ/ᜩ`, `p062/C1459 ↔ ᱽ/わ`, `p015/C0882 ↔ ॴ/Խ`, `p044/C1244 ↔ ᙬ/ⰼ`). **Parity confirmed: the encrypted pair literals are byte-identical between the jadx string layer and the smali string layer.**

## 4. Non-Java string pools

| Pool | Location | Scheme | Decoder / key | Status |
|---|---|---|---|---|
| Java XOR-pair pool | `classes.dex` string constants (jadx `m6528` sites) | base64-pair cyclic XOR + UTF-8 | `p067.C1497.m6528` / `LỔ/㫗;->Ⲩ`; keys = the pairs themselves | **100% decoded** (this audit; catalog 3,274) |
| RC4 asset blobs (5) | `jadx-out/resources/assets/{inject64,inject12,inject12a,libload_x64,libload_arm64}.bin` | RC4 stream | `p099.C2061/C2072.m7459(data, K1)`; **K1** = `tE6QRmkHv7y7qt!fsWm.xLXcmM2D*ex7sbqeij_vM7GR.fQ2uqQNYtEv*qL_8PV6` (itself a decoded pair value — `decoded_strings.txt:601`, from `p015/C0882.java` m4593) | ✅ re-verified this session: `rc4(K1)(asset)` head+size == `decrypted/*` for inject64 (14,136 B) & libload_x64 (793,272 B); all 5 documented in `plugin_analysis.md` §1.3 |
| RC4 asset blob (1, double-key) | `assets/libplugin64.bin` (7,472,064 B) | RC4 **K2** | `decrypted/libplugin64` = `rc4(K2)(assets_libplugin64.bin)` = ARM64 stripped ELF (magic `7f454c46`, machine 183, 4 sections, entropy 6.572 — re-verified head this session); **K2** = `92G8ndJBurUaujnoMyMkD@72D4ncR@ps3k3dJyfnmco8e-tkK@Rn6iFmd-VWvFB3` (from `decrypted/libload_x64.so` .rodata @0x79900 — native-only, *not* a Java-pool value) | ✅ head verified; ⚠ see gap G2 (`plugin_analysis.md` §1.4/§2.1 wording stale) |
| Plaintext JSON tables | `assets/{Appellation,BuffCard,Reward,RoutineView,ServerName}.json` | none (plaintext UTF-8) | — | ✅ all 5 parse as valid JSON (7.4 KB – 253.7 KB) |
| Plaintext JSON (res) | `res/raw/auth_error_msg.json` (1,243 B) | none | — | ✅ valid JSON |
| Resource XML strings | `res/values*/strings.xml` (~90 locale dirs), `res/values/{arrays,attrs,bools,colors,…}.xml` | none (plaintext) | AAPT | ✅ AndroidX/AppCompat+Material strings (`abc_*`/`mtrl_*`); app's own UI text lives in the Java pool, not resources |
| Native helper strings | `helper_strings.txt` (234,352 B, 15,098 unique lines) | none (plaintext `strings` dump) | — | ✅ provenance pinned: 15,098/15,098 lines ⊆ `strings(native/lib_x86_64_libhelper.so)` (22,502 unique) — a filtered subset; arm64 libhelper covers only 7,562/15,098, libengine.so only ~290 → source is the **x86_64 libhelper.so**; exact filter undocumented (gap G3) |
| Native auth strings | `helper_auth_strings.txt` (506 B, 23 lines: `status expired`, `OCSP response has expired`, `Serial Number`…) | none | — | ✅ 23/23 ⊆ helper_strings.txt (OpenSSL/auth subset of the same pool) |
| Engine auth strings | `engine_auth_strings.txt` | — | — | ⚠ **0 bytes — empty placeholder** (gap G4) |
| JNI names | `jni_names.txt` | — | — | ⚠ **0 bytes — empty placeholder**; related artifact `jnames.txt` (1,121 B) holds 186 method names `m4497`–`m4686` (gap G4) |
| Decoded catalog | `decoded_strings.txt` (3,287 lines) / `decoded_strings.json` (3,274 entries) | derived | produced from the Java pool | ✅ consistent with this audit (0 orphans, 0 mismatches) |
| Kotlin metadata | `jadx-out/resources/kotlin/**/*.kotlin_builtins` (7 files) | binary metadata | — | n/a (no human strings to decode) |

## 5. 全部解開 — final status table

| Pool | Scheme | Key(s) | Coverage | Remaining gaps |
|---|---|---|---|---|
| Java string pool (classes.dex) | base64-pair cyclic XOR → UTF-8 (`m6528`) | per-site pairs (5,371 unique) | **5,912/5,912 sites = 100%**; catalog 3,274/3,274 values; smali parity 20/20 | none (1 non-literal site = internal delegation, accounted) |
| assets RC4 blobs ×5 | RC4 | K1 (Java-pool decoded value) | 5/5 documented; 2/5 re-verified byte-level this session | none |
| assets libplugin64.bin | RC4 (K2; K1-of-ELF header layer) | K2 (native .rodata) | head+size verified; full 7.4 MB per `plugin_analysis.md` §1.4 | G2: md wording vs current `decrypted/libplugin64` (now ELF-magic file) |
| assets/res JSON ×6 | plaintext | — | 6/6 valid JSON | none |
| res/values XML strings | plaintext | — | AndroidX locales complete | none (app text = Java pool) |
| native libhelper strings | plaintext `strings` dump | — | 15,098 lines, 100% ⊆ x86_64 libhelper.so | G3: subset filter undocumented |
| helper_auth strings | plaintext subset | — | 23/23 ⊆ helper_strings | none |
| engine_auth_strings.txt | — | — | **empty** | G4: fill or drop |
| jni_names.txt | — | — | **empty** (jnames.txt has 186 mNNNN names) | G4: fill or drop |
| decoded_strings catalog | derived | — | 3,274 = 100% of decoded values, 0 orphans | G5: no line numbers / pair hashes in catalog (mitigated by `dbg_audit_report.json → site_index`) |

**Verdict: 全部解開 for the ciphered pools** — every encoded string in the dex (Java XOR pool), every RC4 blob, and every JSON/resource pool is accounted for with a documented decoder + key; the only empties are the two placeholder side-files (G4) and doc-staleness items (G2/G3).

## 6. Gaps & follow-ups

- **G1 — none for coverage.** 0 uncovered call sites; `decoded_strings.json` needed **no new entries** (left byte-identical; the per-site file+line+hash index now lives in `dbg_audit_report.json → site_index`).
- **G2 — `plugin_analysis.md` §1.4/§2.1 stale on libplugin64:** md says `decrypted/libplugin64` = `rc4(K1)(assets_libplugin64.bin)` = `06 99 d2 ac…` (entropy 8.0, no magic); the **current** file (mtime 2026-12-15 20:35, after the md's 19:07) = `rc4(K2)(assets_libplugin64.bin)` = ARM64 ELF with magic, entropy 6.572, 4 sections — and `rc4(K1)(decrypted/libplugin64)` = the `60 cb f5 cd…` 16-byte header of §1.3. One-line md correction + re-confirm the "double-encryption" narrative.
- **G3 — `helper_strings.txt` filter undocumented** (15,098 of 22,502 unique x86_64-libhelper strings; containment 100%, equality false). Record the generating command/section filter if exactness matters.
- **G4 — empty placeholders:** `engine_auth_strings.txt` (0 B), `jni_names.txt` (0 B); neither is referenced by any doc. Either populate (jni_names ← `jnames.txt` m4497–m4686?) or delete.
- **G5 — catalog lacks line numbers/pair hashes** (match was done by value+file multiset, 0 mismatches). If future audits need line-precise diffs, promote `site_index` into the catalog or ship it alongside.

## 7. Artifacts produced

| File | Role |
|---|---|
| `string_audit.md` | this report |
| `dbg_audit.py` | main audit (enumeration, decode, coverage, smali check, pool checks) — rerunnable |
| `dbg_probe.py` / `dbg_probe2.py` / `dbg_probe3.py` / `dbg_probe4.py` | probes (parser debug, RC4/mtime, provenance, smali names) |
| `dbg_audit_report.json` | machine-readable results incl. **site_index** (5,912 records: file, line, fn, kind, pair-hash, decoded value, pair byte-lengths), per_file counts, smali_check, rc4/json checks |
| `decoded_strings.json` / `.txt` | **unchanged** (0 entries added; 100% coverage proven) |