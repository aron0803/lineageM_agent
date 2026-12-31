# libhelper.so 原生认证层分析（native-auth2）

> 目标：`native\lib_x86_64_libhelper.so`（9,159,616 B，stripped）。
> 工具：capstone 5.0.7 反汇编 + 自写 x86-64 模拟器（`tools\emu17x86.py`）+ 31 个 VM 程序解码（`tools\programs_decoded.json`）。
> 配套文件：`decoded_native_strings.txt`（编码方案 + 偏移 + 值）、`tools\jni_onload_full.txt`（JNI_OnLoad 全区 3477 B 反汇编）、`tools\prog0_allrecs.txt`（prog0 全部 763 条记录）、`tools\vm_handlers.txt`（VM 处理器反汇编）。

---

## 0. 摘要（TL;DR）

1. **libhelper.so 是一个自带 VM 的二进制**：核心是一个 4.6 MB 的 RX "VM" 段（0x438000..），内含解释器（0x438000）和 31 个"程序"。程序表叫 **VVMPIBT3**（TBL @ 0x8b8000，31 项），每个程序 = 一段 56 字节/条的**编码记录流**（pool），由通用解释器执行。
2. **每个 Java native = 一个 VM 程序**：Java 侧 12 个 native（`loadLibrary("helper")`）对应 12 个程序；JNI_OnLoad 本身也是程序（prog0，pool 0x6f71f8，763 条记录）。调用链：JNINativeMethod.fn → **x86 wrapper**（RX2 段，`jmp thunk`）→ **thunk**（RX 段：0x1E000 栈探测 + 0x201a8 字节帧保存全部 GP/XMM 寄存器 + 装填 rdi=帧, rsi=pool, edx=nrec, ecx=0, r8=t1, r9=t2）→ `call 0x438000`（解释器）→ `jmp` 续段。
3. **记录编码**：`plain[p] = enc[p] ^ ((K2*(i*56+p) + K1) & 0xff)`（K1/K2 每程序不同，存于 pool-8/pool-7），首字节再经 256 字节 **kw 替换窗**（pool-0x108）映射成操作码。记录字段：A@4 / B@0x14 / C@0x24（各 16 B：type|width、reg|idx、imm/ptr/disp），F0@0x34（CALL 槽号 / JMP 目标）。
4. **JNI_OnLoad（prog0）**：GetEnv → 5×(FindClass + 填 JNINativeMethod 数组 + RegisterNatives)，n = **1,2,1,6,2 = 12 个方法**（与 Java 侧 12 个 native 精确吻合），注册顺序 = MainActivity、FloatingViewService、SocketUtils、AuthService、Verify；最后调 0x1db990（JNI 函数表缓存 init-once）与 0x142170（哈希分发），返回 **0x10006 = JNI_VERSION_1_6**。
5. **类名以编码块存放**：5 个类名块在 RW2 段 0x3f4e7a..0x3f4f39，大小 32/47/36/36/40 = 5 个类名 +NUL 精确吻合（`com/lineagem/botv3/MainActivity` 等）。FindClass 收到的就是这些块指针（模拟器中 rsi=0x3f4e7a 等）。块的编码密钥流**无简单结构**（非单字节/滚动 XOR/已知密钥 RC4），由 VM 记录在运行时解码。
6. **VM 基址来自段表**：RW1 基 0x3c6780、RW2 基 0x3f4c80 存于 TBL 段内 0x8b9a00 的段描述表；记录里没有 RW2 立即数——名字指针 = 段基址寄存器 + 小偏移（如 RW2+0x1fa = 0x3f4e7a），数组 = RW1+0x10 = 0x3c6790。
7. **分发靠哈希**：VM 内有 64 位混合器（`imul 0x9e3779b97f4a7c15` + `rol 21` + `xor`，0x43a37c）和逐字符哈希循环（`[ptr+1]` → Aa8 合并 → `&0x1f` → `+2` → CMP）；记录里的大量 magic 常数（0xe675c9eb、0x635e24e4、0x10006…）是**状态机标签/哈希阈值**，0x142170 是按 32 位哈希值二分发散的函数。
8. **heartbeat/状态查询**：prog 0x85de18（56 记录）= mutex 守护的布尔状态检查：`pthread_mutex_lock(state+0x150)` → 读 state+0x260/0x218/0x220/0x180/0x178 → 调 0x145070（时间/状态取值）×2 → 比较 → `pthread_mutex_unlock` → 哈希 → **两个 EXIT（0x1cdb0a / 0x1cdb2a）= true/false 两条返回路径**。4 个小 getter 程序（0x7c9958/0x7c9c58 = int getter，0x7c9f58/0x7ca370 = 字符串 getter，经 0x359780 strlen+复制）。
9. **HTTP/curl**：libcurl 7.51.0 静态链接（`CLIENT libcurl 7.51.0` @0x6ead0 等）；URL 组装格式串 `%s://%s%s%s:%hu%s%s%s` @0x5c7b5。6 个大程序（1917–3764 记录）调用 0x13xxxx/0x14xxxx 哈希分发+结构构造器族、0x36xxxx/0x38xxxx 引用计数对象族（0x38d8f0 = `lock xadd [rdi+8],-1` 引用计数释放 + vtable 派发）、strcmp/strlen/memchr/memcmp/free。
10. **试用码 2002/2015/2005/2020/2008 不是记录立即数**（全 31 程序扫描只命中 7/10/24/30）——它们来自服务器响应（sendAuthSync 解析 JSON）或编码字符串；本地状态机用标签常数流转。`CMP imm=0xa`（10）遍布各程序 = 状态码/成功值检查或循环上界。

