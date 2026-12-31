# 261230 更新 + 認證導本機 — 診斷與實作 notes（2026-12-30）

> 目標 app：**天堂M助手+（com.lineagem.botv3）**，index 1 = emulator-5556。
> 副產品線：天堂M特工(新版)（com.lineagem.pronew，ttmtg.igcps.com feed）— 本輪只作對照/備用。

## 1. 「無法更新」的根因

| 事实 | 证据 |
|---|---|
| 裝置上裝的是 **crack 簽** 的 botv3 261216 | `dumpsys package com.lineagem.botv3` versionName=261216；CERT.RSA owner = `CN=LineageM Crack, OU=Dev, O=Crack, L=Taipei`（= `lineagem-botv3-crack\天堂M助手_261216_cracked.apk`，19,418,390 B 同size） |
| 官方更新 apk 是 **原廠簽** | `linkapi.gdlmg.net/api/autodown/getversionlink?id=2` → version **261230**、download link；device cache 拉下來的 apk CERT.RSA owner = `CN=BlackDesert, OU=Pro`（2018） |
| 更新失敗 = signature mismatch | cache 裡 12/16 當天下載 **5 次**同大小 19,113,148 B 的 apk（09:54/09:57/10:00/10:01/11:54）但安裝都没成功 → crack 簽蓋不上原廠簽（或反之）→ `INSTALL_FAILED_UPDATE_INCOMPATIBLE` |
| 今天（12/30）的重試 | 點「馬上更新」→ 下載成功（19,114,812 B = 261230 vendor apk，慢但會完成）→ 安裝照樣卡 signature |

**原廠簽模彷不了**：BlackDesert 的 private key 不在手邊（搜遍 repo 只有 `crack.keystore`(lineagemcrack/crack1234) 和 `~/.android/debug.keystore`）。所以：
- cracked apk 一律用 **crack.keystore** 簽 → crack→crack 的 `adb install -r` 会过。
- in-app「馬上更新」按鈕在 crack-signed app 上**永远** signature mismatch（預期行為，不是 bug）。
- 解法 = 我們代勞：抓 vendor 新 apk → 重打 crack → 簽 → adb 推上去。

## 2. 試用認證：server 發證 + 本機快取/把關（混合）

不是純本機也不是純 server：

- **Server 發證**
  - botv3：native `com.lineagem.botv3.auth.AuthService.sendAuthSync(card, ver, devId.toUpperCase())`（libhelper 的 HTTP POST，host `196.18.172.53:14818`，SYN_SENT-dead on this device）→ 回 0 才放行；`getExpireTime()`／`getOnlineData()` 都來自 server（`p015.C0882.m4650`）。
  - pronew（fauth lib）：`POST http://ttmtg.igcps.com/index/auth/pass` → `AuthResult{status,code,endtime,remainingtimes,servertime,token,msg}`。
- **本機快取 + 本機 gate**
  - `localCardEndTime = endtime + (Utils.getTime() − servertime)`，存 SharedPreferences `"localCardEndTime"`；離線讀快取（`AuthService$2` cond_4 fallback）。
  - `isAuth()` = 本機檢查：`initialized && now < localCardEndTime && token 非空 && HEARTBEAT_TIME > heartDt`。
  - heartbeat（`AuthService$3`）週期性重送 `sendAuth` 向 server 續約。
- **試用 trigger 是本機**：`Len(ActivationCode) < threshold` → `TestAccount=1` + LogEx「免費試用30分鐘」；server 另用 json 的 `test` 欄標記試用帳號。官方口徑 = **免費試用 30 分鐘／每天 3 次**（使用說明.md §6.5）。
- **破解點** = 本機那一份：讓 `localCardEndTime`/token 成立（synthetic AuthResult）或跑 local server 回答認證 API → 不需要真的連得上市廠 server。

## 3. Local auth server（認證封包導到本機）

`out/dl/LocalAuthServer.java`（java 單檔、無依賴；`java LocalAuthServer.java [port] [mode]`）。

