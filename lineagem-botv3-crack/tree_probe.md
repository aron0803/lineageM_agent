# tree_probe.md — 凍在標題鏈：cmd-101 UI 樹之設備探測 + 靜態解剖（tree-agent）

> **任務**：lead 委派（天堂M助手+ bot frozen-at-title；第一張牌 = cmd 101 UI-tree request）。
> **日期/環境**：2026-12-16 01:34–02:15 · emulator-5556（LDPlayer9 x86_64, houdini v3）· bot = com.lineagem.botv3 pid 17948 (u0_a62) · game = com.gamania.lineagem（**observed 內重啟 3 次**：25661@01:31 → 32397@01:40 → 3703@01:58；每個 instance plugin base 恆 0x0c3b0000、libplugin64 ×7 + libAK ×3 + libload ×3 在 maps、@lmv3eng listener 活（game fd 61）、102–118 threads、7 條 amania.lineagem plugin threads）。
> **腳本**：`dbg_tree1.py`（adrp+add ref scan + cmd-id cmp scan + dlopen/dlsym bl scan）、`dbg_tree2.py`（8 個關鍵 region dump）、`dbg_tree3.py`（caller scan 全表）、`dbg_tree4.py`（bot2 strace 分析）、`dbg_tree5/6/7.py`（ANR trace 執行緒解剖）、`dbg_tree8.py`（fd36 RET 分佈）、`dbg_tree9.py`（fn-ptr qword scan）、`dbg_tree10.py`（0x403 descriptor table dump）、`dbg_tree11.py`（table 引用者 scan）；device 腳本 `tmp/tp_state.sh`、`tp_logcat.sh`、`tp_strace_bot.sh`、`tp_strace_bot2.sh`、`tp_strace_run.sh`、`tp_strace_game.sh`、`tp_fds.sh`、`tp_threads.sh`、`tp_dumpsys.sh`、`tp_shell.sh`、`tp_sigquit2.sh`、`tp_treeprobe2.sh`、`tp_record2.sh`、`tp_count.sh`、`tp_tools.sh`。
> **輸出**：`dbg_tree1..11_out.txt`、`tmp/tp_strace_bot_out.txt`（60s）、`tmp/tp_strace_bot2_out.txt`（30s, -s 512）、`tmp/tp_strace_run_out.txt`（run-thread 25s）、`tmp/tp_trace_01.txt`（SIGQUIT ANR trace）、`tmp/tp_logcat_after.txt`。
> **交叉**：`c0755_feed.md`（gate 鏈）、`gate_hunt.md`（@lmv3eng 95B、AndHook mmap EINVAL ×14）、`plugin_strings_full.md`（349 表、typeinfo 列）、`ollvm_unflatten.md`（workers A/B）、`seg9_handlers.md`/`seg9_vm_analysis.md`（VM groups）、`snr_analysis.md`（prog5）、`libload_analysis.md`（libAK blob）、`plugin_analysis.md`（cmd 表）。

---

## 0. 10-line summary