---

## 1. ELF 布局与 VM 数据结构

### 1.1 段（phdr）
| # | 类型 | file off | vaddr | filesz | memsz | 内容 |
|---|------|----------|-------|--------|-------|------|
| PH01 | R | 0 | 0 | 0x10ce2c | 同 | ELF 头、.dynstr、libcurl/OpenSSL/zlib 字符串 |
| PH02 | R+X | 0x10ce40 | 0x110e40 | 0x2b1920 | 同 | "REALCODE"：JNI_OnLoad、wrapper、PLT、0x13xxxx/0x3xxxxx 助手 |
| PH03 | RW | 0x3be780 | 0x3c6780 | 0x2a4d8 | 0x2a880 | "RW1"：JNINativeMethod 数组（0x3c6790/0x3c67b0/0x3c67e0/0x3c6800/0x3c6890，文件内全零，运行时填） |
| PH04 | RW | 0x3e8c80 | 0x3f4c80 | 0x3e0f8 | 0x431e0 | "RW2"：编码名字块 + 高熵噪声池 |
| PH05 | D | 0x3e7810 | — | — | — | .dynamic |
| PH09 | R+X | 0x428000 | 0x438000 | 0x47e7a8 | 同 | "VM" 段：解释器 + 31 程序 pool + kw 窗 + t1/t2 表 |
| PH10 | R+X | 0x8a8000 | 0x8b8000 | 0x1ba8 | 同 | "TBL"：VVMPIBT3 程序表 + 段描述表 |
| PH11 | RW | 0x8bc000 | — | — | — | 小块 RW |

### 1.2 全局 VM 头（0x6f70a0，"VVMPIBT1"）
解释器 init（0x438060）校验此头（magic `VVMPIBT1` + ELF magic）。72 字节：
```
0x6f70a0: "VVMPIBT1"            magic
0x6f70a8: 0x8b8000              → TBL（程序表）
0x6f70b0: 3                     版本
0x6f70b8: 0x8bd000              → 数据段指针
0x6f70c0: 0x8bc000              → 数据段指针
0x6f70c8: 32 B 摘要             0x1b5cd21c4dac5167 / 0x5f7caa02561cddca / 0x4a632d6342c0c10 / 0x87ae2e857e8262e9
```
仅 prog0 的 pool-0x158 处有此 magic（其余 30 个程序该处为噪声）——是**单个全局头**，恰好紧邻 prog0 pool。

