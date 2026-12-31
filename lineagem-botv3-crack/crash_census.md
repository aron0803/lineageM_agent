# crash_census.md — the definitive A/B: 1209-build vs 261216-build crash census

- **Date:** 2026-12-16 ~11:12→13:xx CST · **Device:** emulator-5556 (LDPlayer9, x86_64 + libhoudini)
- **Question (user):**「天堂M crash 是不是助手沒有更新到 1216，因為注入的程式碼錯了所以 crash」—
  is the crash caused by the assistant APK not being updated to 1216 (wrong injected code),
  or is it a houdini/memory flake independent of the build?
- **Scripts:** [`dbg_cc1.py`](dbg_cc1.py) (setup/boot/drive), [`dbg_cc2.py`](dbg_cc2.py) (N=8 census),
  [`dbg_cc3.py`](dbg_cc3.py) (forced trigger + soak). Device sampler [`tmp/cc_state.sh`](tmp/cc_state.sh).
  Raw data: `tmp/cc_census_{A,B}.jsonl`, `tmp/cc2_{A,B}_out.txt`, `tmp/cc_summary_{A,B}.json`,
  `tmp/cc_soak_*.json`, shots `tmp/cc_{A,B}_g*.png`. Claim: [`tmp/cc_claim.md`](tmp/cc_claim.md).

## 1. Build identification (md5)

| | A | B |
|---|---|---|
| APK | [`天堂M助手+1209_cracked.apk`](天堂M助手+1209_cracked.apk) | [`lineagem_botv3_261216_cracked_df.apk`](lineagem_botv3_261216_cracked_df.apk) |
| md5 | `F13346927CC1744DB1DE2E3A2D4E9DCD` | `79B67E0A0D176FF7D7AF839F4A090CDE` |
| size / entries | 19,419,925 B / 1242 | 19,417,896 B / 1242 |
| versionName / splash | 261209 / 20261209210513 | 261216 / 20261216093302 |
| classes.dex | 5,814,364 B = `classes_patched.dex` (**pass-13 tree**: 36 edits + 11a/11b + 13) | 5,813,840 B = `classes_261216_patched.dex` (36 re-anchored edits) |
| lib/x86_64/libhelper.so | md5 `e1599608…` (p5keyed v3) | md5 `82ecba26…` (261216 v3) |
| assets/libplugin64.bin | md5 `c3a45be0…` (**df i-leak wrap** — garbage to the loader) | md5 `2f86fe33…` (261216 **df_ks** = df worker-ret + corrected ks wrap) |
| device bin during census | `libplugin64_df_ks.bin` md5 `c8f57b25…` (corrected ks wrap; + i-leak control gen) | `2f86fe33…` (= APK asset) |

**B substitution (lead directive 12:0x):** the user wants the panel to read 助手版本 261216 at
session end, so build B = `lineagem_botv3_261216_cracked_df.apk` (integrate261216df's device
target: 261216 chain + the df drain-fix word @0x2d86f8 + recomputed key, ks-correct wrap), not the
tp3-only `lineagem_botv3_261216_cracked.apk` (`07325B14…`, installed 10:32→11:5x). The tp3 variant
keeps its pre-census dropbox evidence in §2. The 1209-side (A) numbers are unaffected.

**md5 substitution note (A):** the lead's A-md5 `3EAFD82E933EB32555BD339A7567FE58`
(19,298,304 B, report §5.37 "Shipping") was the 09:5x pass-13 APK; it was overwritten on disk at
10:28 by the drain-fix rebuild (drain_fix.md §4: rebuild → md5 `F1334692…`, `install -r -g` Success).
**Same classes.dex + same libhelper**; the only delta is the plugin asset (shipping = tp-era wrap,
current = df i-leak wrap). The 10:23–10:27 SIGSEGV cluster (§2) landed on `3EAFD82E`, i.e. the
pre-substitution build; the census re-runs the same tree with the corrected-wrap bin + one i-leak
control gen, so both plugin-wrap variants are covered inside phase A.

## 2. Pre-census crash evidence (dropbox, this boot)

All readable `data_app_native_crash` entries share ONE signature — game GLThread, SIGSEGV,
backtrace 100% `/system/lib64/libhoudini.so` (ARM→x86 translator), e.g. 10:25:14:
`pid 5477, tid 5643, name GLThread 215 >>> com.gamania.lineagem <<<`, `signal 11 (SIGSEGV),
code 128 (SI_KERNEL), fault addr 0x0`, frames #00–#03 all libhoudini.so (SEGV_MAPERR code-1
variants alternate; 13 files total, 4 `.lost`).