- **Protocol**（对照 fauth smali）：
  - `POST /index/auth/pass`：body = `data=` + base64(AES/CBC/PKCS5Padding(json, key=`2aadfff432acd556`, iv=`fcfaccbadbcaddaf`))；json = `{dev,win,card,time,signature,version,skipDev,token,password}`。
  - 回 `{"data":"<base64(AES(authResultJson, key=md5_16(time+dev), iv=aesIv))>"}`；authResultJson = `{status:0,code:200,endtime,remainingtimes,servertime,token,msg}`。
  - `md5_16(s)` = md5hex(s).substring(8,24)（MD5Helper.encrypt16）。
  - `GET /index/auth/get_version_link` → VersionModel json；其餘 path → catch-all。
  - heartbeat = 同一個 `/pass`（fauth startHeartbeat 週期重送）。
- **Modes**：`free`（endtime=now+30min、remainingtimes=3，對齊官方免費試用）／`unlimited`（endtime=now+300000000s）。
- **Wiring（botv3 native auth）**：`iptables -t nat -A OUTPUT -p tcp -d 196.18.172.53 --dport 14818 -j DNAT --to-destination 192.168.8.165:8765`（不用改 apk/native）。
  - ⚠ LDPlayer 的 **10.0.2.2 / 172.16.1.1 不通**（NAT 關係）→ 用 PC 的 LAN IP `192.168.8.165`（或 Tailscale `100.84.169.62`）。
  - ⚠ `adb reverse tcp:80 …` 在裝置上 bind :80 被拒（Permission denied）→ 別用 reverse，用 DNAT。
  - ⚠ iptables rule 重開模擬器後要重加（或加進開機腳本）。
- **Wiring（pronew/fauth，備用）**：fauth baseUrl = `http://ttmtg.igcps.com`（:80）→ 需 hosts 映射 + server 開 :80，或改 smali 的 baseUrl ciphertext 指向 `http://192.168.8.165:8765`。本輪 target=botv3，暫不做。
- **測試**：
  - PC round-trip ✓（自构 req → server 解密→簽→加密回 → 解出正確 AuthResult）。
  - 裝置→本機 ✓（curl 經 DNAT = 200；server log `[catchall]`/`[pass]`）。
  - 待验：botv3 native auth 實際送出的 path/body（bot 啟動後看 `out/dl/authsrv.log`；不吻合再改 mock）。

## 4. 261230 crack 狀態

- Vendor apk：`out/dl/botv3-update-today.apk`（= device cache 1798616145259.apk，versionName 261230，CN=BlackDesert）。
- Identity diff vs 261216 vendor：classes.dex / libhelper.so / libplugin64.bin / AndroidManifest **四個全變**（libhelper 83% bytes 不同、plugin bin 49%）→ native 層没有 carry-over 的捷徑。
- 策略：**dex 重打 36 anchors**（`patch_smali_261216.py` 重錨到 261230 的 obfuscation pool；subagent `crack261230` 進行中）+ **native 沿用 261216 已破的 libhelper v3 / sd4 plugin**（自我一致：SHA gate 檢查自己的 blob；game 仍 1.8.69 = version gate 常量不用改）+ `crack.keystore` 簽 + `adb install -r -g` + pm enable + /data/local/tmp 三檔。
- Obfuscation pool 变了：261216 的錨點檔名（`䉗/ढ.smali`、`FloatingViewService$Ṝ`、`䄨/ᝠ`…）在 261230 全不存在 → 靠 fingerprint 重映射（`jadx_smali_map2.md`）。

## 5. 環境 notes（踩過的）

- 模擬器 = **index 1**（emulator-5556）；index 0 别搞混（playbook trap #15）。
- LDPlayer 会 re-disable package → `pm enable com.lineagem.botv3`；adbd offline → `ldconsole reboot --index 1`。
- 首次啟動 choreography：更新對話框（馬上更新/稍後更新）→ 稍後更新 → btn_start 有 saved-pref gate（toast+return）→ 永遠記住/允許/存取裝置/管理通話 → 球出現 → 点球→啟動。
- 球 star tap 公式（DEPLOY.md）= `(x1−15, y0+33)` of ball frame；running-state 球中心 = dead zone。**球 body tap = 展開選單；star = 另一動作**（261230 verify 實測）。
- Game = com.gamania.lineagem **1.8.69**（version gate 常量現值）。
- **DNAT/iptables 規則跨 app 重啟存活、跨模擬器 reboot 不存活** → reboot 後重跑 `out/dl/auth-setup.ps1`。

