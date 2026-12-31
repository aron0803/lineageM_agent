# m4402fix_report.md — patch #32: m4626 (㝨) mismatch-branch fall-through → unconditional m3928 poll

產出：2026-12-16 02:01–02:35（subagent `m4402fix`，emulator-5556）。
任務：lead 委派 tree_probe N1 的最小修——bot 的 m4402()（`dumpsys window | grep mFocusedApp`）以 uid 10062
跑 = Permission Denial（missing android.permission.DUMP）→ m4402 恆 null → m4626 永久 MISMATCH 分支
（log + startActivity + t0 reset 每秒）→ 其唯一出口 `goto :goto_6e`（sleep+loop）**跳過** match 分支的
C0755.m3928（cmd-101 plugin poll）→ 600s timeout 永不觸發、零 @lmv3eng traffic、log 凍在 啟動遊戲/初始化。

---

## 1. Smali context（both sources, 1-based）

### 1.1 m4626 = `ॴ/Խ.㝨()V`（`smali_out/ॴ/Խ.smali.orig` 252080–252318，`.registers 10`）

| orig line | instr | role |
|---|---|---|
| 252084–252097 | const-string ×2 → `LỔ/㫗;->Ⲩ` → `move-result-object v0` | title 解密 → v0 |
| 252100–252105 | `currentTimeMillis` → `move-result-wide v1` | **t0 = v1,v2** |
| 252108–252124 | iget ᐂ → `cmp-long` → `if-gez v3, :cond_25` | restart-cooldown gate |
| 252157–252167 | `:cond_25`/`:goto_25` → `isInterrupted` → `if-nez v3, :cond_72` | loop head / interrupt exit |
| 252171–252184 | decrypt("pgqzT5…") → `move-result-object v3` | expected = "com.gamania.lineagem" |
| 252187–252192 | `invoke-virtual {p0}, Lڙ/ᡋ;->䅮()Ljava/lang/String;` → v5 | **v5 = m4402()** |
| 252195–252203 | `equals` → `move-result v3` → `if-nez v3, :cond_58` | equal → match branch |
| 252207–252244 | decrypt → `ᑥ`(m4538 log) → decrypt → `ฝ`(m4386 startActivity) | **MISMATCH 分支** |
| 252249–252254 | `currentTimeMillis` → `move-result-wide v1` | t0 reset（每秒） |
| **252257** | **`goto :goto_6e`** | **mismatch 分支唯一出口 = 跳過 match 分支 ← pass 8 刪除線** |
| 252260–252273 | `:cond_58` → `Lcom/lineagem/botv3/plugin/Ⲩ;->㜿()L㗇/ⰼ;`(m3928) → `if-eqz v3, :cond_5f` → `goto :goto_72`(return) | **MATCH 分支 = m3928 poll** |
| 252276–252301 | `:cond_5f` → now−t0 vs 0x927c0 → `if-ltz` → `ر()`(m4505 = am force-stop game) | 600s timeout |
| 252306–252313 | `:cond_6e`/`:goto_6e` → `ⱍ(I)V`(sleep 1000) → `goto :goto_25` | 1Hz sleep + loop |

### 1.2 m4402 = `ڙ/ᡋ.䅮()Ljava/lang/String;`（`smali_out/ڙ/ᡋ.smali` 2729–2836，`.registers 5`）

`const-string "dumpsys window | grep mFocusedApp"` → `Lر/ᡋ;->Խ([String;)`（persistent sh）→
`ⰼ()` → `㷘()Z`（= m4378：exit-0/has-lines）→ `if-eqz v1, :cond_2f`（**無 line → return null**）→
else line-loop 每行跑 `㫗`（= m4396：'/' 前最近空格起的 package 子字串）→ return 最後一行結果。
Device 實測（tree_probe §1.4）：uid 10062 → "Permission Denial … missing android.permission.DUMP" →
無 line → m4402 = null 永久 → mismatch 永久。

### 1.3 呼叫鏈佐證

tree_probe §1.3 SIGQUIT ANR trace：Thread-8 = `run → m4684(䊋) → m4521(ఓ) → m4626(㝨:109) → ⱍ → Thread.sleep(1000)`
＝ run loop 在 m4626 的 1Hz trap loop 內睡，且走 mismatch 分支。m4626 的呼叫者：C0882.java:30136（m4521 state
machine）與 :3831（run loop 入口鏈）。m3928 = `C0755.㜿()` = `SocketUtils.m4273(6444, C1801(101))` =
`nativeSendRequest`（prog5，@lmv3eng AF_UNIX one-shot）→ 解析 status → 非 null 時 m4626 return（bot 前進）。

