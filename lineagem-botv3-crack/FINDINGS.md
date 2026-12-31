# FINDINGS — 當前事實與邊界（2026-10-22）

**這是一份壓縮版的事實文件。要繼續工作只讀這份就夠；細節與證據鏈在 `docs/notes/`（27 份歷史文件）與 `docs/specs/`。**

分析對象：大尾3 / AutoUI.exe（Windows, VMP）注入到天堂M 1.8.63 的 `libgstd.so`
（ELF64 AArch64，19,734,712 B，SHA-256 `c22f80ee…eebafd`），跑在 LDPlayer 9
（Android 9, x86_64 + libhoudini ARM 翻譯，root via `su`，adb `C:\LDPlayer\LDPlayer9\adb.exe`，serial `emulator-5556`）。

---

## 1. 現在能跑什麼（已實測，可直接重現）

**不用大尾，角色會自己掛機。** 下行只需要 `55/62/48/45`（握手）+ `type 6`(保存) + `type 1`(開始)：

```
py -3 -I tools/peer-8765.py --port 8765 --heartbeat 5 --seconds 3600 \
  --transcript captured-1.8.63/wire-1.8.63-live.jsonl \
  --record captured-1.8.63/wire-self.jsonl \
  --send 6:12@45 --send 1:144@58
powershell -File tools/deploy-1.8.63.ps1 -Restart
```

實測結果（`captured-1.8.63/wire-self-long.jsonl`，506 幀）：
58 分鐘不中斷、座標 X 11276 → 7936、錢 99,904,439 → 101,098,307（**+1,193,868，約 20.5k/min**）、
HP 94–100、MP 93–100。無大尾、無 Lua、無任務腳本。

三個必守的規則：
1. **對端不能關 socket** → 關了遊戲就 `Zygote: Process N exited cleanly (0)`，且 `.so` 不會重連
2. **啟動期 4–9 分鐘**（變數，不是固定值）：`type 1` 被接受後角色先站著不動，然後自行傳送，才開始走動打怪。
   在這期間關線就會得到「角色都不動」的錯誤結論（前 4 輪都死在這裡）
3. **每次重開遊戲都要重新部署**（原因見 §2）

---

## 2. 注入契約（已查實）

| 項目 | 事實 |
|---|---|
| 目標目錄 | 讀 `/data/system/android`，內容是 `/data/app/com.gamania.lineagem-<hash>/lib/arm64` |
| 兩名字契約 | `<libdir>/libncplatformsdk_base.so` ← `libgstd.so`；`<libdir>/libncplatformsdk_base2.so` ← 原版 NC SDK（5,952 B） |
| installer（`0x42B70`） | `dlopen(base2)` → `dlsym(getConfigPrivateKey)` → `remove(base)` → `rename(base2 → base)` |
| 結果 | mapping 變成 `.../libncplatformsdk_base.so (deleted)`，而**路徑上又變回原版 SDK** → 每次重開都要重部署 |
| 驗證方式 | `cat /proc/<pid>/maps` 出現 `(deleted)` 即注入成功 |

---

## 3. 8765 控制協定（已查實；跨版本穩定）

| 項目 | 事實 |
|---|---|
| 框架 | `[u32 len][u32 type]` 小端，`len` 含表頭 |
| 連線方向 | Android 主動撥出；埠與 IPv4 字串來自 extraconf `+0x00` / `+0xD8` |
| 開機應答 | 上送 `46` 之後必須恰好回 `55(32) 62(92) 48(32) 45(12)`；**缺 62 會早期 signal 4（SIGILL）** |
| heartbeat | 每 5 秒回 `type 45`，否則 `0xD6474` 的 signal-4 watchdog 會咬 |
| 金鑰 | 由 `%d-%s-%s`（計數-卡號-SN）派生 → **綁設備不綁會話**，所以重播可用 |
| 下行分派 | `0xC0CA0`，跳轉表 `0x12410C`（76 個 u32 相對偏移，索引 = type−1），預設 handler `0xC1148` |

常用下行 type：`6` 保存(12B)、`3` 停止(12B)、`1` 開始(144B)、`24` 半自動、`26` 原地打獵、`45` 心跳、`62` 啟動金鑰、`68` 子指令表（見 `docs/notes/type68-subcommand-table-2026-10-20.md`）

常用上行 type：`32/46/51/61/75` 初始、`73` 每 10 秒、`63` 每 30 秒、`2` 接受開始、`27/25/5` 模式開關回聲、`34` LM_Log 文字（144 B，builder `0xD90A8`）

---

## 4. 模式（已查實，這是之前所有誤判的根源）

模式選擇器 **`0xbe3b8(ctx, mode)`，mode 1..5**，跳轉表 `0x123C44`：

| mode | 標籤 | 進入點 |
|---|---|---|
| 1 | 啟動全自動 | `0x123ca0` |
| 2 | 啟動半自動 | `0x123cb6` |
| 3 | 開始原地打獵 | `0x123ccc` |
| 4 | noop | — |
| 5 | Lua／任務路徑 | `bl 0xd5428` on `*(0x171bd8)` |

- 選擇器在 `*(ctx+1) != 0`（已在跑）時直接返回
- 停止常式 `0xbe65c(ctx, flag)`：清 `ctx+1 / +4 / +0x18`，並上送 `27(0), 25(0), 5(0)`
- 下行 → mode 對照：`type 1` → mode = (`pkt+0x0C==0 ? 1 : 2`)；`type 24` → mode 2；`type 26` → mode 3
- **實測：只發 `type 1` 就會掛機**（run2 沒發 26 也照樣掛）。`type 26` 不是必要觸發點

---

## 5. 狀態欄位（實測，非推測）