### 1.3 段描述表（TBL 段内 0x8b9a00）
```
0x8b9a00: { 0x3c6780, 0x2a4d8, 0x2a880, 0x4000, 0x600000001 }   RW1: vaddr/filesz/memsz/align/type
0x8b9a28: { 0x3e8c80, 0x3f4c80, 0x3f4c80, 0x3e0f8, 0x431e0, 0x4000, 0x600000002 }  RW2: fileoff/vaddr×2/filesz/memsz/align/type
```
VM 由此取段基址：RW1=0x3c6780（数组基）、RW2=0x3f4c80（名字块基）。**记录中无 RW2 立即数**——名字/数组指针 = 段基址寄存器 + 小偏移。

### 1.4 程序表 TBL（0x8b8000，"VVMPIBT3"）
+0x48 = nprog = 31；+0x50 起每项 64 B：`{pool(8), size=nrec*56(8), X(8), Y(8), key32(32)}`。
Y → 每程序元数据块：`{x86 wrapper 地址, wrapper 大小, thunk 地址, ?, kw 窗(=pool-0x108), ?, t1 表}`。
31 个程序（pool / nrec / K1 / K2）：
```
0x6f71f8/763/0x78/0xbb  ← JNI_OnLoad (prog0)     0x7c9958/9    0x7c9c58/9     ← int getter×2
0x7019e8/2985/0xf5/0x4b 0x7c9f58/14   0x7ca370/14              ← 字符串 getter×2
0x72b808/2469/0x7e/0xf9  0x7ca788/236  0x7cdc30/209  0x7d0af0/220  0x7d3c18/479
0x74d528/3764/0xff/0x3b  0x7da5e8/254  0x7dde80/264  0x7e1948/306  0x7e5d40/1272
0x780d90/3235/0xc8/0x9   0x7f7488/3559 0x828018/138  0x829f50/218  0x82d008/1917
0x847468/674   0x8508e0/970  0x85de18/56 ← mutex 布尔检查   0x85eb60/190
0x8615f8/383   0x866ac8/694  0x8703a0/729
```

### 1.5 每程序布局（相对 pool P）
```
P-0x158        : (仅 prog0) VVMPIBT1 全局头
P-0x108..P-0x8 : 256 B kw 操作码替换窗（每程序一份）
P-0x8 / P-0x7  : K1 / K2（滚动 XOR 密钥，每程序一份）
P..P+nrec*56   : 编码记录流
```

---

## 2. VM 架构（VVMPIBT3）

### 2.1 调用链
```
JNINativeMethod.fn ─→ x86 wrapper (RX2, ~0x20-0x120 B)  = `jmp <thunk>`
thunk (RX 段)      = endbr64
                      + 栈探测 ~30×(lea rsp,[rsp-0x1000]; mov byte[rsp],0)  ≈ 0x1E000 (120 KB)
                      + 帧建立: lea rsp,[rsp-0x1a8]; 保存 rax,rcx,rdx,rbx,rbp,rsi,rdi,r8..r15,
                                xmm0..xmm15 (movdqu), rflags (pushfq/pop) 到 0x201a8 B 帧
                      + [rsp+0x20]=帧顶, [rsp+0x90]=帧顶, [rsp+0x98]=帧顶-0x20000, [rsp+0x88]=0
                      + rdi=帧, rsi=pool, edx=nrec, ecx=0, r8=t1, r9=t2
                      + call 0x438000 (解释器)
                      + jmp <续段>   (prog0: 0x442ed0)
```
prog0 thunk = 0x43c7c4；prog8 thunk = 0x608745（同构，rsi=0x7c9958, edx=9, r8=0x89bb80）。31 个 wrapper 全部验证为 jmp 蹦床。

### 2.2 解释器（0x438000）
- prologue：保存参数；r14=r8(t1)，r15d=ecx，r12d=edx(nrec)，r13=rsi(pool)，rbx=rdi(帧)；`imul rdx,rax,0x38`（nrec×56）。
- init @ 0x438060：校验 0x6f70a0 头 magic + ELF magic（模拟器中 patch 成 `ret` 跳过）。
- 主循环 @ 0x4389a0；记录分发 @ **0x438df0**（r9d=操作码，ebx=记录号）；字段装载器 @ **0x43bf30**（edx = rec*56+4/+0x14/+0x24）；操作数解析器 @ **0x43c0c0**；VM 调用蹦床 @ **0x43c5e4**（rsi=函数指针）。
- 约 80 个处理器（OPMAP @ `tools\probe189_trace.py`）：A8e(0x8e)@0x43a333、STORE(0xf9)@0x439a55、CALL(0xa0)@0x43b576、binop(0xe8/0xf1/0xd2/0x7f)@0x43950d、JMP(0x68)@0x439321、LOOP(0x61)@0x438a64、CJMP(0x66)@0x43a77c 等。BOLT 重排，线性可读性差。