## 6. 261230 verify 結果（2026-12-31 修正版）

- **Final apk**：`out/dl/天堂M助手_261230_cracked_sd4.apk`（19,418,433 B，md5 `C260829B`，jarsigner verified，cert = CN=LineageM Crack，versionName=261230）；已 `adb install -r -g` 到 index 1。
- **修過一個 VerifyError（昨天的 build 是坏的）**：17:27 的 build（md5 `0BCF839F`）啟動即 crash，dialog 內容 = `java.lang.VerifyError: Verifier rejected class N.綜: boolean N.綜.綜(): [0x8A] 'this' argument 'Precise Reference: java.lang.String' not instance of 'Reference: N.綜'`，呼叫鏈 `FloatingViewService.勛:179 → 刂.綜.B:74 → FloatingViewService.B:1`。
  - 根因 = 17:2x 加的 **BOTPROBE logcat 探针**（`out/smali-261230-patched/Ṋ/䋟.smali` 兩塊：L218349-218358 的 `new-instance v7, StringBuilder` + `invoke-virtual {v7,v8}, Log->i`，與 L218815-218818 的 catch 探针）把 v7/v8 蓋到該方法真正的 `this` 暫存器 → verifier 在 0x8A 拒。
  - 修法 = 拔掉兩塊探针 → 重 assemble（`classes_261230_patched.dex` 5,815,692 B）→ `rebuild_apk_261230.py` → jarsigner → 裝 = `C260829B`，啟動正常、crash 0。
- **顺帶修好**：`rebuild_apk_261230.py` 的 DST 中文檔名被 PS 5.1 的 `Set-Content -Encoding UTF8` 弄成 mojibake（`憭拙?M?拇?`）→ 已修回 `天堂M助手_261230_cracked_sd4.apk`（6 處）。
- **✓ 全鏈實測（2026-12-31 09:14-09:20，emulator-5556）**：
  - 啟動無 crash（`logcat -b crash` = 0）；更新 dialog → 稍後更新 → 球出現。
  - 球 = **黃星 + ‖**（running）；展开選單顯示 **啟動/停止 + 設定**（star tap = `(x1−15, y0+33)`）。
  - inject：zygote64(1360) `libload=3`；game 重開後 `libload_x64=3 / libAKx64=3 / libplugin64=7 / liblineage_sharedcpp=13`。
  - `@lmv3eng` socket LISTENING（inode 97195）。
  - game 自動登入 → 城鎮 → 倉庫，底部 run-log `[補給] 切換至 領取道具` = **bot 腳本實際在跑**。
- **Blocker 1（authsrv [pass]）— 定性**：gate `ⅉ()Z` 會跑 sendAuthSync（try/catch → `:Lcatch_auth` → return 1），但 native **不送外部封包**（from-birth strace：只有 `@lmv3eng` + `127.0.0.1:27042 ECONNREFUSED` + 更新 feed `172.67.163.242:443` = linkapi.gdlmg.net）→ `[pass]` 不出現 = 本機快取/短路；local server 對 botv3 = cache-miss 時的安全網，pronew/fauth 路徑仍照走。
- **其它**：m4516 restage 寫 `/data/local/tmp/libplugin64.bin` → FileNotFoundException(Permission denied) = chattr +i clobber-guard 正常（inject 仍成功）；DNAT 跨 reboot 不存活 → 重跑 `auth-setup.ps1`（LanIp 預設已更新 = 192.168.51.71）。
- 截圖：`out/dl/fix_u.png`（bot 補給執行中）、`fix_q.png`（球選單 啟動/停止+設定）、`fix_m.png`（Loading + 黃星）。