| era | APK on device | native crashes | window |
|---|---|---|---|
| 1209 shipping (`3EAFD82E`) | pass-13 tree | **12** (4 lost + 8) | 09:59:20 → 10:27:05 |
| 261216 tp3 variant (`07325B14`) | reapply build, pre-df | **1** (10:50:18) + **0** in the 9-min reapply soak | 10:32 → 11:06 |

The 8-crash cluster (10:23:24/10:23:57/10:24:42/10:25:14/10:25:42/10:26:10/10:26:37/10:27:05)
is the lead's "10:25 ×2" window, widened by dropbox: 8 gens crashed in 4 minutes on the 1209
build — a rate, not a flake. The single B-era crash (10:50:18, pid 16007, GLThread 287, same
houdini signature) happened while the device bin was an i-leak-wrapped df/dfb variant.

## 3. Census method (per build, N=8 + optional control)

Per generation: `am force-stop com.gamania.lineagem` → `rm libplugin64.so` → `logcat -c` →
dropbox baseline → `monkey` launch (≤120 s, 1 retry) → **login choreography** (title screen
needs 尋找我的角色 (1055,617) → 進入 (1090,660); auto-login alone stalls — first-run gens 1–2
proved it) → 3-min observation window: state samples at t+100/t+180
(`cc_state.sh`: bot pid/etime, game MAIN pid, `libplugin64` maps segs, `liblineage_sharedcpp`
segs, lmv3eng, 6444, bot windows), shots at t+180 (+60 s grace shot if not in-world) →
tallies: logcat `Fatal signal` / `signal 11 (SIGSEGV)` / `has crashed|Fatal Exception` /
`loadLibraryExt` / andhook / `exited cleanly (173)` / `has died`, crash-buffer `FATAL EXCEPTION`,
dropbox Δ(data_app_crash + data_app_native_crash + SYSTEM_TOMBSTONE), bot pid stability.
In-world = pixel HUD signature (red HP-bar block top-left ≥40 px + portrait lum <110; calibrated
on r26_s11/df_s5 vs title cc_dbg/r26_s5 vs dark hw_k_s150). First loaded gen (segs≥5) also runs
a 60 s per-tid strace of the bot pump → recvfrom size histogram (drain-fix payoff metric).
Boot: service-first ladder + **autodown update-modal dismissal** (1209 splash carries the
「更新內容」261216-changelog modal 馬上更新/稍後更新 that blocks 立即啟動 — the 11:1x no-ball saga;
fixed by uiautomator text taps, [`dbg_cc1.py`](dbg_cc1.py) `ui_tap_text`).

## 4. Phase A results (1209 pass-13 tree, df_ks bin + i-leak control)

Full table: [`tmp/cc_table_A.txt`](tmp/cc_table_A.txt) (in-world OR-ed over every per-gen
screenshot by [`dbg_cc4.py`](dbg_cc4.py); raw [`tmp/cc_census_A.jsonl`](tmp/cc_census_A.jsonl),
log [`tmp/cc2_A_out.txt`](tmp/cc2_A_out.txt)). Bot = single pid 9351, 腳本開始 resident through
all 9 gens (bot_stable 9/9, **exit173 = 0**).

| gen | bin | segs max | shared | fatal/sig11 lines | dialog | dropbox Δ | in-world | churn |
|---|---|---|---|---|---|---|---|---|
| 1 | df_ks | 0 | 0 | 9 / 18 | 1 | 18 | ✓ | 1 |
| 2 | df_ks | **7** | 3 | 9 / 18 | 6 | 18 | ✓ | 1 |
| 3 | df_ks | 0 | 0 | 10 / 19 | 2 | 15 | ✓ | 1 |
| 4 | df_ks | 0 | 0 | 9 / 18 | 4 | 15 | ✗ | 1 |
| 5 | df_ks | **7** | 3 | 8 / 16 | 2 | 16 | ✓ | 1 |
| 6 | df_ks | 0 | 0 | 9 / 18 | 1 | 17 | ✓ | 1 |
| 7 | df_ks | **7** | 3 | 6 / 12 | 4 | 12 | ✓ | 1 |
| 8 | df_ks | 0 | 0 | 9 / 18 | 1 | 18 | ✓ | 1 |
| 9 ctl | i-leak df | 0 | 3 | **0 / 0** | 0 | 0 | ✗ | 0 |