### 2.3 记录编码与字段
```
plain[p] = enc[p] ^ ((K2*(i*56 + p) + K1) & 0xff)      # i=记录号, p=0..55
op = kw[plain[0]]                                      # kw = 256 B 替换窗 @ pool-0x108
byte0   = 操作码（经 kw）
A @ 4  : q0 = type | (width<<32)   q1 = reg | (idx<<32)   q3 = imm/ptr/disp
B @ 0x14, C @ 0x24 : 同构
F0 @ 0x34 : CALL 槽号 / JMP 目标记录号
```
type：1=regref，2=imm，3=[reg+disp] 内存，4=nil，5=绝对指针。

### 2.4 语义（栈式 VM）
- **A8e**：求值操作数 → push 到 VM 栈（`[r15+0x20]`，栈底 `[r15+0x98]`）。
- **STORE**：pop → 写入目的寄存器/内存（t1=寄存器，t3=[reg+disp]）。
- **binop**（bd/bf/aa/cf/7f/54/f1/7e…）：弹两个操作数运算。
- **CMP/CJMP/JMP/LOOP**：控制流（JMP/CJMP 的 F0 = 目标记录号）。
- **CALL（0xa0）**：F0=槽号；解析函数（env JNI 函数或静态助手）；A/B=实参；调用后从 **t1[F0-1]** 续段执行。
- **EXIT（0x56/0xe4）**：返回；A 指针 = wrapper+size = x86 返回地址。
- **A9e**：寄存器恢复（epilogue）。

### 2.5 哈希混合器与状态机
- 混合器 @ 0x43a37c：`mov eax,esi; movabs rcx,0x9e3779b97f4a7c15; imul rax,rcx; add rax,r14; rol rax,0x15; xor rcx,rax` —— 黄金比例常数 + rol 21 + xor（xxHash/splitmix 风格）。
- 逐字符哈希循环（prog0 recs 13-19/29-35/420-428/460-468…）：`r1=[r2+1]`（取字节）→ Aa8 合并 → `&0x1f` → `+2` → CMP。
- 记录内 magic 常数 = **状态机标签**：`STORE [r5-0x2c]/[r5-0x30]/r0 = <tag>` + `JMP` 跳转，构成每类一簇的状态机。已知标签：0xdddde4d4、0xfd80125、0x635e24e4、0x10006（=JNI_VERSION_1_6！）、0xe326f08f、0x80740ba1、0xd98b3956、0xcf655824、0x9dfbad86、0x8a18f36d、0xf1c650bc、0x9bc88b7b 等。
- **0x142170**（prog0 F0=18/21）= 按 32 位值二分发散的函数：`cmp eax,0xeb1b518a; jle…; cmp eax,0x211a028a; jle…; cmp eax,0x532816a9; jg…; cmp eax,0x3e158f6e; jle…; cmp eax,0x3e158f6f; je…; cmp eax,0x4734c2f0…`。prog0 调它之后 `STORE [r5-0x30] = 0x10006`（JNI_OnLoad 返回值）。

### 2.6 续段（t1）与相位分发
- t1 表（prog0 @ 0x87a740）= 32 个续段地址（0x11fb68..0x12068f，落在 JNI_OnLoad 的 3477 B 内），每个 = `jmp 0x43cXXX`（RX 段内 cluster 蹦床）。即**每个 CALL 槽有自己的续段蹦床**，调用后回到特定 cluster。
- t2 表（@ 0x87a850）= 自 0x11f950 起的稠密字节偏移图（指令偏移）。
- 解释器返回 eax = 相位码（0..0x14+）；thunk 续段 @ 0x442ed0 = `test eax,eax; je 0x443003; cmp eax,1; je 0x4430e2; …` 跳跃表。0x443003 = 帧恢复（还原 xmm/GP，`mov rsp,[r11+0x20]`）→ jmp 0x4430e2（下一相位）。