1. **Device probe（60s×2 + run-thread 25s strace）：bot 的 @lmv3eng traffic = 0**。昨日 gate_hunt 的 1Hz cmd-101 轮询（115B req→95B resp→close）**消失了**——兩個 60s/30s window（01:35–01:36、01:41–01:44）共 180+90 個 connect 全是 fwmarkd(2Hz) + 127.0.0.1:27042 ECONNREFUSED(1Hz, prog29 heartbeat)，**零 @lmv3eng connect、零 cmd-101 请求/回应** → 95B-vs-650B 量尺今天无样本可测（bot 根本不发问）。
2. **Bot 卡點 = m4626 mismatch branch（不是 tree 空回應）**：SIGQUIT ANR trace 決定性——Thread-8 (18244) stack = `run → m4684 → m4521 → m4626 → C0882.ⱍ → AbstractC0849.mo4392 → Thread.sleep(1000)`＝bot run loop 在 **m4626 的 1Hz trap loop 內睡**；且走的是 **mismatch 分支**（m4402() ≠ "com.gamania.lineagem" → log + m4386 startActivity + t0 reset → sleep）——expected 分支會叫 m3928→prog5→connect，strace 零 connect 佐證。
3. **m4402 破因 = dumpsys Permission Denial**：m4402() = `dumpsys window | grep mFocusedApp`（AbstractC0849:287）；實測 **uid 10062（bot）→ "Permission Denial: can't dump WindowManager ... missing android.permission.DUMP"** → grep 空 → m4402 null → mismatch 永久（t0 每秒 reset → 600s timeout 永不触发 → m4505 不从 m4626 发）。Root 執行則有 line + RET=0。Flaky 佐證：01:35 window 39 cycles 中 10 次有 line（135B 完整回應 = line+UUID+RET）、01:41 window 57 cycles **0 次**（全 39B = UUID+RET only）；且 UUID sentinel 恆定（f4859）+ dumpsys 慢 → read 落後一 cycles（01:35:42.937 的 135B line 在 cmd write 後 0.6ms 到達 = 前一 cycle 的輸出）。
4. **prog5（nativeSendRequest）零 syscalls**：run-thread-only strace 25s = 9176 futex + 48 write + 48 ioctl，**零 socket/connect/send/recv/close**；01:35 的 10 個 match cycles 也零 connect → **即使 m4402 命中，prog5 也在 socket() 之前早夭**（cf. snr_analysis §8 dbg_snr4 模擬「prog5 早夭 @0xb9」；昨日它 1Hz connect 活）。m3928 → null 的直接原因在 libhelper prog5 前段（rec 0–982 preamble），不在 plugin。
5. **Game 側 tree = count 1、20s 不動（in-world 全 HUD）**：[base+0x654728] = **1**（list head [base+0x654718] = 單一 node 0x763870d9ab00，t0/t20 同址同值）；instance 3703 已跑 7:33、角色在 town 全 HUD、HUD 動畫 constantly addChild → **count 應上百卻停 1** → addChildHelper/CSLoader hooks **要嘛没 fire、要嘛 lambda 全拒**（H3 主證）。Record node 前 128B = 非指針 junk（name 非明文內聯——可能加密），無 "RootNode" 可讀。
6. **Hook 日誌 = 零**：logcat buffer（回溯到 01:30 boot）`grep -iE 'AK|hook|AndHook'` = **0 行**（gate_hunt 舊 boot 有 AndHook mmap errno=22 ×14 + houdini Fatal 0x0180021e；本 boot 全 silent——要嘛乾淨安裝、要沒嘗試）。7 條 plugin threads 活著（state S）。
7. **Static — tree-build entry（seedNode @0x2c77b8）會 seed + walk children，非 events-only**：x0=node → 兩個 check call（blr [0x653ec8] @0x2c7810/0x2c7824, tbz w0,#0 gate @0x2c7828）→ 建 0x70B stack record → **命名 "RootNode"**（adrp+add 0x627eea @0x2c7854-58 → bl 0x54528c @0x2c785c）→ rec[0]=node ptr（@0x2c7864）→ 第三 call blr [0x653ed8]（@0x2c7870）→ **children walk：offset-getter 0x2e69e0(node,+0x160)/(node,+0x168) = child begin/end（@0x2c7888–0x2c78a4）**→ loop **classifier 0x2c6258(child, rec)（@0x2c78c4）**→ pthread_mutex_lock([0x654148])（@0x2c78e4）→ malloc(0x80) record node → **append list [0x654718] + count [0x654728]++（@0x2c7964–0x2c7998）**→ unlock（@0x2c79a0）。**但 seedNode 零靜態參照**（bl/b=0、qword=0、mov+movk=0、adrp+add=0）→ 只能被 indirect 呼叫（seg9 VM frame blr 家族）。
8. **Static — 6 個 hook lambdas 全在 {0x403, fn, gotSlot} descriptor table @0x2c00–0x32xx，零靜態 callers**：showHPEffect-lam 0x2c90dc@slot 0x2c38 · addChildHelper-l0/l1/l2 0x2c98f8/0x2ca090/0x2cb0a4 @0x2d88/0x2ed8/0x3028 · CSLoader-l0/l1 0x2cc650/0x2cdbe8 @0x3178/0x32c8（+ siblings 0x2c8f44/0x2c900c/0x2c9184/0x2c95a4/0x2c99a4/0x2cc3e8/0x2cc6f8）；table base 經 ~10 個 relocated pointer slots（R_AARCH64_RELATIVE addend 0x2c00 @0xa60d3/0xa8fcb/0x1eb62b/0x1ebde7/0x1f5abb/0x1f7843/0x1fcd4b/0x201943/0x20582f/0x20d317）；**零 adrp#0x2000/0x3000 code refs** → table 由 VM/materialized pointers  walked。Lambda 本體引用 typeinfo 表做節點分類（refs @0x2c916c/0x2c998c/0x2ca124/0x2cb134/0x2cc6e0/0x2cdc78）。Classifier 0x2c6258 = node→class-name mapper（17 個 class typeinfo refs @0x2c67c8–0x2c6f8c + widget class names + 自我遞歸 callers 0x2c6b84/0x2c6cb4/0x2c6db0/0x2c6e8c）。
9. **Static — cmd-101 handler**：① dispatch site @**0x28a168**（CFA-flattened fn 0x28a0e8–0x28a268：`ldur w8,[x29,#-8]; cmp w8,#0x65; csel w8,w23,w24,eq`＝state==101 case；case blocks @0x28a1b0/0x28a228 经 **blr [0x653cf8]** 发 handler call）② response builder @**0x2a07c4**＝**101-iteration（0x65）field-search loop**（w20=0..100；list walk + field@0x1c==w20 搜尋 + field@0x20 抽出，0x2e69e0/0x2e6c3c/0x2e64b4）+ JSON `{status:"success", data:[...]}` 序列化（0x2fc40c/"success"@0x6274e0、0x301160/"status"@0x627324、0x2fcd7c、0x2fccdc、0x2fc364/"data"@0x627727；error 分支 @0x2a0848–0x2a089c 走 mutex [0x654288]）③ request parse："cmd" key ref @**0x29d808**（唯一 code site）、"unknown command" @**0x2a2230**、isReady（cmd-3）@**0x2a01c8** ④ **seg9 VM：group g3 = 带 cmd-101 field 的 group**（dbg_seg9_blobs_out.txt S6：g3 +5=0x65×1、+5=0xff、+6=0x9；g3 blob 0x6fd398–0x6fef00、15 units/30 cases；g5 = cmd 3 heartbeat twins g4/g5）。
10. **Verdict：H3 > H1 > H2 > H4**（§5 詳）＋ **三個新 bot 側發現**：N1 m4402 dumpsys denial（m4626 永久 mismatch）、N2 prog5 零 syscalls 早夭、N3 game ~10–18min 重啟循環（每 instance 全新 count=1 tree）。最小修候選：**plugin 側＝驗證 AKHookFunction 注册結果 + scene-change 時 re-seed（rootUpdateScene fn @0x2960b0/0x2970c8 接線 seedNode）或 cmd-101 handler lazy-seed（count≤1 時 seedNode(Director::getRunningScene())）——self-heal 不依赖 hook**；bot 側＝m4402 fallback（非 dumpsys 焦点偵測）+ prog5 早夭排查；Java 側 parse 鏈完好（昨日的 95B-null 現在被上游堵死）。