- **Crash rate A = 8/8 windows** (fatal_signal 6–10 per ~5-min window, ≈2/min; dropbox Δ 12–18 =
  the native-crash entries; dialog lines 1–6). Identical signature to the pre-census 10:23–10:27
  cluster (game GLThread, SIGSEGV, libhoudini frames).
- **Residency A = 3/8** (segs=7 + sharedcpp=3 + lmv=1 on gens 2/5/7). Crash rate does NOT track
  residency: resident gens crash 9/9/6, non-resident crash 9/10/9/9/9 → **within A, plugin
  residency is decoupled from crash rate** (task item 4's decoupling, inside one build).
- **Wrap control (gen 9, i-leak `c3a45be0`): 0/1 loads** (segs 0, no libplugin64.so ever written)
  vs 3/8 loads on df_ks → confirms the lead/integrate261216df off-by-one-RC4 diagnosis inside the
  census. The control gen also never left the title screen (0 churn, 0 crashes) — a no-progress
  point, so it is a residency control, not a crash-rate control.
- **In-world A = 5/8** (gens 1/3/6/7/8; the login choreography reaches 風木村莊 behind the
  tutorial overlay on those). Game gens churn every ~60–90 s (manage-loop restarts) on every
  window — churn is the crash/restart cycle, not a build difference.
- **Drain-fix payoff metric (gen 2, first loaded gen):** 60 s per-tid strace of the bot pump =
  **55 @lmv3eng connects, recvfrom = 38×95 B + 2 ECONNRESET** → the cmd-101 response is STILL the
  constant 95 B empty form with the df fix loaded and resident (see §6).

## 5. Phase B results (261216 re-applied + df drain-fix, df_ks bin)

Full table: [`tmp/cc_table_B.txt`](tmp/cc_table_B.txt); raw [`tmp/cc_census_B.jsonl`](tmp/cc_census_B.jsonl),
log [`tmp/cc2_B_out.txt`](tmp/cc2_B_out.txt). Bot = single pid 20094 resident through all 8 gens
(bot_stable 8/8, **exit173 = 0**). First B run (tp3-era choreo; gens stalled at the 尋找我的角色
list modal) preserved as `tmp/cc_census_B_partial.jsonl`; the re-run below uses the upgraded
choreography (adds the list's 連線 row-1 tap at (1107,207)).

| gen | bin | segs max | shared | fatal/sig11 | dialog | dropbox Δ | in-world | churn |
|---|---|---|---|---|---|---|---|---|
| 1 | 261216_df_ks | **7** | 3 | 0 / 0 | 0 | 0 | ✓ (brown .73, tl_red 168) | 0 |
| 2 | 261216_df_ks | **7** | 3 | 0 / 0 | 0 | 0 | ✓ (brown .80, tl_red 192) | 0 |
| 3 | 261216_df_ks | **7** | 3 | 0 / 0 | 0 | 0 | ✓ | 0 |
| 4 | 261216_df_ks | **7** | 3 | 0 / 0 | 0 | 0 | ✓ | 0 |
| 5 | 261216_df_ks | **7** | 3 | 0 / 0 | 0 | 0 | ✓ | 0 |
| 6 | 261216_df_ks | **7** | 3 | 0 / 0 | 0 | 0 | ✓ | 0 |
| 7 | 261216_df_ks | **7** | 3 | 0 / 0 | 0 | 0 | ✓ | 0 |
| 8 | 261216_df_ks | **7** | 3 | 0 / 0 | 0 | 0 | ✓ | 0 |

- **Crash rate B = 0/8 windows** (0 `Fatal signal`, 0 `signal 11`, 0 dialog lines, 0 dropbox Δ).
- **Residency B = 8/8** (segs=7 + sharedcpp=3 + lmv=1 on every gen, from the first sample) — the
  sharedcpp trigger fires on every generation, removing the reapply caveat (0/10+ un-fired).
- **In-world B = 8/8** (full HUD: brown ≥.73 + tl_red 118–192 at the t+180 mark).
- **Churn B = 0/8**: the game pid survives each whole 3-min window (23832/25513/26942/28337/
  29737/31112/32527/1749) — no freeze-restart cycle at all, vs A's ~60–90 s churn.
- First-loaded strace (gen 1): 58 @lmv3eng connects/60 s, recvfrom = **58×95 B** (empty form; §6).

## 6. Plugin-wrap control (lead + drain-fix finding)

The staged df bins (`c3a45be0` df / `7d31b043` dfk / `daf0a38b` dfb) were RC4-K2-wrapped with an
**off-by-one KSA leak** (dbg `rc4()` leaks i=255; the loader's RC4-K2 inits i=j=0) → every
i-leak-wrapped bin decodes to non-ELF garbage → dlopen fails = the true explanation of drain-fix's
load matrix (tp3 `39613716` 2/2 loads vs df 0/≥6), not word/key content. Corrected ks-wraps:
`libplugin64_df_ks.bin` (`c8f57b25…`) + `libplugin64_261216_df_ks.bin` (`2f86fe33…`, = B's asset).
Phase A ran the census on df_ks and kept **one i-leak gen as wrap control (gen 9): 0/1 loads**
vs 3/8 loads on df_ks → the wrap diagnosis holds inside the census too.

**Drain-fix payoff metric (both trees, first loaded gen):** A gen 2 = 55 @lmv3eng connects / 60 s
with recvfrom **38×95 B + 2 ECONNRESET**; B gen 1 = 58 connects / **58×95 B**. The cmd-101
response stays the constant 95 B empty form on BOTH trees with the df worker-ret fix loaded and
resident → drain-fix's >95 B populated expectation is still unmet; the tree-population residual
(nested-list/zone registration) remains the open follow-up, independent of the crash question.

## 7. Verdict on the user hypothesis

**「助手沒有更新到 1216，注入的程式碼錯了所以 crash」— SUPPORTED (with a mechanism nuance).**

| metric (N=8 windows each, same device/game/houdini/session) | A = 1209 pass-13 | B = 261216+df |
|---|---|---|
| crash windows (fatal signal / dialog / dropbox Δ) | **8/8** (69 fatal lines ≈ 8.6/window ≈ 2/min) | **0/8** |
| plugin residency (segs≥5) | 3/8 | **8/8** |
| in-world reached | 5/8 | **8/8** |
| game freeze-restart churn in window | 8/8 (~60–90 s cycles) | **0/8** (pid survives whole windows) |
| bot pid stability / exit-173 | 8/8 / 0 | 8/8 / 0 |
| pre-census dropbox (same boot) | 12 native crashes / 28 min (09:59–10:27) | 1 / 25 min + 0 in the 9-min reapply soak |

- **The crash is build-dependent, not translator-inherent.** The identical SIGSEGV-on-GLThread-in-
  libhoudini signature appears in both eras' dropbox, but only the 1209 surface produces it at
  rate: the 261216 injection surface (re-anchored dex patches + 261216 libhelper v3 + 261216
  plugin re-derived against the current game) removes it completely — together with the
  freeze-restart cycle (churn 0/8) that gave the 1209 surface its ~2/min crash rate.
- **Not a residency effect within A.** Resident gens (2/5/7) crash 9/9/6 — same as non-resident
  gens (9/10/9/9/9) → the mapped plugin alone is not the crash source; the whole 1209 injection
  surface (its hook shapes / dex gates against game 1.8.69) is. The i-leak control gen (0 loads)
  adds a no-progress point (0 crashes but title-stalled, 0 churn) — a wrap control, not a
  crash-rate control.
- **Houdini/memory-flake alternative rejected.** A flake would hit both builds equally; B shows
  0/8 census windows + 0 in the reapply 9-min soak + 1 in 25 pre-census min. The flake reading
  survives only as the signature (houdini frames), not the cause.
- **Mechanism note:** the 261216 assistant's own changelog is「適遊戲版本更新」(adapt to the game
  version update) — exactly the version mismatch the user guessed: the 1209 assistant's injected
  code predates game 1.8.69's recompiled shapes; updating the assistant to 1216 re-derives the
  injection surface against the current game and the crash/freeze cycle disappears.
- **Caveats:** (i) A's census md5 is the 10:28 successor `F1334692…` of shipping `3EAFD82E…`
  (same classes.dex + libhelper; plugin asset i-leak df, with corrected df_ks + i-leak control
  both measured inside phase A); (ii) B's churn-0 advantage is partly definitional (stable gens
  have no restart cycle to crash in) — but A's crash *rate* within its churned gens is the fair
  comparison and it is ~8.6/window vs 0; (iii) the 95 B empty cmd-101 response persists on both
  trees (drain-fix residual, §6).

## 8. Soak (winning build B) + end state

5-min soak on B ([`tmp/cc_soak_B.json`](tmp/cc_soak_B.json), log
[`tmp/cc3_B_out.txt`](tmp/cc3_B_out.txt), shots `tmp/cc_B_soak_t*.png`):

| t | bot pid / etime | game pid | segs | shared | lmv | bot windows | in-world |
|---|---|---|---|---|---|---|---|
| 0 | 20094 / 35:01 | 1749 | 7 | 3 | 1 | 3 | — |
| 60 | 20094 / 36:02 | 1749 | 7 | 3 | 1 | 3 | — |
| 120 | 20094 / 37:03 | 1749 | 7 | 3 | 1 | 3 | — |
| 180 | 20094 / 38:04 | 1749 | 7 | 3 | 1 | 3 | — |
| 240 | 20094 / 39:06 | 1749 | 7 | 3 | 1 | 3 | **✓** |

Soak tallies: fatal 0, sig11 0, dialog 0, exit173 0, died 0; bot_stable 1; game pid identical
across all five marks (no freeze-restart). **End state (lead directive):** B installed
(`79B67E0A…`), panel 使用說明 page reads **助手版本：261216**
([`tmp/cc_panel.png`](tmp/cc_panel.png) + [`tmp/cc_help.xml`](tmp/cc_help.xml)), bot 20094
resident 39+ min, game in-world at 風木村莊 with the bot driving (SELF/AUTO active,
[`tmp/cc_panel0.png`](tmp/cc_panel0.png)).

## 9. Closing summary (10 lines)

1. A = 1209 pass-13 tree (`天堂M助手+1209_cracked.apk`, md5 `F1334692…`, successor of shipping
   `3EAFD82E…`) vs B = 261216+df (`lineagem_botv3_261216_cracked_df.apk`, `79B67E0A…`);
   N=8 game generations × 3-min windows each, same device / game 1.8.69 / libhoudini / session.
2. **Crash: A 8/8 windows** (69 `Fatal signal` lines ≈ 8.6/window ≈ 2/min; every one = game
   GLThread SIGSEGV with 100% libhoudini backtrace, same signature as the 10:23–10:27 dropbox
   cluster) **vs B 0/8** (0 fatal, 0 dialog, 0 dropbox Δ).
3. **Residency: A 3/8** (segs=7 + sharedcpp=3 + lmv=1 on gens 2/5/7) **vs B 8/8** from the first
   sample — and inside A the crash rate is independent of residency (resident gens crash 9/9/6 =
   non-resident gens), so the mapped plugin alone is not the crash source.
4. **In-world: A 5/8 vs B 8/8**; freeze-restart churn inside windows: A 8/8 (~60–90 s cycles)
   vs B 0/8 (game pids survive whole windows).
5. Bot side identical and healthy on both: single resident pid (9351 / 20094), 腳本開始 through
   all gens, **exit-173 = 0** everywhere.
6. **Wrap control (gen 9, i-leak df `c3a45be0`): 0/1 loads** vs 3/8 on the corrected `df_ks`
   `c8f57b25` → the lead/integrate261216df off-by-one-RC4 KSA-leak diagnosis holds inside the
   census; B's APK asset is the corrected `261216_df_ks` `2f86fe33`.
7. Pre-census dropbox agrees: 1209 era 12 native crashes / 28 min (09:59–10:27) vs 261216 era
   1 / 25 min + 0 in the reapply 9-min soak.
8. Drain-fix payoff still unmet on both trees: first-loaded 60 s pump strace = 55 (A) / 58 (B)
   @lmv3eng connects with recvfrom **all 95 B** — the cmd-101 empty form persists with the df
   fix resident; tree-population residual stays open (independent of the crash question).
9. **Verdict: user hypothesis SUPPORTED** — the 1209 assistant's injected code predates game
   1.8.69's recompiled shapes (version-mismatched injection surface) → crash + freeze-restart
   loop; the 1216 assistant (changelog「適遊戲版本更新」) re-derives the surface against the
   current game and both disappear. Houdini/memory-flake reading rejected (B = 0/8 + 0 + 1).
10. Device end state = B: panel reads 助手版本：261216, bot 20094 resident 39+ min, game in-world
    風木村莊 bot-driven, soak 0 crashes. Report of record: this file; data:
    `tmp/cc_table_{A,B}.txt`, `tmp/cc_census_{A,B}.jsonl`, `tmp/cc_compare.txt`.