---

## 3. JNI_OnLoad 全解析

### 3.1 静态结构
- `JNI_OnLoad` @ vaddr 0x11f950，size 3477（0xd95），dynsym 唯一定义符号。首指令 `jmp 0x43c7c4`（prog0 thunk）。
- 全区 3477 B 反汇编 → `tools\jni_onload_full.txt`。
- 内含 32 个续段蹦床（t1，0x11fb68..0x12068f，各 `jmp 0x43cXXX`）+ cluster x86 桩。

### 3.2 prog0 状态机（763 记录，33 个 CALL 槽 F0=1..32）
CALL 槽 → 运行时函数（p215 模拟 + 记录字段）：
| F0 | A 操作数 | 解析为 |
|----|----------|--------|
| 9 | [r0+0x30] | GetEnv（iface 槽 0x30） |
| 13,7,22,10 | [r0+0x30] | FindClass |
| 19,25,14,30,26,16 | [r0+0x6b8] | RegisterNatives |
| 20,3 | ptr 0x1db990 | init-once（缓存 JNI 函数表指针，调 0x20f590，返回 2） |
| 18,21 | ptr 0x142170 | 哈希分发 → 之后存 0x10006（JNI_VERSION_1_6） |
| 2,6,15,17,31,32 | ptr 0x3bba80 | free 蹦床（→ 0x3c1800 = PLT idx5） |
| 1,4,5,8,11,12,23,24,27,28,29 | [r0+0x30]/[r0+0x6b8] | 其余 env 调用 |

执行序（模拟器）：GetEnv → (FindClass, RegN)×5 → 0x1db990 → 崩溃于 0xb9（NULL 函数指针调用，模拟截断；真机继续）。记录间通过 JMP 在 cluster 间跳转（rec 415→660、431→39、445→614、457→43、485→697、510→614…）。

### 3.3 注册结果（模拟器实证）
5×FindClass（rsi = 0x3f4e7a/0x3f4e9a/0x3f4ec9/0x3f4eed/0x3f4f11）+ 5×RegisterNatives（arr = 0x3c6790/0x3c67b0/0x3c67e0/0x3c6800/0x3c6890，n = **1,2,1,6,2**）。类名块大小 32/47/36/36/40 = 类名+NUL 精确吻合：
```
0x3f4e7a (32B) com/lineagem/botv3/MainActivity            n=1  → launch
0x3f4e9a (47B) com/lineagem/botv3/service/FloatingViewService  n=2 → heartbeat, initialize
0x3f4ec9 (36B) com/lineagem/botv3/util/SocketUtils        n=1  → nativeSendRequest
0x3f4eed (36B) com/lineagem/botv3/auth/AuthService        n=6  → sendAuthSync, getErrorCode,
                                                                    getExpireTime, getOnlineData,
                                                                    isAuth, stopHeartbeat
0x3f4f11 (40B) com/lineagem/botv3/verification/Verify     n=2  → getBackup, postBackup
```
（Verify 包路径经 jadx-out 核实：`com\lineagem\botv3\verification\Verify.java`。）

---

## 4. 类名/方法名构造

- **类名块**：RW2 0x3f4e7a..0x3f4f39，5 个连续编码块（高熵，nz=0）。FindClass 直接收块指针。
- **编码方案**：块→明文的密钥流**无简单结构**——已排除：单字节 XOR(256)、滚动 (K2·i+K1) 全 256×256、kw 窗替换（全 31 程序）、TBL key32 单向/反向 XOR、ADD/SUB 滚动、RC4(asset 64B key / TBL keys)、LCG、已知明文密钥搜索（block0 ⊕ "com/lineagem/botv3/MainActivity\0" 的密钥无算术结构且不在文件中）。结论：**由 VM 记录在运行时解码**（逐字符循环 + 段基址寄存器），RW2 块是编码源。
- **指针来源**：段基址寄存器（RW1=0x3c6780 / RW2=0x3f4c80，来自 0x8b9a00 段表）+ 小偏移。名字块 = RW2+0x1fa；数组 = RW1+0x10。记录中无 RW2 立即数（probe245 证实）。
- **方法名/签名串**：不在 5 个类名块内；应在 RW2 其它编码块或记录 w=1 字节流中（未定位——见 §10）。JNINativeMethod 数组（0x3c6790..）文件内全零，运行时由 VM 填 {name_ptr, sig_ptr, fn_ptr}；fn_ptr = 各程序 wrapper 地址。
- **arm64 版**（lib_arm64-v8a_libhelper.so，5.8 MB）同样无明文名字——同一编码方案。

