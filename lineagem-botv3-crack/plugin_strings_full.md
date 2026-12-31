# plugin_strings_full.md — libplugin64.so 加密字串子表全量還原

- **日期**：2026-12-15；**目標檔**：`decrypted/libplugin64.so`（K2 真身 arm64 ET_DYN，7,472,064 B）
- **工具**：`dbg_pstrings1.py`（探索）、`dbg_pstrings2.py`（全量解析+解密+分類+輸出）、`pinit_cache.pkl`（1,001,815 insn 全 disasm 快取）
- **產物**：本檔 + `plugin_strings_all.txt`（349 列完整索引）+ `dbg_pstrings2.json`（機器可讀）

## 0. 10-line summary

1. **子表總數 = 349**（唯一 va）：init0=338、init1=9、init2=1、init3=1。舊 pass（6000-insn cap）只抓到 296 個唯一 va（init0=285）→ **漏 53 條**，全在 init0 函式尾端（site 0x2d3d28–0x2d4c34，表區 0x627ead–0x628862）。
2. **解密結果**：343 STR（含 UTF-8 CJK）+ 6 bin。舊 pass 把 **34 條短表/CJK 表誤標 bin**（w、r、-、\t、x、y、ID、0、00、:、.、「 , 」、「 \n\r」、18 條 CJK 字…）→ 本輪以 UTF-8/NUL-prefix 規則重新分類，**34 條 reclassify 為 STR**。
3. **C2017 快照欄位 32/32 全 present**（含 x/y — 舊 pass 標 bin 故被漏計）；**C1791 設定欄位 26/26 全 present**。無缺失。
4. **53 條新表內容**：cocos2d::ui 控件類別名（ImageView/ListView/LoadingBar/ScrollView/PageView/TabControl/RootNode）、HUD 控件 id（TextHPReduced/Text_NickName_Rank/Text_Target_Name/Fx_MiniMap_Time/Hud_AttackPad_Scan/Nd_AttackPad/Nd_QuickSlot_ChatList）、**12 張 /data/local/tmp/*.png 紋理路徑**（HP bar/btn_hold/btn_hud_target_*_normal|pressed/btn_teleport_home_*）、base64/AES 錯誤訊息（Invalid Base64 string / AES-CBC operation failed）、/dev/urandom、rootUpdateScene/SceneType、**6 組 __ndk1::function lambda typeinfo（12 條字串）**：showHPEffect / Node::addChildHelper ×3 / CSLoader::createNode ×2 → hook 目標實錘。
5. **分類**（349 表）：JSON protocol key=115；C2017 snapshot field=32；hook target typeinfo=31；C1791 config field=26；path/address=25；UI widget id=25；misc (codec/hash/key/cfg)=23；log/error/status string=21；misc (CJK/game text)=18；misc=14；UI class name (widget lookup)=13；bin/nul-term-data=6。
6. **2nd-scheme**：6 條 bin 表（splitmix 解出非文字）做 single-byte XOR(256 keys) + RC4(K2/salt/lmv3eng/seed8) sweep → 無可行替代 scheme（最長兩條 17B 表最佳僅 pr≤0.59；pr≥0.75 只出現发生在 ≤8B 短表，屬巧合）→ 判定為**金鑰/材料資料**（如 0x6288b5/0x6288c2 = seed 0x94D049BB133111EB 即 mixer-2 常數本身）而非文字表。
7. **系統性掃描**：7 個 PT_LOAD 全做 2KB chunk entropy census + 已知表覆蓋 marking；表區外未覆蓋高熵 run = seg[0] .rela.dyn 區（27,818 條 RELATIVE reloc）、seg[1]/seg[4] 碼區、seg[3] 內嵌 libAK_arm.so 區（file-off 0x640ea0/0x645ea0 = va 0x64cea0/0x651ea0）、seg[9] 尾端 0x6fc000–0x719970（runtime 資料/棧區，entropy 7.93 但 xor/rc4 無文字）→ **無第 5 條解密函式、無遺漏文字表**。
8. **adrp+add 參照掃描**：表區 351 個不同目標，349 個 = 已知表；僅 0x626ea0（×11）/0x626ec0（×2）兩個 straggler → 實測為明文資料（見 §6），非加密表。
9. **known/new**：296 條舊表（268 條舊 printable 字串，含 STR+bin body）全部重現且逐字吻合；**53 條新表 / 53 條新字串**（新表全為 STR；另 34 條舊 bin 表 reclassify 為 STR，內容同位元組、僅解讀修正）。
10. **印證**：新表紋理路徑 `btn_hud_target_*` ↔ 舊表控件 `Btn_Target_1/2/3/Guild` ↔ UI overlay 繪製；`showHPEffect` lambda ↔ `Bg/Pb/Text_Target_HP_Bar` + `useHPEffect` 設定；`/data/local/tmp/*.png` ↔ libload 展開路徑慣例 → UI overlay 管線完整閉環。

## 1. 方法

- **表解析**：`pinit_cache.pkl` 全量 disasm（1,001,815 insns，無 cap）上重跑 init0–3 四個 decryptor 的 `(adrp+add → va, mov/movk x8 → seed, subs w8,w9,#LEN + b.lo → len)` state machine；舊腳本 `tools/pinit_substr.py` 每函式只 disasm 6000 insns（0x2cdd28+0x5DC0=0x2D3D28 截止），init0 最後 53 條表的 setup code 在 0x2D3D28–0x2D4C34 → **全數漏掉**。
- **解密**：`plain[i] = enc[i] ^ (splitmix64fin(seed + i·0x9E3779B97F4A7C15) & 0xFF)`；mixer `0xBF58476D1CE4E5B9`/`0x94D049BB133111EB`；va→file off 經 7 PT_LOAD 映射。
- **STR/bin 判定**（修正版）：取首 NUL 前 body，UTF-8 可解且每字元為 ASCII printable / \t\n\r / CJK(4E00–9FFF) → STR；否則 bin。舊規則（printable>70%）漏掉 len-2 短表（'x\0'＝50%）與 CJK（byte≥0x80＝0%）。
- **2nd-scheme**：bin 表逐條試 single-byte XOR（256 keys，取 printable 率最高）+ RC4（K2 64B key / salt `!242vLyzwu-…` / `lmv3eng` / seed 小數序）。
- **掃描覆蓋**：7 PT_LOAD × 2KB chunk entropy（>7.0 = 高熵）標記已知表覆蓋率；全 cache adrp+add 目標掃描表區參照；straggler 區 raw dump + xor/rc4 sweep。

## 2. 總覽

| 項 | 值 |
|---|---|
| 唯一子表 | **349**（init0=338 / init1=9 / init2=1 / init3=1；va 0x626ee0–0x6288c2，全在 PT_LOAD[3] RW 段） |
| STR 表 | 343（ASCII + UTF-8 CJK） |
| bin 表 | 6 |
| 舊 pass known | 296 va / 268 STR 字串（pinit_substr_out.txt） |
| **新表 / 新字串** | **53 / 53** |
| reclassify（舊 bin→STR） | 34 |
| C2017 欄位 | 32/32 全 present |
| C1791 欄位 | 26/26 全 present |

### 分類計數

| 分類 | 數量 |
|---|---|
| JSON protocol key | 115 |
| C2017 snapshot field | 32 |
| hook target typeinfo | 31 |
| C1791 config field | 26 |
| path/address | 25 |
| UI widget id | 25 |
| misc (codec/hash/key/cfg) | 23 |
| log/error/status string | 21 |
| misc (CJK/game text) | 18 |
| misc | 14 |
| UI class name (widget lookup) | 13 |
| bin/nul-term-data | 6 |

## 3. 新表全列（53 條，offset index）

| # | va | file off | seed | len | 分類 | 内容 |
|---|---|---|---|---|---|---|
| 0286 | 0x627ead | 0x61bead | 0xae00aba90cc9f6cd | 10 | UI class name (widget lookup) | ImageView |
| 0287 | 0x627eb7 | 0x61beb7 | 0x836d10f244d86dc9 | 9 | UI class name (widget lookup) | ListView |
| 0288 | 0x627ec0 | 0x61bec0 | 0xbb3c22d6b74a4a2f | 11 | UI class name (widget lookup) | LoadingBar |
| 0289 | 0x627ecb | 0x61becb | 0x2b4ee83d9508498c | 11 | UI class name (widget lookup) | ScrollView |
| 0290 | 0x627ed6 | 0x61bed6 | 0xdcd625dabc0edbbc | 9 | UI class name (widget lookup) | PageView |
| 0291 | 0x627edf | 0x61bedf | 0xc6a560eea257e41b | 11 | UI class name (widget lookup) | TabControl |
| 0292 | 0x627eea | 0x61beea | 0xf76821e3ec5eae85 | 9 | UI class name (widget lookup) | RootNode |
| 0293 | 0x627ef3 | 0x61bef3 | 0x0a0ba1417222d021 | 14 | UI widget id | TextHPReduced |
| 0294 | 0x627f01 | 0x61bf01 | 0x857faabeeda6b03b | 3 | misc |  - |
| 0295 | 0x627f04 | 0x61bf04 | 0x7154d7cb2907b870 | 19 | UI widget id | Text_NickName_Rank |
| 0296 | 0x627f17 | 0x61bf17 | 0x9ab9d64725b6df0e | 16 | UI widget id | Fx_MiniMap_Time |
| 0297 | 0x627f27 | 0x61bf27 | 0xf085be1bae80d9e6 | 17 | UI widget id | Text_Target_Name |
| 0298 | 0x627f38 | 0x61bf38 | 0x6d6faebe4223238c | 30 | path/address | /data/local/tmp/bg_hp_bar.png |
| 0299 | 0x627f56 | 0x61bf56 | 0xb64c5060b5f5c208 | 35 | path/address | /data/local/tmp/texture_hp_bar.png |
| 0300 | 0x627f79 | 0x61bf79 | 0xada4ecb0b1029a64 | 6 | misc | 0 / 0 |
| 0301 | 0x627f7f | 0x61bf7f | 0x6887216434c3610f | 3 | misc | -0 |
| 0302 | 0x627f82 | 0x61bf82 | 0xcbe3bdeed93adfcf | 19 | UI widget id | Hud_AttackPad_Scan |
| 0303 | 0x627f95 | 0x61bf95 | 0xbc5a46aab86a2373 | 45 | path/address | /data/local/tmp/btn_teleport_home_normal.png |
| 0304 | 0x627fc2 | 0x61bfc2 | 0x807fd39fecda9e4b | 46 | path/address | /data/local/tmp/btn_teleport_home_pressed.png |
| 0305 | 0x627ff0 | 0x61bff0 | 0xf2f3560552ec41a5 | 13 | UI widget id | Nd_AttackPad |
| 0306 | 0x627ffd | 0x61bffd | 0x961cadb957413733 | 29 | path/address | /data/local/tmp/btn_hold.png |
| 0307 | 0x62801a | 0x61c01a | 0x95589236f3869927 | 35 | path/address | /data/local/tmp/btn_hold_cross.png |
| 0308 | 0x62803d | 0x61c03d | 0xda887bba5c85c52e | 22 | UI widget id | Nd_QuickSlot_ChatList |
| 0309 | 0x628053 | 0x61c053 | 0x7635eb1886440e0f | 44 | path/address | /data/local/tmp/btn_hud_target_1_normal.png |
| 0310 | 0x62807f | 0x61c07f | 0x61a6c62a881c00ea | 45 | path/address | /data/local/tmp/btn_hud_target_1_pressed.png |
| 0311 | 0x6280ac | 0x61c0ac | 0xc3d3527f35c6fa8f | 44 | path/address | /data/local/tmp/btn_hud_target_2_normal.png |
| 0312 | 0x6280d8 | 0x61c0d8 | 0xcc17411449fddd02 | 45 | path/address | /data/local/tmp/btn_hud_target_2_pressed.png |
| 0313 | 0x628105 | 0x61c105 | 0x1d78db2bad9aaaae | 44 | path/address | /data/local/tmp/btn_hud_target_3_normal.png |
| 0314 | 0x628131 | 0x61c131 | 0x8ef6112866ae8a75 | 45 | path/address | /data/local/tmp/btn_hud_target_3_pressed.png |
| 0315 | 0x62815e | 0x61c15e | 0x0cff09bceb0c6c53 | 48 | path/address | /data/local/tmp/btn_hud_target_guild_normal.png |
| 0316 | 0x62818e | 0x61c18e | 0x20ac9c6fb8318692 | 49 | path/address | /data/local/tmp/btn_hud_target_guild_pressed.png |
| 0317 | 0x6281bf | 0x61c1bf | 0xa47373bfc1be56c3 | 47 | path/address | /data/local/tmp/btn_hud_target_lock_normal.png |
| 0318 | 0x6281ee | 0x61c1ee | 0xc8166d0ebef9385e | 48 | path/address | /data/local/tmp/btn_hud_target_lock_pressed.png |
| 0319 | 0x62821e | 0x61c21e | 0x10fd9dc39bb49d2d | 16 | misc | rootUpdateScene |
| 0320 | 0x62822e | 0x61c22e | 0xa7c5a031b35decdd | 10 | misc | SceneType |
| 0321 | 0x628238 | 0x61c238 | 0x57ee094317cefaa7 | 3 | misc | TW |
| 0322 | 0x62823b | 0x61c23b | 0x66bae804811bca8f | 22 | log/error/status string | Invalid Base64 string |
| 0323 | 0x628251 | 0x61c251 | 0x00be0e3e39888fce | 25 | log/error/status string | AES-CBC operation failed |
| 0324 | 0x62826a | 0x61c26a | 0xbdfff169d3ac532f | 13 | path/address | /dev/urandom |
| 0325 | 0x628277 | 0x61c277 | 0xcba2feaeb63128b0 | 13 | misc (codec/hash/key/cfg) | basic_string |
| 0326 | 0x628284 | 0x61c284 | 0xca5db6e1ed7cc0be | 7 | misc (codec/hash/key/cfg) | vector |
| 0327 | 0x62828b | 0x61c28b | 0x1ee42d4ba917e328 | 80 | hook target typeinfo | NSt6__ndk110__function6__funcIZ12showHPEffectPviiE3$_0NS_9allocatorIS3_EEFvvEEE |
| 0328 | 0x6282db | 0x61c2db | 0x1800c1ce8a35e10a | 25 | hook target typeinfo | Z12showHPEffectPviiE3$_0 |
| 0329 | 0x6282f4 | 0x61c2f4 | 0xf4ecd46007a6d91c | 153 | hook target typeinfo | NSt6__ndk110__function6__funcIZ27cocos2d_Node_addChildHelperPvS2_iiRKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEbE3$_0NS6_ISB_EEFvS2_iEEE |
| 0330 | 0x62838d | 0x61c38d | 0x955b20909ac97b2e | 112 | hook target typeinfo | Z27cocos2d_Node_addChildHelperPvS_iiRKNSt6__ndk112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbE3$_0 |
| 0331 | 0x6283fd | 0x61c3fd | 0x47809b03d519f22d | 153 | hook target typeinfo | NSt6__ndk110__function6__funcIZ27cocos2d_Node_addChildHelperPvS2_iiRKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEbE3$_1NS6_ISB_EEFvS2_iEEE |
| 0332 | 0x628496 | 0x61c496 | 0x4ed2380901d6818b | 112 | hook target typeinfo | Z27cocos2d_Node_addChildHelperPvS_iiRKNSt6__ndk112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbE3$_1 |
| 0333 | 0x628506 | 0x61c506 | 0x1ea8ca43416d3715 | 153 | hook target typeinfo | NSt6__ndk110__function6__funcIZ27cocos2d_Node_addChildHelperPvS2_iiRKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEbE3$_2NS6_ISB_EEFvS2_iEEE |
| 0334 | 0x62859f | 0x61c59f | 0xd92d09764c6b862b | 112 | hook target typeinfo | Z27cocos2d_Node_addChildHelperPvS_iiRKNSt6__ndk112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbE3$_2 |
| 0335 | 0x62860f | 0x61c60f | 0xf66a0d74791af95b | 167 | hook target typeinfo | NSt6__ndk110__function6__funcIZ27cocos2d_CSLoader_createNodePvRNS_8functionIFvS2_RNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEESD_E3$_0NS7_ISE_EESB_EE |
| 0336 | 0x6286b6 | 0x61c6b6 | 0x4362b479648b35b3 | 131 | hook target typeinfo | Z27cocos2d_CSLoader_createNodePvRNSt6__ndk18functionIFvS_RNS0_12basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEEEESB_E3$_0 |
| 0337 | 0x628739 | 0x61c739 | 0x526dafda2f67244a | 167 | hook target typeinfo | NSt6__ndk110__function6__funcIZ27cocos2d_CSLoader_createNodePvRNS_8functionIFvS2_RNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEEEESD_E3$_1NS7_ISE_EESB_EE |
| 0338 | 0x6287e0 | 0x61c7e0 | 0x1ef201e3ea395d26 | 131 | hook target typeinfo | Z27cocos2d_CSLoader_createNodePvRNSt6__ndk18functionIFvS_RNS0_12basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEEEESB_E3$_1 |

## 4. Reclassified（舊 bin → 本輪 STR）

| va | len | 舊標記 | 新文本 |
|---|---|---|---|
| 0x62729f | 2 | bin | 'w' |
| 0x6272ce | 2 | bin | 'r' |
| 0x6272d0 | 2 | bin | '-' |
| 0x6272d2 | 3 | bin | '\t ' |
| 0x6275b7 | 2 | bin | 'x' |
| 0x6275b9 | 2 | bin | 'y' |
| 0x627a2f | 3 | bin | 'ID' |
| 0x627bd8 | 13 | bin | '秘密箱子' |
| 0x627be5 | 19 | bin | '阿魯巴的寶箱' |
| 0x627bf8 | 13 | bin | '寶物箱子' |
| 0x627c05 | 19 | bin | '隊員的火藥桶' |
| 0x627c18 | 22 | bin | '被遺忘的不死鳥' |
| 0x627c2e | 22 | bin | '受詛咒的殭屍王' |
| 0x627c44 | 25 | bin | '咒術師努喬爾爾斯' |
| 0x627c5d | 22 | bin | '黑暗的伊弗利特' |
| 0x627c73 | 16 | bin | '高崙守護者' |
| 0x627c83 | 10 | bin | '真冰魔' |
| 0x627c8d | 13 | bin | '黃金騎士' |
| 0x627c9a | 25 | bin | '被遺忘的冰之女王' |
| 0x627cb3 | 25 | bin | '被遺忘的巴拉卡斯' |
| 0x627ccc | 10 | bin | '巴風特' |
| 0x627cd6 | 7 | bin | '冰魔' |
| 0x627cdd | 13 | bin | '巨蟻女皇' |
| 0x627d29 | 2 | bin | '0' |
| 0x627d2b | 3 | bin | '00' |
| 0x627d2e | 2 | bin | ':' |
| 0x627d30 | 2 | bin | '.' |
| 0x627e32 | 10 | bin | '聖結界' |
| 0x627e3c | 13 | bin | '神聖保護' |
| 0x627e71 | 3 | bin | ', ' |
| 0x628891 | 2 | bin | 'r' |
| 0x628893 | 2 | bin | '-' |
| 0x628895 | 3 | bin | '\t ' |
| 0x62889d | 4 | bin | ' \n\r' |

## 5. bin 表 × 2nd-scheme（XOR/RC4 sweep 結果）

6 條 bin 表：splitmix 解密本身正確（seed/len 來自 decryptor 碼），但內容非文字。XOR(256)+RC4(4 keys) 全 sweep 無可行替代 → 判定為金鑰/材料（非遺漏 scheme）。

| va | len | splitmix 輸出 | 最佳 2nd-scheme | 判定 |
|---|---|---|---|---|
| 0x627844 | 2 | ff00 | xor 0xc0 pr=1.00 | NUL 結尾材料 |
| 0x627896 | 17 | 70ebf7b905b0b2d55fea01222b6c46d100 | RC4(salt) pr=0.47 | NUL 結尾材料 |
| 0x6278a7 | 17 | 72ce5e444aa20939d34acab75f8797fb00 | xor 0x41 pr=0.59 | NUL 結尾材料 |
| 0x6278c0 | 8 | eeeeeee11deeee00 | RC4(K2) pr=0.75 | NUL 結尾材料 |
| 0x6288b5 | 13 | 080c0a51caf7ade2ab99464f3d | xor 0xa0 pr=0.54 | mixer-2 常數本身當 seed |
| 0x6288c2 | 8 | 9559f9c137c23793 | xor 0x20 pr=0.75 | mixer-2 常數本身當 seed |

## 6. Straggler 區 + segment census

| 區 | len | raw entropy | raw printable | 最佳 XOR | RC4(K2) | 判定 |
|---|---|---|---|---|---|---|
| 0x626ea0 | 64 | 0.116 | 0.00 | 0x20 pr=0.98 | pr=0.41 | 0x00 padding + 少量 data（segment 開頭，非加密表；entropy 0.116） |
| 0x626ec0 | 32 | -0.000 | 0.00 | 0x20 pr=1.00 | pr=0.44 | 全 0x00 padding |
| 0x6fc000 | 8192 | 7.924 | 0.36 | 0x65 pr=0.41 | pr=0.37 | seg[9] 尾端 runtime 資料/棧區（entropy 7.93，xor/rc4 無文字改進） |
| 0x718000 | 6512 | 7.929 | 0.37 | 0x45 pr=0.40 | pr=0.38 | seg[9] 尾端（同上） |

### 7 PT_LOAD entropy census（2KB chunk，>7.0 且表覆蓋<50% = 未覆蓋高熵 run）

| seg | va | filesz | 未覆蓋高熵 chunk | 代表 run（file off） | 判讀 |
|---|---|---|---|---|---|
| [0] | 0x0 | 2601204 | 381 | 0xe5000-0x10a000, 0x10d800-0x18e000, 0x18e800-0x19b800 | .rela.dyn reloc 表（27,818 RELATIVE）+ 碼/rodata |
| [1] | 0x27f100 | 3333040 | 26 | 0x281100-0x285900, 0x293900-0x299100, 0x2aa900-0x2ab900 | 主 .text 碼區 |
| [2] | 0x5b0cb0 | 467432 | 0 | — | .data/.got（含 server 區） |
| [3] | 0x626ea0 | 183272 | 6 | 0x640ea0-0x6436a0, 0x645ea0-0x6466a0 | **字串表區 0x626ee0–0x6288c2 + 內嵌 libAK_arm.so**（run=libAK 碼區） |
| [4] | 0x65c000 | 776560 | 60 | 0x6ec000-0x709970 | seg[9] service/accept 熱區 + 尾端資料 |
| [5] | 0x71c000 | 1960 | 0 | — | trampoline |
| [6] | 0x720000 | 672 | 0 | — | phdr/.bss |

## 7. C2017 / C1791 cross-check（plugin_analysis.md §3.2/3.3）

- **C2017（cmd-201 全量快照）32 欄位**：全 present ✓。x/y 兩欄舊 pass 標 bin（'x\0'/'y\0'＝50% printable）→ 本輪修正計入。
- **C1791（full config 26 欄位）**：全 present ✓。
- 附帶：C2011{isReady,recvTimer,scheduleUpdateTimer}、C2014{activated}、C2012{message,status}、C2013{useInventorySlot,maxInventorySlot} 等 envelope 欄位亦全 present。

## 8. 完整清單

見 `plugin_strings_all.txt`（349 列：idx | va | fileoff | seed | len | kind | class | text）。