---

## 1. Device probe — bot traffic（任務 #1）

### 1.1 60s/30s 全 process strace（01:35:38–01:36:38、01:41:22–01:42:xx）

| 觀測 | 值 |
|---|---|
| @lmv3eng connect | **0**（兩個 window 合计；vs gate_hunt 昨日 1Hz） |
| connect 総數 | strace1: 180 = fwmarkd 120 (2Hz) + 27042 ECONNREFUSED 60 (1Hz)；strace2: 90 = 60+30 同型 |
| cmd-101 请求/回应 | **0**（无 115B req、无 95B resp）→ 95B/650B 量尺無样本 |
| fd 35/36（persistent shell） | write = **tid 18244（run thread）**每 ~1.05s 下 `dumpsys window \| grep mFocusedApp` + 155B wrapper（`__RET=$?;echo UUID;echo UUID >&2;echo $__RET;unset __RET`，UUID=7d32388d-…恆定）；read = pool threads（18233/18234） |
| fd 36 回應 sizes | strace1：135B×10（**含 mFocusedApp line** 的完整回應）+ 39B×29（UUID+RET only）；strace2：39B×23+（**全無 line**） |
| fd 66 | 未命名 unix socket（inode 668317）recvfrom 104B datagrams ~5Hz（首 byte = 0x68 = 長度 prefix）＝bot 内部事件 queue（非 lmv3eng） |
| fd 30 | socketpair 8B ping-pong 20Hz（Timer-0 watchdog） |
| Timer-2 (18142) | 27042 dial 1Hz + /proc/self/maps+status ~7Hz（223s CPU 累计——busy liveness thread） |

### 1.2 Run-thread-only strace（25s，tid 18244）

```
9272 lines = 9176 futex + 48 write + 48 ioctl
socket/connect/send/recv/close = 0
```

→ run thread 在 futex-heavy 的 1Hz loop（m4402 exec + sleep）；**prog5 若被呼叫必有 socket 家族 syscalls——零**。

### 1.3 SIGQUIT ANR trace（01:45:03，/data/anr/trace_01 → tmp/tp_trace_01.txt）

**Thread-8 (tid 22, sysTid 18244) = bot run loop，Sleeping：**

```
at java.lang.Thread.sleep(Native method)
at java.lang.Thread.sleep(Thread.java:373/314)
at ڙ.ᡋ.ⱍ(SourceFile:2)        = AbstractC0849.mo4392(int) = sleep   [AbstractC0849.java:129-132]
at ॴ.Խ.ⱍ(SourceFile:29)        = C0882 的 sleep wrapper            [C0882.java:38389→]
at ॴ.Խ.㝨(SourceFile:109)      = C0882.m4626()                      [C0882.java:42041-42065 ✓ 㝨=m4626]
at ॴ.Խ.ఓ(SourceFile:31)        = C0882.m4521()（25k 行 state machine）[C0882.java:4730→30149 ✓]
at ॴ.Խ.䊋(SourceFile:3)         = C0882.m4684()（run loop）           [C0882.java:46832→ ✓]
at ॴ.Խ.run(SourceFile:88)       = C0882.run()
```

其他 threads：main = Looper idle · Timer-0/1/2 = TimedWaiting · pool-1-thread-3/4 = parked · Thread-6 = ServerSocket.accept（libengine listener）· Thread-9 = poll · **無第二個 run-loop thread**。

### 1.4 m4402 破因（tp_dumpsys.sh / tp_shell.sh 實測）

```
=== as root ===            mFocusedApp=AppWindowToken{...com.gamania.lineagem/...}  + RET=0
=== as uid 10062 (bot) === （空）                                                    + RET=1
    dumpsys window → "Permission Denial: can't dump WindowManager from pid=…, uid=10062
                      due to missing android.permission.DUMP permission"
=== mCurrentFocus ===      Window{bf34e90 u0 com.lineagem.botv3}   ← bot 自己的窗有 focus
=== mFocusedApp ===        AppWindowToken{… com.gamania.lineagem/com.lineage.AppActivity t40}
```