---

## 5. 12 个注册方法 ↔ 程序映射

| 类 | 方法 | 签名 | 候选程序 | 证据 |
|----|------|------|----------|------|
| MainActivity | launch | (Landroid/content/Context;)Z | （中等程序，未锁定） | n=1 |
| FloatingViewService | heartbeat | (Landroid/content/Context;)Z | **0x85de18**（56 rec，mutex 布尔检查，双 EXIT） | mutex+双返回 |
| FloatingViewService | initialize | (Landroid/content/Context;)Z | （中等程序，未锁定） | n=2 之二 |
| SocketUtils | nativeSendRequest | (Ljava/lang/String;)Ljava/lang/String; | 0x72a7e8（69 rec：syscall+snprintf×2，socket I/O） | syscall/snprintf |
| AuthService | sendAuthSync | (String,String,String;)I | 大程序之一（HTTP POST，0x13xxxx curl 族） | n=6 之一 |
| AuthService | getErrorCode | ()I | 0x7c9958 或 0x7c9c58（9 rec int getter） | 帧槽+结构拷贝 |
| AuthService | getExpireTime | ()I | 0x7c9958 或 0x7c9c58 | 同上 |
| AuthService | getOnlineData | ()Ljava/lang/String; | 0x7c9f58 或 0x7ca370（14 rec 字符串 getter，0x359780 复制） | strlen+copy |
| AuthService | isAuth | ()Z | 0x85de18（mutex 布尔）或 0x7c9958/0x7c9c58 | 布尔状态 |
| AuthService | stopHeartbeat | ()V | （小写程序，未锁定） | n=6 之一 |
| Verify | getBackup | (String,String;)Ljava/lang/String; | 0x7ca788（236 rec：memcpy/strlen 族）候选 | n=2 |
| Verify | postBackup | (String,String,String;)V | 大程序候选（HTTP） | n=2 |

（小 getter 程序 0x7c9958/0x7c9c58 记录几乎相同：读 [r15+0x1c8]/[r15+0x1e0] → 0x359940 32B 结构拷贝 ×2 → 存 [r15+0x1f8] → EXIT。0x7c9f58/0x7ca370：读 [r5-0x48]/[r5-0x40]/[r5-0x38] → 拷贝 ×3 → 0x359780 strlen+复制 → EXIT。）

---

## 6. heartbeat 与状态查询

**prog 0x85de18（56 记录）= mutex 守护布尔检查**（heartbeat/isAuth 候选）：
```
rec1  A43 r7 = [r12+0x150]            # 状态对象 + 0x150（mutex）
rec2  CALL → 0x3c1a70                 # pthread_mutex_lock (PLT idx44)
rec5  CMP r0, 0xa
rec7  CMP [r12+0x260], 0              # 状态标志
rec8  CJMP
rec9  CALL → 0x145070                 # 时间/状态取值
rec14 CMP r1, [r12+0x260]
rec19 A36 r0, [r12+0x218]
rec22 STORE r0 = [r12+0x220]          # qword 状态字段
rec29 CALL → 0x145070                 # 再取值
rec34 Af1 r1, [r12+0x180]             # 与状态比较
rec35 Af1 r1, [r12+0x178]
rec39 LOOP
rec40 A43 r7 = [r12+0x150]
rec41 CALL → 0x3c1a80                 # pthread_mutex_unlock (PLT idx45)
rec54 EXIT → 0x1cdb0a                 # 返回路径 1（false?）
rec55 EXIT → 0x1cdb2a                 # 返回路径 2（true?）
```
状态对象（r12）字段：+0x150（mutex）、+0x178、+0x180、+0x218、+0x220（qword，疑似到期时间）、+0x260（标志）。**返回 false 的条件** = [r12+0x260] 标志 / +0x220 到期值 / 0x145070 取回的时间比较不通过（两条 EXIT 路径之一）。`CMP imm=0xa` 反复出现 = 状态码 10 检查。