## 2. Fix choice — task option (b), fall-through variant

**Pass 8 = 刪除 252257 的 `goto :goto_6e` 一行** → mismatch 分支（log + startActivity + t0 reset 全保留）
**fall-through 進 :cond_58**（match 分支）→ 每秒 iteration 做原本全部工作 **加** poll m3928。
純 fall-through：無新 register、無新 type、label 無懸空（:goto_6e 仍被 match-branch 路徑引用）→ verifier-safe。

| 候選 | 判定 |
|---|---|
| **(b) fall-through（采用）** | 1 行刪除；strictly additive；m3928 無條件 poll ✓ |
| (b) pure if-branch flip（`const/4 v3,0x1` ⇒ 恆 :cond_58） | ✗ 殺掉 mismatch 分支的 startActivity → 600s 後 m4505 每秒 force-stop game 而无人 relaunch（force-stop storm）；且本輪實測正靠 mismatch 分支的 startActivity 把 game 拉起來（§4 game pid 18644/25222） |
| (b) "mismatch 不 reset t0"  alone | ✗ focus check 仍 gate m3928（不 poll）；且無 save/restore register 時 v1,v2 变成 String refs → garbage long → 600s 比較永不觸發 |
| (b) t0 不 reset + fall-through + v8/v9 save/restore | 可行但 3+ edits；且 600s 後 = force-stop+startActivity 每秒風暴（game 每秒被殺重啟）→ 保持 t0 reset（m4505 dormante）較稳：game lifecycle 留給 manage loop（N3） |
| (a) 修 m4402（ڙ/ᡋ.smali：ActivityManager running-processes top-pid 或 su -c dumpsys） | ✗ 第二個 smali 檔案 + Context/process-list/su  plumbing（較多 edits、新 register types）；(b) 一行胜 |

## 3. Implementation — patch_smali.py pass 8

- 定位：scope 到 `.method public 㝨()V … .end method` _range_ 內找第一條 `goto :goto_6e`；
  assert (a) 其上一條非 .line/blank 指令 = `move-result-wide v1`（t0 reset）、(b) 下方存在 `:cond_58`。
- edit = `(goto_idx, '')`（刪行）→ 進 `edits` bottom-up apply → `DONE. total edits: 32`
  （baseline 31 = 28 基礎 + 3 pass-7；+1 = pass 8）。
- _build_：`Copy-Item .orig→.smali` → `python patch_smali.py`（pass8 print @252256）→ smali assemble
  **exit 0** → `classes_patched.dex` 5,813,952 B（−2 B goto、+14 B 同輪 heartbeat-wrap catch struct）→
  `rebuild_apk.py` → APK 19,419,685 B → `jarsigner` **jar verified** → `install -r -g` Success。
  （02:19:19 teammate 改 rebuild_apk.py 加 zipalign padding 後重跑 rebuild+install：re-zip 同一 dex，+2 B；
  running app = 本 patch 的 dex。）

## 4. Device evidence（emulator-5556，1280×720@240）

### 4.1 Choreography（ball→啟動）

- Splash 卡 `rtl_loading` ×2 因：① DoT DNS hang（`android_getaddrinfofornet` fread；private_dns_mode off 解）
  ② **sendAuthSync hang**：libhelper `ppoll(fd58=TCP 196.18.172.53:14818, POLLOUT, 1s)` 迴圈——auth host
  SYN_SENT 無回應（環境半死網絡；OkHttp 443 = connection reset 同證）→ ~4.5 min 後 libhelper retry 預算耗盡才放行。
- Ball window frame 實測：stopped `[1232,172][1280,252]`（menu y=212）、running `[1232,172][1280,311]`
  （黃星 bubble 中心仍 212、暫停鍵 ~285；frame-center 241 = miss 區——**menu y 以 bubble 中心為準**）。
- `input tap 1256 212; sleep 1.0; input tap 1066 212`（單一 adb 序列）→ 02:22:25 `Toast callstack! strTip=腳本開始`
  + su grant toast + core `app_process64`（pid 12084, uid 0）拉起 ✓。

### 4.2 m4626 loop 活著 + mismatch 分支活著

- SIGQUIT trace @02:27:17：**Thread-8 (sysTid 12076) = `run → m4684 → m4521 → 㝨(SourceFile:109) → ⱍ → Thread.sleep`**
  ＝ m4626 1Hz loop（與 tree_probe ANR 同形；SourceFile:109 = loop 內 sleep 線）✓。