- m4402 解析鏈（AbstractC0849:287-298 + C1116/C1124/AbstractC1126/AbstractCallableC1117）：runner 把 155B wrapper 寫進 persistent sh stdin；stdout reader（m5292/m5293）**讀到恆定 UUID sentinel 停**、sentinel 後一行 = __RET → f4843（exit code）；f4844 = sentinel 前 lines → m4402 對每行跑 m4396（'/' 前最近空格起的 package 子字串）、**取最後一行結果**。
- 因此：dumpsys denial（無 line、RET=1）→ m4378() false → **m4402 = null → mismatch**；縱使有 line，**sentinel 恆定 + dumpsys 慢 → 讀取落後一 cycle**（135B line 在 cmd write 後 0.6ms 到達實證）——m4402 的 match 本質上 race。
- m4626 mismatch 分支每秒：m4538 log + **m4386("com.gamania.lineagem") = startActivity(getLaunchIntentForPackage)** + t0=now → 600s timeout 永不触发 → **m4505 不从这条链发**、log 停在 啟動遊戲/初始化、零 cmd-101。
- **prog5 早夭**：01:35 的 10 個 match cycles → m3928 → SocketUtils.m4273 → nativeSendRequest（prog5，snr_analysis：rec983 起才有 socket(1,1,0)）→ 全 process strace 零 connect → **prog5 在 preamble（rec 0–982：decode/JNI env/fopen block）就 return**（cf. dbg_snr4 模擬「早夭 @0xb9」）。昨日 prog5 活（1Hz connect→115B→95B→close）→ **今天新斷點在 libhelper 侧**，與 plugin tree 状态無關。

---

## 2. Game process probe — hook 有没有 fire（任務 #2）

| 項 | 結果 |
|---|---|
| logcat `AK\|hook\|AndHook`（buffer 回溯到 01:30 boot） | **0 行**（舊 boot 有 AndHook mmap errno=22 ×14 + houdini Fatal 0x0180021e；本 boot 全 silent） |
| logcat houdini/plugin/SceneType | 只有 avc denied（GLThread 426 fastpipe/cfg-ynidy）、dex profile、chatty——無 plugin 输出 |
| plugin threads | 7 條 amania.lineagem（state S）+ 102–118 threads total；plugin maps ×7、libAK ×3、libload_x64 ×3 ✓ |
| @lmv3eng | listener 活（/proc/net/unix inode 785043 = game fd 61；Thread-17 child 继承 fd 61 COW）；**零 connected client** |
| **tree list/count** | [base+0x654718] = 單一 node（0x763862d00080 @32397、0x763870d9ab00 @3703）；**[base+0x654728] = 1，t0/t20（20s 间隔）不变**——in-world 全 HUD、instance 3703 已 7:33 → **hook 没在加節點** |
| record node 内容 | 前 128B = 非指針 junk（`ebb6090213efd42a…`）——name 非明文內聯（splitmix64 加密或 indirect）；無 "RootNode" 可讀 |
| plugin 執行期 globals | [0x653ec8]=0x76385c52fdb8、[0x653ed8]=0x76385c52fd58（seedNode 的兩個 check fn ptr——**非 null**，指向 houdini translation 區/liblineage 上方）；mutex [0x654148]=0（unlocked）；opaque globals [0x654bb8]/[0x654bbc]=0/0；server struct slot [0x654378]=0x76388bea3180（live，gate_hunt §4 同構） |
| game strace | **15 次 attach 全 EPERM**（PTRACE_SEIZE refused——gate_hunt 同款 window，但這次 15 retries × ~2s 全敗）→ game 侧 syscall 级 hook-hit 計數缺席（以 count-growth 替代） |

**判讀**：count=1 且 20s 不動 = **addChildHelper hook 要嘛没注册成功、要麼 lambda 被 typeinfo 比對全拒**。HUD/動畫在 town 裡 continuously addChild——若 hook 活，count 必然成長。logcat 零 hook 輸出 + 舊 boot 的 AndHook mmap EINVAL ×14（houdini bridge 摩擦）支持「注册失败/半失败」。

---

## 3. Static — cmd-101 handler + tree-build entry（任務 #3）

### 3.1 seedNode @0x2c77b8（tree-build entry；"RootNode" ref site 0x2c7858）

```
0x2c77b8  stp x29,x30,[sp,#-0x40]!        ; prologue（function start）
0x2c77d4  mov x20, x0                     ; x0 = node arg
0x2c7808  ldr x8,[x19,#0xec8] ; blr x8    ; check-fn #1 = [0x653ec8](node)   ← runtime fn ptr
0x2c781c  ldr x8,[x19,#0xec8] ; blr x8    ; check-fn #2 (same slot, 2nd call)
0x2c7828  tbz w0,#0, 0x2c79d8             ; gate：bit0=0 → 跳 epilogue（不 record）
0x2c782c–0x2c7850  ; 0x70B stack record 初始化（zero-fill + ptr pairs +0x40..0x58, float +0x62）
0x2c7854  adrp x1,#0x627000 ; add x1,x1,#0xeea   ; x1 = "RootNode" (0x627eea)
0x2c785c  bl 0x54528c                     ; record.name = "RootNode"（string assign）
0x2c7864  str x20,[x22]                   ; record[0] = node ptr
0x2c7868  ldr x8,[x8,#0xed8] ; blr x8     ; check-fn #3 = [0x653ed8](node)
0x2c7888  mov w1,#0x160 ; bl 0x2e69e0     ; children.begin = getter(node,+0x160)
0x2c7898  mov w1,#0x168 ; bl 0x2e69e0     ; children.end   = getter(node,+0x168)
0x2c78bc–0x2c78d8  ; loop: x0=*x19++; bl 0x2c6258   ; classify(child, record) ← 遞歸
0x2c78e4  bl 0x5ac0e0 (pthread_mutex_lock [0x654148])
0x2c7964  mov w0,#0x80 ; bl 0x5abe84      ; malloc(0x80) record node
0x2c7978  bl 0x2db3ec                     ; record-copy(stack rec → node)
0x2c797c–0x2c7998  ; append 到 list [0x654718]（next/prev 指針操盤）+ count [0x654728]++
0x2c79a0  bl 0x5ac0d0 (pthread_mutex_unlock)
0x2c79d8–0x2c79f4  ; epilogue（record-free 0x2db83c ×2 path）
```