---

## 7. HTTP / curl 与认证 URL

- **libcurl 7.51.0 静态链接**（符号被 strip，无 `curl_easy_*` 明文）。关键明文（PH01）：
  - `CLIENT libcurl 7.51.0` @ 0x6ead0 / 0x72d18 / 0x74698
  - URL 组装格式 `%s://%s%s%s:%hu%s%s%s` @ **0x5c7b5**；`# Fatal libcurl error` @ 0x5c7cd
  - `http/1.1` @ 0x59639；`Content-Type`×13；`User-Agent`×2；`application/x-www-form-urlencoded` @ 0x74a16；`POST`×5；`Accept`×10；`Set-Cookie` @ 0x53ca1；`Cookie`×4；`gzip`×6；`deflate`×7；`Expect:`×2；`Transfer-Encoding`×4
- **大程序**（0x7019e8/0x72b808/0x74d528/0x780d90/0x7f7488/0x82d008，1917–3764 记录，385–515 个 CALL）调用：
  - 0x1d4bc0 / 0x1d5680 / 0x1d41f0 = 嵌套程序 wrapper（prog29/30/27）
  - **0x13xxxx/0x14xxxx 族**（0x13ad00/0x13b6d0×3/0x13bc10/0x13bdc0/0x13bfe0×5/0x13c4d0/0x13cbc0×2/0x13d650/0x142170）= 哈希分发 + 结构构造器（共同 prologue：保存 rdi/rsi/rdx + `cmp eax,0xa; setl sil; lea ecx,[rdx+1]; imul ecx,edx; … and 0xfffffffe; cmp ecx,eax; sete/or/cmove` 不透明谓词；0x13bc10/0x13bdc0 初始化结构字段 [rdi+0xe8]/[rdi+0xb8]/[rdi+0xa8]/[rdi+0x78] 并装入 rip-relative 串表指针）
  - **0x36xxxx/0x38xxxx 引用计数对象族**：0x38d8f0 = `mov rdi,[rdi]; lea rax,[rip+0xa8cc6]; cmp; lock xadd [rdi+8],-1; test; jmp [rax+0x10]`（引用计数释放 + vtable 派发）；0x363360 = 存 vtable 指针后尾跳 0x38d8f0；0x3632c0 = `jmp 0x362b90`；0x362830 = `add rsi,0x30; call 0x38d8d0`；0x363ab0 = `ret`（no-op）；0x38e090 = 栈上构对象 + rip-relative 串表
  - PLT：strcmp(0x3c1840)、strlen(0x3c1820)、memchr(0x3c1850)、memcmp(0x3c1810)、malloc 族(0x3c1650)、free(0x3bba80)×7
  - 0x3595b0 = strlen + 奇偶检查 + qword 载入（串/哈希助手）；0x3246f0 = 串解码器（cmove 默认 0x435900，调 0x3262b0）
- **认证 URL**：Java 侧已知 `https://linkapi.gdlmg.net/api/autodown/getversionlink?id=2`；原生侧用 0x5c7b5 格式串由 scheme/host/port/path  parts 组装（parts 为编码块）。

---

## 8. 试用错误码（2002/2015/2005/2020/2008）

- **全 31 程序记录立即数扫描**（probe241）：2001..2028/3001..3005 **零命中**；只命中 7、10、24、30（10 遍布各程序 ≈ 状态码/成功值或循环上界）。
- 结论：试用码**不是原生立即数**——来自服务器响应（sendAuthSync POST 后解析 JSON，码透传给 getErrorCode）或编码字符串块。本地侧是**状态机标签常数**（0xdddde4d4、0xfd80125、0x635e24e4、0x10006…）驱动流转，而非计数器/定时器比较。
- 与 Java 侧 `native_analysis.md` §3 的码表（2001-2028 / 3001-3005）互补：Java 给码→消息映射，原生给产生码的 HTTP/状态机。