| 語意 | 欄位 |
|---|---|
| 座標 X | `73 +0x0C` = `63 +0x20` |
| 座標 Y | `73 +0x10` = `63 +0x18` |
| 錢 | `63 +0x10` |
| HP% / MP% | `63 +0x2C` / `63 +0x30` |
| 狀態機值 | `63 +0x90`（本輪恆 38814） |
| 未证实 | `63 +0x34/+0x38`：與角色移動相關係數 **0.016**、尺度約 3 倍（32458–34126 vs X 8048–11276）→ **不是角色座標**，疑似目標／鏡頭 |
| 未证实 | `63 +0x24`：單調成長 1.41e9 → 1.66e9，像 XP 或 tick |

libgstd 全域在頁 `0x171000`；模式物件 `0x171f68`(mode1)、`0x171508`(mode2)、`0x171fb0`(mode3)、`0x171bd8`(script)；
mode3 進入條件物件 `0x171b70`（欄位 `+0x96d8/+0x96dc` live 讀到都是 0）。

---

## 6. 未解 / 未证实（不得當已知使用）

1. 上行 `type 34`（LM_Log）在我們的輪次是 **0 幀**，2026-09-22 一般掛機基準有 80 幀 → 差異原因未查（旗標 `0x13f1000+0x8c4`？）
2. `setting_cn` 的兩個模式位元組在 1.8.63 的真實位置（1.8.62 的 `8533588`/`8533692` 改 00 沒影響）
3. 啟動期為何 4–9 分鐘浮動，有沒有一条下行可以跳過它
4. `63 +0x34/+0x38`、`+0x24` 的語意
5. `daily_data`、`daily_data_2`、`switch_data`、`/mnt/shared/Misc/lord/5557.bin` 的寫入者與語意
6. 64 位元版是否改用不同的 Lua 介面表（`LM_*` 註冊清單未比對）
7. 反外掛：遊戲端有沒有掃 maps / ptrace / 完整性，未逐一驗證

---

## 7. 檔案地圖（要查細節時才開）

| 位置 | 內容 |
|---|---|
| `FINDINGS.md` | 本檔，只讀這個就能繼續工作 |
| `docs/specs/libgstd-1.8.63.md` | **輸入契約規格**（協定、模式、§4.5 掛機已打通的完整條件） |
| `docs/log.md` | 變更與驗證歷程（SDD 格式，最新在上） |
| `docs/notes/` | 27 份歷史分析（2026-09-22 ~ 10-22 的逐日調查、對照實驗、speaker notes） |
| `protocol-evidence/` | 反組譯證據：`libgstd-uplink-builders.md`（上行建包器與 1.8.62 欄位表）、`protocol-and-loader-disassembly.txt`、`launcher-rename-disassembly.txt`、`elf-dependencies.json`、`file-descriptors.json` |
| `tools/libgstd-1.8.63.asm.txt` | 1.8.63 的 flat 反組譯（`VA<TAB>insn`，VA 無前導 0）— 找 xref 用這個 |
| `captured-1.8.63/` | `.so` 本體、pcap、各輪 `wire-*.jsonl` 逐幀存檔、截圖（152 MB） |
| `crack-1.8.62/`、`extract-1.8.63/`、`game-so/`、`live-evidence/`、`lua-evidence/`、`windows-evidence/` | 更早的取样與證據 |
| `大尾3-1.0.47.01(64位元)-v1.8.63/` | 大尾自己的 Windows 安裝檔與 `log.txt` |

---

## 8. 工具索引（`tools/`）

| 工具 | 用途 |
|---|---|
| `peer-8765.py` | 自架 8765 對端：重播 transcript、`--send TYPE:LEN@DELAY` 注入、`--record` 逐幀存檔、`--heartbeat` |
| `deploy-1.8.63.ps1` | 整套注入部署（push 兩檔、`-Restart` 重開遊戲、驗證 `(deleted)` mapping 與 pid） |
| `read-so-globals.py` | 讀 live 程序記憶體；`--chain 0x171b70,0,0x96d8` 解指標鏈 |
| `pcap-to-transcript.py`、`capture-8765.ps1`、`decode_8765_pcap.py` | 抓包 → transcript |
| `disasm-text.py`、`dump-dispatch-table.py`、`elf64-scan.py`、`handler-deepdive.py` | 靜態分析 |
| `png-diff.py`、`png-ascii.py` | 純 Python 解 PNG + 逐像素差異 / ASCII 預覽（這台沒有 image encoder，`Read` 圖檔看不到） |
| `observe-android.py`、`observe-files.ps1`、`observe-windows.ps1` | 動態旁證 |
| `wait-and-pull-1.8.63.ps1` | **已損**（scalar 字串解析 bug：`$list[0]` 會拿到 `'e'`；且 grep `libgstd` 在 maps 永遠找不到） |

---

## 9. 給下一個 agent 的三分鐘指引

1. 先跑 §1 那兩行指令，拿到「能動的基準線」，再動任何東西
2. 改協定/欄位解讀前，先改 `docs/specs/libgstd-1.8.63.md`（規格先行），再改 code
3. 每輪實驗都要 `--record`，事後離線分析比 live 猜快（相關性檢驗就是這樣做出來的）
4. 判定「有沒有在掛機」只看三樣：`73 +0x0C` 座標、`63 +0x10` 錢、`63 +0x2C/+0x30` HP/MP；**不要只看 5 分鐘**
5. 要自制功能 → 看 `docs/notes/build-your-own-so-handbook-2026-10-22.md`（三條路 A/B/C、人工/AI 分工、痛點排序）
6. 新自制工作已在 `C:\Github\lineage-m-selfmade` 另開 repo