**答案（任務 #3 核心）**：tree-build entry **會从传入 node seed + walk children**（+0x160/+0x168 = children vector begin/end）＋遞歸 classifier——**不是 events-only**。但：
- **seedNode 零靜態參照**（bl/b=0、qword=0、mov+movk=0、adrp+add=0，dbg_tree3/9/11）→ 只能 indirect 呼叫（seg9 VM frame blr 家族，seg9_handlers §7.3）。
- children offsets（+0x160/+0x168）**未对照本 game 的 cocos2d Node layout 驗證**——若 offsets 不合，walk 回空 → count 停 1（H1 变体）。
- check-fn ptrs [0x653ec8]/[0x653ed8] 執行期非 null（§2）→ seed 的 gate 呼叫有目標；但 tbz gate 若回 0 → 整個 record 跳過（count=0 的可能）。

### 3.2 六个 hook lambdas + descriptor table（任務 #3/#4 銜接）

| lambda | fn vaddr | typeinfo 表 ref（lambda 本體內） | table slot |
|---|---|---|---|
| showHPEffect | 0x2c90dc | 0x2c916c（0x6282db "Z12showHPEffectPviiE3$_0"） | 0x2c38 |
| Node::addChildHelper $_0 | 0x2c98f8 | 0x2c998c（0x62838d） | 0x2d88 |
| Node::addChildHelper $_1 | 0x2ca090 | 0x2ca124（0x628496） | 0x2ed8 |
| Node::addChildHelper $_2 | 0x2cb0a4 | 0x2cb134（0x62859f） | 0x3028 |
| CSLoader::createNode $_0 | 0x2cc650 | 0x2cc6e0（0x6286b6） | 0x3178 |
| CSLoader::createNode $_1 | 0x2cdbe8 | 0x2cdc78（0x6287e0） | 0x32c8 |

- Table = **{0x403, fn_ptr, got_slot} 三连**（0x2c00–0x32xx+；siblings：0x2c8f44@0x2c08、0x2c900c@0x2c20、0x2c9184@0x2c50、0x2c95a4@0x2d70、0x2c99a4@0x2da0、0x2cc3e8@0x3160、0x2cc6f8@0x3190…）＝ **AKHookFunction 注册表**（fn = replacement、got_slot = original-fn 输出槽、0x403 = descriptor marker）。
- Table base（0x2c00）只被 ~10 個 **R_AARCH64_RELATIVE relocation slots** 持有（addend 0x2c00 @0xa60d3/0xa8fcb/0x1eb62b/0x1ebde7/0x1f5abb/0x1f7843/0x1fcd4b/0x201943/0x20582f/0x20d317）；**零 adrp#0x2000/0x3000 code refs** → 注册/遍历由 relocated pointers + VM 驱动。
- **六 lambdas 零靜態 callers** → 若注册没跑/失败，它们永远不执行 → 与 count=1 一致（H3 主證）。
- Hook API 解析链（plugin_init_analysis §3.4 + 本輪）：plugin runtime dlsym **AKHookFunction**（string 0x6272a1）+ **AKPatchMemory**（0x6272b0），经 dlopen(NULL,RTLD_LAZY)+dlsym（global handle @0x3a0bcc）或 list-walk dlsym（@0x3a083c）；runtime dlopen /data/local/tmp/libAK_arm64.so + liblineage_sharedcpp.so @0x3a05f0。**bl→PLT dlopen/dlsym scan = 空**（dbg_tree1 §C）→ dlsym 经 fn ptr，一致。init0 decryptor setup（0x2ce590–0x2ce930）先解密 liblineage_sharedcpp.so/libAK_arm64.so 路徑 + AKHookFunction/AKPatchMemory 字串表。

### 3.3 cmd-101 handler（plugin 侧）