---

## 9. 助手函数族（RX2 段）

| 地址 | 功能 |
|------|------|
| 0x1db990 | init-once：计数检查 → 缓存 5 对 JNI 函数表指针到全局 → call 0x20f590 → 返回 2 |
| 0x142170 | 32 位哈希二分发散（cmp 链 0xeb1b518a/0x211a028a/0x532816a9/0x3e158f6e/f/0x4734c2f0…） |
| 0x359940 | 32 B 结构拷贝（movups×2 + qword） |
| 0x359780 | strlen + 尾复制（串复制，PLT strlen → 0x358770） |
| 0x3595b0 | strlen + 奇偶检查 + qword 载入（串/哈希助手） |
| 0x3246f0 | 串解码器（调 0x3262b0） |
| 0x145070 | 时间/状态取值（heartbeat 程序用） |
| 0x3bba80 | free 蹦床（→ 0x3c1800 = PLT idx5） |
| 0x38d8f0 | 引用计数释放 + vtable 派发（lock xadd -1） |
| 0x13ad00/0x13b6d0/… | 哈希分发 + 结构构造器族（不透明谓词 prologue） |
| 0x136fa0/0x13ad00/0x13b100 | BOLT 包装（共同 prologue `cmp eax,0xa; setl sil; lea ecx,[rdx+1]; imul…`） |

PLT：251 relocs，JMPREL=0x512d0，stub idx N @ 0x3c17b0+N*0x10。关键 idx：2=memcpy 3=malloc 4=memset 5=free 6=memcmp 7=strlen 9=strcmp 10=memchr 15=strstr 19=system 20=syscall 21=snprintf 30=socket 31=connect 34=recv 36=read 38=gettimeofday 44/45=pthread_mutex_lock/unlock 46=time 47=srand 48=rand 53=getpid 62=strtoul 79=clock_gettime 92=atoi 139=dlopen 140=dlsym。

---

## 10. 开放问题

1. **方法名/签名串的编码位置**：不在 5 个类名块内；RW2 其余区域全高熵。应在某编码块或记录 w=1 字节流中，未定位。
2. **名字块密钥流**：无简单结构（§4）；确为 VM 运行时逐字符解码，但精确解码记录/密钥未完全追踪（模拟器在 rec 512 后崩溃截断）。
3. **heartbeat vs isAuth vs 0x85de18**：mutex 布尔检查程序的归属需 JNINativeMethod 数组运行时内容确认（模拟器中数组为零）。
4. **sendAuthSync/getBackup/postBackup 的具体大程序归属**：6 个大程序（0x7019e8 等）共享同一 CALL 前导，需逐程序执行轨迹区分。
5. **0x145070 的确切语义**（time()? clock_gettime 包装?）：被 heartbeat 程序调两次，未深入。
6. **模拟器崩溃点 0xb9**：rec 512（0x1db990 调用）后 NULL 函数指针——真机行为需进一步验证（可能是 cluster 跳转依赖真 JNI 返回值）。

---

## 附：证据文件索引
- `tools\jni_onload_full.txt` — JNI_OnLoad 0x11f950..0x120705 全区线性反汇编
- `tools\prog0_allrecs.txt` — prog0 全 763 条记录（解码后）
- `tools\prog0_calls.txt` — prog0 全部 33 个 CALL 记录
- `tools\vm_handlers.txt` — 9 个 VM 处理器反汇编
- `tools\p239.out` — 深度模拟运行日志（FindClass×5 / RegisterNatives×5 / 名字区 diff=0 / 内存扫描）
- `tools\p243.out` / `tools\p244.out` / `tools\p246.out` / `tools\p247.out` — 哈希测试 / 填充记录 / 助手族 / 程序头+RW2 扫描
- `tools\programs_decoded.json` — 31 程序解码（pool/nrec/t1/t2/K1/K2/clusters/recs）
- `tools\emu17x86.py` — x86-64 模拟器