- Thread-8 全 syscall trace（6s）：每 cycle = `ioctl(36/38,FIONREAD)` + `write(35,"\n")` +
  `write(35,"dumpsys window | grep mFocusedApp…",155)` @1Hz ＝ m4402 dumpsys cycle（mismatch 分支活著：
  log + startActivity + dumpsys 全跑）✓；cycle 間 **零 socket/connect/send/recv/close** ＝ prog5 靜默。
- Mismatch 分支的 startActivity 實效：game 被拉起來多次（pid 18644/18666 @02:28、25222/25243 @02:30——N3 churn）。
- Thread-8 utm Δ60s = 43 ticks（per-cycle Java work 存在；單獨不決定性，佐證用）。

### 4.3 @lmv3eng connects — EXPECT 未實現（N2 擋在prog5）

| window | connects 總數 | census | lmv3eng |
|---|---|---|---|
| 40s @02:17（sendAuthSync hang 內） | 126 | fwmarkd 84 + 27042 40 + 14818 2 | **0** |
| 40s @02:28（m4626 loop 內） | 120 | fwmarkd 80 + 27042 40 | **0** |
| 25s @02:30 | 75 | fwmarkd 50 + 27042 25 | **0** |

- `/proc/net/unix` lmv3eng = NONE 全 window（game churn；listener never observed）。
- 結論：m3928 每秒被 poll（code-path proof：fall-through edge 無條件 + loop 1Hz 實證），但
  **prog5（nativeSendRequest）preamble 早夭（N2）＝ 零 socket syscalls** → connect 不發 → m3928 = null →
  @lmv3eng traffic 仍 0。N2 與 N1 獨立（tree_probe §5 fix candidate #4：rec 0xb9 依賴 / prog4 initialize 狀態）。

### 4.4 Run-log view（ball→設定→使用說明→查看運行日誌）

`edt_log_history` 全文（newest-first）＝ 4 行：

```
[02:31:14] [系統] 啟動遊戲
[02:25:57] [系統] 啟動遊戲
[02:25:57] [初始化] 完成
[02:25:55] [初始化] 正在加載遊戲數據
```

→ **無 啟動遊戲/初始化 以外的新行種**。差別：初始化序列帶本 instance 的新時間戳（02:25:55–57 =
sendAuthSync 放行後的 init；先前凍在舊 instance 的 00:59/01:xx 行）；02:31:14 啟動遊戲 = manage/mismatch 鏈的
relaunch line。m3928 回應系（prog5 活時才有的 plugin/data line）仍缺席 = N2。
截圖 `tmp/m32_s9_logview.png`；UI dump `tmp/m32_ui.xml`；log text `tmp/m32_logtext.txt`。

## 5. Verdict + next step

- **N1 fixed**：m4626 mismatch 分支不再跳過 match 分支——m3928（cmd-101）每秒被 poll（1 行刪除、verifier-safe、
  32 edits、jar verified、installed）；loop/mismatch/startActivity 全行為保留（strictly additive）。
- **@lmv3eng connects RETURN = NO**：prog5 早夭（N2）為剩餘 blocker——m3928 每 cycle 零 syscall 實證 ×3 windows。
- **Next**：prog5 preamble 排查（tree_probe fix #4：rec 0xb9 依賴鏈；FVS.initialize=prog4 狀態；game 重啟後
  initialize 是否需重跑）；或 plugin 側 lazy-seed（fix #1）——两者都在 prog5 之后/之外，不影響本修。
- 環境教訓：splash 的 rtl_loading 會吃 tap（DoT DNS hang → private_dns off）；sendAuthSync 的 libhelper
  POLLOUT 迴圈可 hang ~4.5 min（auth host 196.18.172.53:14818 SYN_SENT）；menu y 以球 bubble 中心為準（212），
  非 running-state frame center（241）。

## 6. Files

- `patch_smali.py` — pass 8（docstring item 5 + pass-8 block @434–481）。
- `smali_out/ॴ/Խ.smali` — patched（32 edits）；`.orig` untouched。
- `classes_patched.dex` / `天堂M助手+1209_cracked.apk` — rebuilt + signed + installed。
- `tmp/m32_s1_splash.png`…`tmp/m32_s9_logview.png`、`tmp/m32_trace*.txt`、`tmp/m32_threads*.txt`、
  `tmp/m32_logtext.txt`、`tmp/m32_strace*.sh`、`tmp/m32_ui.xml` — device evidence。