| 组件 | vaddr | 证据 |
|---|---|---|
| request parse（"cmd" key） | **0x29d808** | 唯一 code-site adrp+add → 0x62784b "cmd"（dbg_tree2 §1） |
| dispatch default（"unknown command"） | **0x2a2230** | ref → 0x627b93 |
| **cmd-101 dispatch case** | **0x28a168** | CFA fn 0x28a0e8–0x28a268（dispatch root 0x28a0e0；state tree over w21–w28 + consts 0xd402f3b2/0x3d583f42/0x5e80b72d/0x49df3b9f…）：`ldur w8,[x29,#-8]; cmp w8,#0x65; csel w8,w23,w24,eq`＝state==101 → next w23；case blocks 0x28a1b0/0x28a228 经 **blr [0x653cf8](x0,w1=state,w2)** 发 handler call |
| **cmd-101 response builder** | **0x2a07c4**（loop head 0x2a0738） | `add w20,w20,#1; cmp w20,#0x65; b.ne 0x2a0738`＝**101-iteration loop**（w20=0..100；每圈 list-walk 找 field@0x1c==w20 的 entry、抽 field@0x20（0x2e69e0/0x2e6c3c/0x2e64b4））→ 完後 JSON 组装：`bl 0x2fc40c(x0,"success"@0x6274e0)` / `0x301160(0x58,"status"@0x627324)` / `0x2fcd7c` / `0x2fcb9c` / `0x301160(0x58,"data"@0x627727)` / `0x2fccdc`＝**{status:"success", data:[…]}**；error 分支 0x2a0848–0x2a089c（mutex [0x654288] + str 0x62793d + 0x2fe1d0 + store [0x654ab8] + 同 success/status JSON）；malloc(0xa8) zero-fill record @0x2a08a0（[x0+4]=0x19d、+0x78 self-list-head） |
| cmd-3 handler（isReady） | **0x2a01c8** | ref → 0x62791c "isReady" |
| **seg9 VM group** | **g3**（blob 0x6fd398–0x6fef00，15 units/30 cases） | dbg_seg9_blobs_out.txt S6：g3 fields **+5=0x65(=101)**×1、+5=0xff(-1=C1791)、+6=0x9、+2=0xd2 → **g3 = 带 cmd-101 field decrypt 的 group**（任務 #3 所指）；g4/g5 = twins（request/response pipelines，241 units）含 cmd 3/9 heartbeat fields；g9 +11=0x9 |
| scene-type fn（rootUpdateScene 链） | 0x2960b0–0x297xxx | refs：SceneTypeMain@0x627e74 → 0x29616c/0x2c2488/0x2c24a4/0x2c65dc；**rootUpdateScene@0x62821e → 0x2970c8**；SceneType@0x62822e → 0x2970ec——scene 分类/更新函数群（**re-seed 是否接線于此未决**——H1/H2 关键） |

### 3.4 Classifier 0x2c6258（node→class-name mapper）

- 引 17 個 class typeinfo（0x2c67c8–0x2c6f8c：spine::SkeletonAnimation、cocos2d::Scene/Node/Sprite/ParticleSystemQuad/ProgressTimer、ui::Layout/Text/TextBMFont/Button/CheckBox/ImageView/ListView/LoadingBar/ScrollView/PageView/TabControl）+ widget class names（Scene/RootNode/ImageView/ListView/…@0x2c65dc–0x2c6f8c）+ record-copy 0x2db3ec（callers 0x2c6ba4/0x2c7978/0x2a2f64/0x2afa2c）+ record-free 0x2db83c（18 callers）。
- 自我遞歸 callers：0x2c6b84/0x2c6cb4/0x2c6db0/0x2c6e8c（classifier 内部 children  descent）+ seedNode 0x2c78c4。
- QuickItemSlot/QuickSpellSlot typeinfos（0x627ba3/0x627bbd）→ 另一組 fn（0x2ba974/0x2bc104–0x2d28d8 refs）＝ quickslot 讀取器（非 tree 主链）。

---

## 4. Cross-ref（任務 #4）

### 4.1 plugin_strings_full.md typeinfo 列 ↔ 本輪發現

- §4 的「6 組 __ndk1::function lambda typeinfo（12 條字串）」＝ §3.2 表的 **classification strings**：lambda 本體（0x2c916c/0x2c998c/0x2ca124/0x2cb134/0x2cc6e0/0x2cdc78）用它们做 `std::function` 型別標記 + 節點 typeinfo-name 比對 → **hook 目標實錘升级为 hook 注册表實錘**（descriptor table slots 0x2c38/0x2d88/0x2ed8/0x3028/0x3178/0x32c8）。
- §4 的 19 個 class typeinfo（Scene/Node/Sprite/ui::*…）＝ classifier 0x2c6258 的比對表（§3.4）——**tree 路徑 = class-name 比對，非 vtable walk** → 若 game 的 cocos2d typeinfo name 與 plugin 預期不同（版本/mangling 差異），lambda 會全拒（H3 变体：hook fire 但 classify 失敗 → count 停 1）。
- §4 的 rootUpdateScene/SceneType（0x62821e/0x62822e）＝ scene-type fn 群（§3.3 末列）——**re-seed 触发点的候選**。

### 4.2 ollvm_unflatten.md workers A/B（0x2a6c94/0x2a7838）——他們带什麼？

- Workers A/B = **plugin 側 detached one-shot TCP clients**：socket setup → `inet_addr('127.0.0.1')` → connect → `strlen`+`send(arg buf)` → free/close/pthread_exit（ollvm_unflatten §3.3/3.4）；spawners 0x2a654c/0x2a70f0 建 arg string（**'--end--'@0x6272f9 比對**、tagged reads csinc/csel）→ pthread_create(worker, arg)。
- **帶的 content = '--end--'-framed 协议字串 = libengine/TouchComponent UI channel**（seg9_handlers §4：「the UI channel goes through libengine/TouchComponent (--end-- protocol)」；bot 侧对应 AbstractC0849.m4397 = `write(m7106(obj)+"--end--")` 到 socketChannel + Thread-6 ServerSocket.accept listener）。
- **與 tree 无关**：UI 樹走 @lmv3eng（bot 侧 prog5 client ↔ plugin server）；workers A/B 是 plugin→bot 的 UI touch 事件通道（port = tagged-config port slot；gate_hunt §4：port slot=0 → plugin TCP server 分支 vestigial——workers 的 connect 目标 port 同样可疑）。
- 與 cmd-101 的关系：無直接——但 workers A/B 的 spawner 链（0x2a654c→worker A→0x2a70f0→worker B）与 cmd-101 dispatch fn（0x28a0e8–0x28a268）同在 seg[2] 0x28–0x2axxxx 區——**同一 CFA 代码池**，ollvm_unflatten 的 dispatcher 解剖（state w8、cmp-tree、latch）直接适用於 0x28a168 的 state==0x65 case 判讀。

### 4.3 snr_analysis.md（prog5）↔ 本輪 N2

- prog5 = nativeSendRequest = pool 0x780d90、3235 rec、**純 AF_UNIX @"lmv3eng" one-shot**（rec983 socket(1,1,0) → sockaddr family=1 + 7 decoded bytes "lmv3eng" → connect addrlen=10 → send(strlen) → recv(256) → close）。
- 昨日：thread 25829 1Hz connect→115B→95B→close（live）。今日：**零 syscalls（preamble 早夭）**——snr_analysis 已记「模擬實跑 prog5 早夭 @0xb9」→ 本輪在 real bot 复現了早夭（且与 m4402 mismatch 叠加成双重阻断）。
- 27042 = prog29 heartbeat 探针（1Hz ECONNREFUSED tolerated）＝本轮 strace 看到的 Timer-2 dial ✓。

---

## 5. Verdict — H1–H4 ranked + minimal fix（任務 #5）

### Ranking

| Rank | Hypothesis | 证据 | 反证/缺口 |
|---|---|---|---|
| **1** | **H3 — libAK hook 静默失败（注册没跑/失败/lambda 全拒）** | ① tree count=1、20s 不动，in-world 全 HUD（addChild 应 continuously fire）② 六 lambdas 零靜態 callers、只在 descriptor table（注册驱动）③ logcat 零 AK/hook/AndHook 行（本 boot）④ 舊 boot AndHook mmap EINVAL ×14 + houdini Fatal（bridge 摩擦史）⑤ dlsym(AKHookFunction) 经 dlopen(NULL)——x86_64/houdini 下 libAKx64 vs libAK_arm64 **不同 md5 build**（libload_analysis §6）可失败 | 若注册成功但 typeinfo 比對全拒（版本/mangling 差异），现象同——需 install-time 日志或 GOT-slot 检查区分 |
| **2** | **H1 — hook 装在 tree build 后／seed 只跑一次（错过既有节点）** | seedNode 存在且 walk children（非 events-only）但**零靜態參照**（indirect/VM 呼叫）；count=1（root-only）⇒ seed 跑在 childless node 上（plugin load 时 scene 未建）且 **scene change 无 re-seed**（rootUpdateScene fn 0x2960b0/0x2970c8 存在但未接线证据）；children offsets +0x160/+0x168 未验证 | 若 hook 活，count 应随 HUD 动画成长——它没有 → H3 壓过 H1（H1 是 co-factor：seed 一次性 + 无 re-seed + events 死 = 三重漏） |
| **3** | **H2 — tree 读错 scene（title cached）** |  weakened：**per-instance 全新 tree**（01:58 新 process → count=1 从零开始）→ 无跨 instance 缓存；但 instance 内 root record 不随 scene change 更新（无 re-seed）→ 若 seed 的 root 是 title/initial scene，分类永 null（SceneTypeLoading skip 规则，c0755_feed §8） | record name 非明文（加密/indirect）→ 无法确认 seed 的是哪个 scene；in-world 7:33 后仍 count=1 → 即使 root 是 title，**events 也没补**（回到 H3） |
| **4** | **H4 — cmd-101 回应正常但 Java parse 失败** | 昨日成立（95B → m3928 null → m4626 不 exit）；**今日 dead**：bot 根本不发问（m4402 mismatch 永久 + prog5 零 syscalls）→ parse 链上游全堵 | 复活条件：H3 修复（tree 有内容）+ prog5 恢复 → 95B-vs-650B 量尺重新可测 |

### 新發現（H1–H4 之外，bot 侧双重阻断）

- **N1 — m4402 破**：`dumpsys window` 以 uid 10062 跑 = **Permission Denial（android.permission.DUMP missing）** → grep 空 → m4402 null → m4626 mismatch 分支永久（t0 每秒 reset → 600s 永不触发 → m4505 不从 m4626 发；log 停 啟動遊戲/初始化；零 cmd-101 polling）。Flaky：01:35 = 10/39 cycles 有 line、01:41 = 0/57。恒定 UUID sentinel + dumpsys 慢 → 读取落後一 cycle（match 本质 race）。
- **N2 — prog5 早夭**：nativeSendRequest 零 syscalls（25s run-thread trace：9176 futex + 48 write + 48 ioctl、零 socket 家族；01:35 十个 match cycles 亦零 connect）→ 在 rec 0–982 preamble 就 return（cf. snr_analysis 模擬「早夭 @0xb9」）。昨日活 → 今天新断点在 libhelper 侧。
- **N3 — game ~10–18min 重啟循环**（25661@01:31 → 32397@01:40 → 3703@01:58）：每 instance 全新 count=1 tree + bot 重跑 啟動遊戲/初始化 → 「凍在標題」的观測每轮重置。（谁发 restart：m4626 的 600s 在 mismatch 下不触发 → 候选 = management loop / m4521 schedule 分支 @4800-4804 / game 自身——未决。）

### Minimal fix candidates（按杠杆排序）

1. **Plugin 側 — re-seed / lazy-seed（最便宜、self-heal、不依赖 hook）**：cmd-101 handler（g3 VM + native response builder 0x2a07c4）在 **list count ≤ 1 时呼叫 seedNode(Director::getRunningScene())**（seedNode 已存在、已会 walk children——只差一个呼叫点）；或把 rootUpdateScene（0x2970c8）接线到 scene-change → re-seed。**这一条同时绕开 H3+H1+H2**（即使 hook 死，每次 cmd-101 都从活 scene 重建 tree）。
2. **Plugin 側 — 验证 hook 注册**：install 后检查 AKHookFunction 回传 + GOT slots（[0x653ec8]/[0x653ed8]/table slots）非 null + 记 log；失败时 fallback AKPatchMemory/vtable patch 或 poll-based seed（houdini 下 inline hook 不可靠的既有史）。
3. **Bot 側 — m4402 fallback**：dumpsys denied/空时改用非 dumpsys 焦点侦测（ActivityManager running tasks / AccessibilityService / 自身 window state）→ m4626 进 expected 分支；或 Java patch 让 m4626 无条件轮询 m3928（放宽 m4402 gate）。
4. **Bot 側 — prog5 早夭排查**：rec 0xb9 区域 records 的依赖（FVS.initialize=prog4 状态？JNI env？每个 game 重启后 initialize 需重跑？）——昨日活今日死 → 与 game 重啟循环（N3）的交互最可疑。
5. **Java 側**：parse 链（m7256/status/Gson）自昨日完好——**无需动作**，直到回应带数据（95B→650B+ 量尺复活）。

---

## 6. 重現足跡

| 檔案 | 内容 |
|---|---|
| `dbg_tree1.py` / `_out.txt` | adrp+add ref scan（typeinfo/hook API/scene strings）+ cmd-id cmp scan（0x65/0xc9/0xe1/3/9）+ bl→dlopen/dlsym scan |
| `dbg_tree2.py` / `_out.txt` | 8 region dumps：seedNode/hook-install/cmd-101×2/addChildHelper-l0/rootUpdateScene/SceneTypeMain/classifier head + protocol-key ref sites |
| `dbg_tree3.py` / `_out.txt` | 全 caller scan（16 targets × bl/b）+ tolerant adrp+add |
| `dbg_tree4.py` | bot2 strace 分析（fd 分組、connect census、135B/39B prefixes） |
| `dbg_tree5/6/7.py` / `_out.txt` | ANR trace：key threads 全 stack / 26-thread census / Thread-8/9 全文 |
| `dbg_tree8.py` | fd36 RET 值分佈 + 135B cycle 时序上下文 |
| `dbg_tree9/10/11.py` / `_out.txt` | fn-ptr qword scan + 0x403 descriptor table dump + table 引用者 scan（relocated slots） |
| `tmp/tp_state.sh`、`tp_logcat.sh`、`tp_fds.sh`、`tp_threads.sh` | ecosystem/fd/thread probes |
| `tmp/tp_strace_bot.sh` → `tmp/tp_strace_bot_out.txt` | 60s 全 process strace（01:35–01:36） |
| `tmp/tp_strace_bot2.sh` → `tmp/tp_strace_bot2_out.txt` | 30s -s 512 全 buffer strace（01:41–01:42） |
| `tmp/tp_strace_run.sh` → `tmp/tp_strace_run_out.txt` | run-thread-only 25s strace（零 socket 证据） |
| `tmp/tp_sigquit2.sh` → `tmp/tp_logcat_after.txt`、`/data/anr/trace_01` → `tmp/tp_trace_01.txt` | SIGQUIT thread dump |
| `tmp/tp_dumpsys.sh`、`tp_shell.sh` | dumpsys uid 对比（Permission Denial）+ persistent-sh 重現 |
| `tmp/tp_treeprobe2.sh`、`tp_record2.sh`、`tp_count.sh` | plugin globals / tree list / count-growth 測試 |
| `tmp/tp_strace_game.sh` | game strace（15× EPERM attach 全败——缺席记录） |

> **一句話**：凍結鏈今天有**三層断點**——bot 侧 m4402（dumpsys Permission Denial → m4626 永久 mismatch → 零 cmd-101 轮询）+ libhelper prog5（零 syscalls 早夭）叠在 plugin 侧 tree 空供给（count=1 root-only、hook 没 fire、seedNode 零參照无 re-seed）之上；H3>H1>H2>H4，最便宜的最小修 = **cmd-101 handler 在 count≤1 时 lazy-seed Director::getRunningScene()**（seedNode 已会 walk children，只差呼叫点）。
