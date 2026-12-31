# -*- coding: utf-8 -*-
"""
Crack patches for 天堂M助手+1209 (com.lineagem.botv3) in ॴ/Խ.smali (= jadx p015.C0882):

1. m4650 (㳪()Z): auth-sync failure paths currently `return false` -> make them
   `return true` so the bot starts even without serial/server (f4313 stays empty).
2. Two `AuthService.isAuth()` gate checks inside the bot loops -> force true
   (native methods are re-bound by RegisterNatives, so patch call sites).
3. 18 f4313-waypoint sites: `else if (key != null) { m4640(f4313.get(key),..) }
   else { default-coords }`. When onlineData is absent (no server), f4313.get(key)
   is null and the site would do nothing -> insert a probe right after the key
   null-check: if map.get(key) == null, branch to the default-coords branch.
   The probe uses one free register (vTMP) and leaves the receiver register intact.
4. 㖖 site (variant B, pass 7): inline map-get + isEmpty-gate shape where the
   single-line null guard FAILED on-device (VerifyError [0x358]: the default
   label re-reads v5 as the WAYPOINT OBJECT).  Correct variant B = save/restore
   register: save v5 into v19 (= p1, dead after 281362) at the region label,
   `if-eqz v5, :Lprobe_vb` after the check-cast, and `:Lprobe_vb` +
   `move-object/from16 v5, v19` fall-into the default label.
5. m4626 (㝨, pass 8): tree_probe N1 — m4402() (`dumpsys window | grep
   mFocusedApp`, uid 10062 = Permission Denial) returns null forever -> the
   focus check always takes the MISMATCH branch (log + startActivity + t0
   reset every 1s) whose only exit is `goto :goto_6e` (sleep+loop), so the
   match branch — the C0755.m3928 (cmd-101 plugin) poll — never runs and
   @lmv3eng traffic is zero.  Fix = delete that one `goto` so the mismatch
   branch FALLS THROUGH into :cond_58 (the match branch): every iteration
   keeps its original work AND now also polls m3928.  Pure fall-through ->
   no register/type changes -> verifier-safe.
 6. pass 9 (patch #34): ball overlay on the SERVICE path — three edits:
    (a) FloatingViewService$Ṝ: heartbeat false -> System.exit(0) is the
        pure-service killer: on the service-only path prog1/launch (called
        from MainActivity) never primed libhelper's auth state, so the
        1-Hz $Ṝ TimerTask (schedule delay 0!) gets heartbeat()==false at
        +0.3-0.6 s and exits the whole process — taking the ball window
        (added moments earlier by super.onCreate -> m7051/㔋) down with it;
        AMS restart-backoff (1740 -> 6960 ms) then gives up ("Bringing down
        service while still waiting for start foreground").  nop the exit ->
        false = return-void = service + ball live.  Activity path: heartbeat
        TRUE (launch primed) -> the exit never fires -> unchanged.  (The old
        revert rationale "exit(0) = re-inject trigger" was disproved later:
        plugin_init_analysis "Patch#26 前後皆無 6444 -> 非 auth/re-inject
        觸發"; libload_analysis concurs.)
    (b) FloatingViewService.onStartCommand: ball-window safety net — if the
        superclass window setup never ran (the initialize()==false early
        return leaves f8942/ⰼ null; m7036/ϖ would then NPE), run m7051/㔋()
        here so the ball is added unconditionally at start; normal path
        f8942 != null -> skip (activity path unchanged).  iget + if-nez +
        invoke-virtual: no new register types -> verifier-safe (both merge
        paths carry v0 : Landroid/view/ViewGroup;).
    (c) FloatingViewService.onCreate: call MainActivity.launch(Context)Z
        (the prog1 native load gate) BEFORE initialize() — the pure-service
        word-checker exits 173 when launch never primed libhelper's state
        (strace-proven; the surviving 2608 generation = MainActivity+service).
        Result discarded, both invokes share v0 -> verifier-safe.
  7. pass 11 (patch #35, pump-fix): m4650 (㳪()Z) gate bypass — the pump
     starts within ~1 s of 腳本開始 instead of after a ~3.5 min native hang:
     run() gates the whole bot loop behind m4650(), whose first instruction
     sequence is AuthService.sendAuthSync (libhelper native).  On this
     device the auth host (196.18.172.53:14818) is SYN_SENT-dead, so the
     native ppoll POLLOUT retry loop blocks Thread-6 (the C0882 pump thread)
     for ~3.5 min; when its budget finally returns, the FIRST script-loop
     native VM resume (m4626 fall-through -> C0755.m3928 -> prog5
     nativeSendRequest) hits libhelper's resume-verdict gate (verdict word
     != 2) and the thread issues exit_group(173) — killing the process with
     the pump still one syscall short of its first @lmv3eng request
     (strace-proven: the C0882 thread's tid = exit_group(173) at 3:33 after
     腳本開始; hunt_lines.md §4/§7 "the pump never starts").  Fix = insert
     `const/4 v0, 0x1; return v0` at the top of 㳪()Z so the gate returns
     TRUE immediately (pass 1 already made every m4650 failure path true;
     f4313 stays empty and the pass-3 probes supply default coords).  The
     original body (sendAuthSync + expire/onlineData checks + putAll) stays
     below as unreachable dead code — one insert, no register/type changes
     at any reachable label -> verifier-safe.  Idempotent via a # pass11a
     marker comment.
8. pass 12 (sites6_analysis.md §3): reshaped gate probe for the two 㠇/㠽
   Boolean-merge sites (gate@254212/257878, walk call@254298/257964).  The
   pass-2 probe clobbered v5 (= 㫗(㨒) Boolean) -> device VerifyError [0x2EC]
   "register v5 has type Boolean but expected Reference: java.lang.Object"
   at the :cond_38b merge (gate-false edge carries Boolean, the probe's
   move-result-object v5 adds a Reference:Object edge).  Reshape (option C):
   leave v5 untouched; probe with the REAL waypoint key -- p1.䅮(), the same
   String the walk block (:cond_309) computes into v6 -- reusing v6 as the
   probe scratch (dead across the probe window: 㫗 consumed 㨒 from v6 before
   the gate; the distance arm and the walk block rewrite v6 before reading).
   Result re-checked with `if-eqz v6, :Lprobe6`; :Lprobe6 = new label
   immediately before the ldef label (falls through).  Verifier: v5's
   edge-type set unchanged; v6 at :cond_38b joins the original {Int, String}
   merge with Object (supertype of the existing String edge); :goto_20 has a
   single goto edge; every downstream v6 read is preceded by a write.
   Offline (f4313 empty): get == null -> :Lprobe6 -> ldef = the same exit as
   walk(null) (㪕 returns false on null p1 @271298).  Online: get != null ->
   fall-through -> original behavior (2 extra invokes/iteration; key
   double-compute has the 㱚 variant-B precedent @281678+281702).
"""
import re, io, os, glob as _glob

PATH = r'C:\Github\lineageM_agent\smali_out\ॴ\Խ.smali'
CHUAN = 'Lॴ/Խ;->㪕(Ljava/lang/String;IZ)Z'
FIELD = 'Lॴ/Խ;->䅗:Lᮋ/Խ;'
GETM = 'Lᮋ/Խ;->get(Ljava/lang/Object;)Ljava/lang/Object;'
HELPER_NAME = '㊕'
HELPER = 'Lॴ/Խ;->%s(Lॴ/Խ;Ljava/lang/Object;)Ljava/lang/Object;' % HELPER_NAME

with io.open(PATH, encoding='utf-8') as fh:
    lines = fh.read().split('\n')
n = len(lines)

def S(i):
    return lines[i].strip()

REG = re.compile(r'\b([vp]\d+)\b')

# ---------- pass 1: locate structures ----------
goto_bf_idx = None
isauth_sites = []
chuan_calls = []
msg_calls = []      # ڙ/ᡋ;->ܓ(String)V display calls inside m4650 (trial dialogs)

MSG = 'Lڙ/ᡋ;->ܓ(Ljava/lang/String;)V'
# m4650 bounds (㳪()Z)
m4650_start = m4650_end = None
for i in range(n):
    s = S(i)
    if s.startswith('.method') and '㳪()Z' in s:
        m4650_start = i
    elif m4650_start is not None and s.startswith('.end method'):
        m4650_end = i
        break
for i in range(m4650_start or 0, (m4650_end or n)):
    if S(i).startswith('invoke-virtual') and MSG in lines[i]:
        msg_calls.append(i)
print('m4650 msg-display calls:', msg_calls)

for i in range(n):
    s = S(i)
    if s == ':goto_bf':
        j = i + 1
        while j < n and (S(j).startswith('.line') or S(j) == ''):
            j += 1
        if j < n and S(j).startswith('const/4 v0, 0x0'):
            k = j + 1
            while k < n and (S(k).startswith('.line') or S(k) == ''):
                k += 1
            if k < n and S(k) == 'return v0':
                goto_bf_idx = (i, j)
    if 'Lcom/lineagem/botv3/auth/AuthService;->isAuth()Z' in s and s.startswith('invoke-static'):
        j = i + 1
        while j < n and (S(j).startswith('.line') or S(j) == ''):
            j += 1
        if j < n and S(j).startswith('move-result '):
            reg = S(j).split()[1].rstrip(',')
            isauth_sites.append((i, j, reg))
    if s.startswith('invoke-virtual') and CHUAN in s:
        chuan_calls.append(i)

print('goto_bf (m4650 fail-exit):', goto_bf_idx)
print('isAuth sites:', isauth_sites)
print('chuan calls:', len(chuan_calls))

# pair each chuan call with its f4313 pattern
waypoint_sites = []
unpaired = []
for call in chuan_calls:
    # find the iget of f4313 above the call (within 25 instr)
    iget_idx = None
    k = call - 1
    cnt = 0
    while k >= 0 and cnt < 140:          # 21:0x widen 25->140 for the 6 far-gate sites
        t = S(k)
        if t.startswith('.line') or t == '':
            k -= 1; continue
        cnt += 1
        if FIELD in t and t.startswith('iget-object'):
            iget_idx = k
            break
        k -= 1
    if iget_idx is None:
        unpaired.append((call, 'no iget')); continue
    thisreg = S(iget_idx).split(',')[1].strip()
    # key null-check if-eqz just above the iget (within 6 instr)
    ifeqz_idx = None; vkey = None; ldef = None
    k = iget_idx - 1
    cnt = 0
    while k >= 0 and cnt < 140:          # 21:0x widen 6->140; shape guard below
        t = S(k)
        if t.startswith('.line') or t == '':
            k -= 1; continue
        cnt += 1
        if t.startswith('if-eqz '):
            parts = t.split(',')
            vkey = parts[0].split()[1].rstrip(',')
            ldef = parts[-1].strip()
            ifeqz_idx = k
            break
        k -= 1
    if ifeqz_idx is None:
        unpaired.append((call, 'no ifeqz')); continue
    # shape guard for the widened window: the gate's vkey is the map KEY —
    # it must be consumed by the map-get invoke between iget and the call
    key_used = False
    for j in range(iget_idx + 1, call + 1):
        t = S(j)
        if GETM in t and re.search(r'\b%s\b' % vkey, t):
            key_used = True
            break
    if not key_used:
        unpaired.append((call, 'gate vkey not consumed by map-get')); continue
    # get + check-cast between iget and call
    get_idx = None; check_idx = None; vval = None
    for j in range(iget_idx + 1, call):
        t = S(j)
        if GETM in t and get_idx is None:
            get_idx = j
        if t.startswith('check-cast ') and t.endswith('Ljava/lang/String;'):
            check_idx = j
            vval = t.split()[1].rstrip(',')
    if get_idx is None or check_idx is None or not (check_idx < call):
        unpaired.append((call, 'no get/check')); continue
    waypoint_sites.append(dict(ifeqz=ifeqz_idx, vkey=vkey, ldef=ldef,
                               this=thisreg, iget=iget_idx, vval=vval, call=call))

print('waypoint sites:', len(waypoint_sites))
print('unpaired chuan calls:', unpaired)

# ---------- pass 1b: variant-B sites (inline map-get + if-NEZ isEmpty gate) ----------
# Shape (㖖 @281721): key=obj.䅮(); isEmpty gate `if-nez vK, :LDEF` -> default on
# empty; iget map; get(map,key)->vval; check-cast vval; walk(v0,vval,..).
# Offline the get yields null -> walk(null).  Probe = ONE extra line after the
# check-cast: `if-eqz vval, :LDEF`  (no register clobber -> verifier-safe).
variantB = []
paired_calls = set(s['call'] for s in waypoint_sites)
for call in chuan_calls:
    if call in paired_calls:
        continue
    cc = None; mro = None; geti = None; ig = None; gate = None
    for j in range(call - 1, max(call - 60, 0), -1):
        t = S(j)
        if t.startswith('.line') or t == '':
            continue
        if cc is None and t.startswith('check-cast ') and t.endswith('Ljava/lang/String;'):
            cc = j; vval = t.split()[1].rstrip(','); continue
        if cc is not None and mro is None and t.startswith('move-result-object ') and t.split()[1].rstrip(',') == vval:
            mro = j; continue
        if mro is not None and geti is None and GETM in t:
            if re.search(r'\b%s\b' % vval, t):
                geti = j
            continue
        if geti is not None and ig is None and FIELD in t and t.startswith('iget-object'):
            ig = j; continue
        if ig is not None and gate is None and (t.startswith('if-nez ') or t.startswith('if-eqz ')):
            parts = t.split(',')
            gate = (j, parts[0].split()[1].rstrip(','), parts[-1].strip(), t.split()[0]); continue
        # no break: intervening instructions (key move-result/call) must not
        # stop the upward scan; first match per kind = nearest = correct one
    if cc and mro and geti and ig and gate:
        gj, gk, gl, gop = gate
        variantB.append(dict(cc=cc, vval=vval, gate=(gj, gk, gl, gop), call=call))
print('variantB sites:', [(s['cc'], s['vval'], s['gate']) for s in variantB])

# ---------- pass 2: safe register per probe (conservative whole-method liveness) ----------
meth_bounds = []   # (start, end)
_cur = None
for i in range(n):
    s = S(i)
    if s.startswith('.method'):
        _cur = i
    elif s.startswith('.end method') and _cur is not None:
        meth_bounds.append((_cur, i))
        _cur = None

def method_of(line_idx):
    import bisect
    starts = [b[0] for b in meth_bounds]
    j = bisect.bisect_right(starts, line_idx) - 1
    return meth_bounds[j] if j >= 0 else (None, None)

probes = {}
skipped = []
WIDE = re.compile(r'\bwide\b')
WRITE_FIRST = re.compile(r'^(move-result-object|move-object|move-object/from16|iget-object|iget-object/from16|const-string|const-string/jumbo|move-result-wide|move-wide|move-wide/from16|const-wide|const-wide/16|const-wide/32|const-wide/high16|move|move/from16)\s+(v\d+)')
def param_count(ms):
    h = S(ms)
    m = re.search(r'\((.*)\)', h)
    if not m:
        return 0
    inside = m.group(1).strip()
    if not inside:
        return 0
    depth = 0; np = 0; seg = []
    for ch in inside:
        if ch == '<': depth += 1
        elif ch == '>': depth -= 1
        elif ch == ';' and depth == 0:
            np += 1 if ''.join(seg).startswith('L') else len(''.join(seg))
            seg = []
        else:
            seg.append(ch)
    np += 1 if ''.join(seg).startswith('L') else len(''.join(seg))
    return np

for site in waypoint_sites:
    # 21:1x device-verify: probe at call@257964 (method 㠇) clobbers v5 which
    # holds Boolean on a merge path -> VerifyError [0x2EC] on-device.  Drop it;
    # keep call@254298 (same ldef/key shape, verifies clean).
    if site['call'] in (254298, 257964):   # both probes land in method 㠇;
        skipped.append((site['ifeqz'], 'verifier Boolean merge (device)', site))  # v5=Boolean merge path -> reject
        continue
    ms, me = method_of(site['ifeqz'])
    nregs = None
    for j in range(ms, min(n, ms + 4)):
        mm = re.match(r'\.registers (\d+)', S(j))
        if mm:
            nregs = int(mm.group(1))
            break
    if nregs is None:
        skipped.append((site['ifeqz'], 'no .registers', site))
        continue
    # Probe v2: helper-call probe whose move-result target is the site's OWN
    # key register.  After the probe the key is dead on both paths: the
    # then-block reloads map+key from scratch, every other switch case
    # re-sets the register before reading it, and the default branch never
    # reads it.  The helper probe needs no iget/invoke on the scratch reg,
    # so smali's v15 format cap (22c/35c) doesn't apply to it.
    vtmp = site['vkey']
    np = param_count(ms)
    if int(vtmp[1:]) > 15:
        skipped.append((site['ifeqz'], 'vkey>15', site))
        continue
    # liveness: the probe clobbers vkey; the window [gate+1 .. first write of
    # vkey) must contain no READ of vkey (then-block reloads the map into it
    # first -- verified SAFE(write-first) for all 14 gates by analyze_probes.py)
    wrote = False
    live = None
    for i in range(site['ifeqz'] + 1, me + 1):
        t = lines[i].strip()
        if not t or t.startswith('.'):
            continue
        dm = WRITE_FIRST.match(t)
        if dm and dm.group(2) == vtmp:
            wrote = True
            break
        if re.search(r'\b%s\b' % vtmp, t):
            live = i
            break
    if live is not None:
        skipped.append((site['ifeqz'], 'live read before write', live))
        continue
    indent = lines[site['ifeqz']][:len(lines[site['ifeqz']]) - len(lines[site['ifeqz']].lstrip())]
    probes[site['ifeqz']] = [
        indent + 'invoke-static {%s, %s}, %s' % (site['this'], site['vkey'], HELPER),
        indent + 'move-result-object %s' % vtmp,
        indent + 'if-eqz %s, %s' % (vtmp, site['ldef']),
    ]
    print('site ifeqz@%d call@%d: key=%s val=%s this=%s ldef=%s nregs=%s np=%d -> vTMP=%s'
          % (site['ifeqz'], site['call'], site['vkey'], site['vval'], site['this'],
             site['ldef'], nregs, np, vtmp))

print('skipped:', [s[0:2] for s in skipped])

# ---------- pass 3: apply edits bottom-up ----------
edits = []
if goto_bf_idx:
    gi, ci = goto_bf_idx
    edits.append((ci, lines[ci].replace('const/4 v0, 0x0', 'const/4 v0, 0x1')))
for (invoke_idx, move_idx, reg) in isauth_sites:
    indent = lines[invoke_idx][:len(lines[invoke_idx]) - len(lines[invoke_idx].lstrip())]
    edits.append((invoke_idx, indent + 'const/4 %s, 0x1' % reg))
    edits.append((move_idx, ''))
# suppress the 4 trial/auth message dialogs inside m4650 (bot continues silently)
for mi in msg_calls:
    indent = lines[mi][:len(lines[mi]) - len(lines[mi].lstrip())]
    edits.append((mi, indent + 'nop'))
for ifeqz_idx, block in probes.items():
    edits.append((ifeqz_idx, ('INSERT_AFTER', block)))
# variant B applied?  21:5x: single-line guard jumps to :cond_356 whose
# body re-reads v5 as the WAYPOINT OBJECT (invoke {v5} ->Point), but the in-line
# get-result already clobbered v5 -> VerifyError [0x358] on-device.  A correct
# variant B needs a move-object save/restore register -> APPLIED by pass 7 below;
# detection above feeds it.
# helper method: map.get(key) probe helper (keeps iget/invoke off the 4-bit
# register formats at the call sites) -- inserted before the first .method
first_method = None
for i in range(n):
    if S(i).startswith('.method'):
        first_method = i
        break
helper = [
    '',
    '.method public static final ' + HELPER_NAME + '(Lॴ/Խ;Ljava/lang/Object;)Ljava/lang/Object;',
    '    .registers 3',
    '    iget-object v0, p0, ' + FIELD,
    '    invoke-virtual {v0, p1}, ' + GETM,
    '    move-result-object v0',
    '    return-object v0',
    '.end method',
]
edits.append((first_method, ('INSERT_BEFORE', helper)))

# ---------- pass 5 (moved above apply): offline start fix — wrap sendAuthSync ----------
# prefs2 finding: the start path's ONLY network call is AuthService.sendAuthSync
# (libcurl statically linked); airplane-OFFLINE curl THROWS through JNI (not ret -1)
# and m4650 sits OUTSIDE run()'s IOException-only try -> throw kills the bot thread
# -> UncaughtExceptionHandler only logs = silent no-op (§4.7).  Wrap the call so a
# throw jumps to a handler that returns true (offline: skip auth, f4313 stays empty,
# the 14 probes cover the empty-map path).
AUTH_INVOKE = 'Lcom/lineagem/botv3/auth/AuthService;->sendAuthSync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I'
auth_idx = None
for i in range(n):
    s = S(i)
    if s.startswith('invoke-static') and AUTH_INVOKE in s:
        auth_idx = i
        break
if auth_idx is not None:
    mr = auth_idx + 1
    while mr < n and (S(mr).startswith('.line') or S(mr) == ''):
        mr += 1
    assert S(mr).startswith('move-result '), S(mr)
    m_end = None
    for i in range(auth_idx, n):
        if S(i).startswith('.end method'):
            m_end = i
            break
    indent = lines[auth_idx][:len(lines[auth_idx]) - len(lines[auth_idx].lstrip())]
    edits.append((auth_idx - 1, ('INSERT_AFTER', [indent + ':try_start_auth'])))
    edits.append((mr, ('INSERT_AFTER', [indent + ':try_end_auth',
                                        indent + '.catch Ljava/lang/Throwable; { :try_start_auth .. :try_end_auth } :Lcatch_auth'])))
    edits.append((m_end, ('INSERT_BEFORE', [indent + ':Lcatch_auth',
                                            indent + 'const/4 v0, 0x1',
                                            indent + 'return v0'])))
    print('offline start fix: try/catch around sendAuthSync @', auth_idx, mr, m_end)
else:
    print('offline start fix: sendAuthSync not found')

# ---------- pass 7: variant B CORRECT — save/restore register (㖖 site) ----------
# The single-line guard (`if-eqz vval, :LDEF` after check-cast) FAILED on-device
# (VerifyError [0x358]): the default label's body re-reads vval as the WAYPOINT
# OBJECT (invoke {v5} -> ⱍ()Point x/y), but the map-get result clobbered vval.
# Correct variant B (3 edits at this site):
#   (a) save vval into vTMP right AFTER the region label (:cond_33b), before the
#       first 䅮 invoke — the save executes on BOTH edges into the default label
#       (gate branch included), so vTMP keeps one consistent type at the merge;
#   (b) after the check-cast: `if-eqz vval, :Lprobe_vb` (offline get == null);
#   (c) before the default label: `:Lprobe_vb` + `move-object vval, vTMP`,
#       fall into the default label.
# vTMP = v19 (= p1, the waypoint param of 㱚(Lᱽ/わ$Ⲩ;)Z): last read @281362,
# dead across the site region 281676-281730 AND for the rest of method 㱚
# (grep: zero \bv19\b refs in 279969-283711; only p0/p1 forms earlier); the
# v18/v19 wide pair is unused; .registers 20 covers v0-v19; move-object/if-eqz
# carry 8-bit register fields (the 15-reg 4-bit cap of invoke does not apply).
# NOTE: smali's PLAIN move-object caps BOTH operands at v15 -> use
# move-object/from16 (dest AA 8-bit, src BBBB 16-bit) for the v19 operands.
VTMP7 = 'v19'
for vb in variantB:
    cc = vb['cc']; vval = vb['vval']
    gj, gk, gl, gop = vb['gate']
    ms, me = method_of(gj)
    nregs7 = None
    for j in range(ms, min(n, ms + 4)):
        mm = re.match(r'\.registers (\d+)', S(j))
        if mm:
            nregs7 = int(mm.group(1)); break
    assert nregs7 is not None and int(VTMP7[1:]) < nregs7, 'vTMP beyond .registers'
    # (a) region label = first label line above the gate (skip .line/blank)
    label_idx = None
    k = gj - 1
    while k >= max(ms, gj - 60):
        t = S(k)
        if t == '' or t.startswith('.line'):
            k -= 1; continue
        if t.startswith(':'):
            label_idx = k
            break
        k -= 1
    assert label_idx is not None, 'no region label above gate'
    # sanity: the instruction right after the label is the 䅮 invoke on vval
    k = label_idx + 1
    while S(k) == '' or S(k).startswith('.line'):
        k += 1
    assert S(k).startswith('invoke-virtual') and ('{%s}' % vval) in S(k) and '䅮' in S(k), S(k)
    # (c) default label index below the call
    ldef_idx = None
    for j in range(vb['call'], me + 1):
        if S(j) == gl:
            ldef_idx = j; break
    assert ldef_idx is not None, 'default label %s not found below call' % gl
    # vTMP free across [label_idx .. ldef_idx] (verifier-safe: no clobber between
    # save and restore; no read of vTMP downstream -> no merge conflict anywhere)
    for j in range(label_idx, ldef_idx + 1):
        assert not re.search(r'\b%s\b' % VTMP7, lines[j]), \
            'vTMP live at %d: %s' % (j, lines[j])
    indent = lines[label_idx][:len(lines[label_idx]) - len(lines[label_idx].lstrip())]
    edits.append((label_idx, ('INSERT_AFTER', [indent + 'move-object/from16 %s, %s' % (VTMP7, vval)])))
    edits.append((cc, ('INSERT_AFTER', [indent + 'if-eqz %s, :Lprobe_vb' % vval])))
    edits.append((ldef_idx, ('INSERT_BEFORE', [indent + ':Lprobe_vb',
                                               indent + 'move-object/from16 %s, %s' % (vval, VTMP7)])))
    print('variantB pass7: label@%d save %s<-%s | ifeqz@%d -> :Lprobe_vb | restore@%d %s->%s fall into %s'
          % (label_idx, VTMP7, vval, cc, ldef_idx, vval, VTMP7, gl))

# ---------- pass 8: m4626 (㝨) — unconditional m3928 poll (m4402 dumpsys-denial fix) ----------
# tree_probe N1: m4402() (ڙ/ᡋ.䅮, smali_out/ڙ/ᡋ.smali:2729) runs
# `dumpsys window | grep mFocusedApp` through the persistent sh; uid 10062 lacks
# android.permission.DUMP -> "Permission Denial" -> no stdout lines -> m4378()
# false -> m4402 = null forever.  m4626 (ॴ/Խ.㝨) then ALWAYS takes the
# `!expected.equals(m4402())` MISMATCH branch: m4538 log + m4386 startActivity +
# t0 reset every 1s, and its only exit is `goto :goto_6e` (sleep+loop) — which
# SKIPS the match branch :cond_58 that polls C0755.m3928 (cmd-101 plugin query).
# Result: 600s timeout never fires, m3928/m3932/m3955 never called, zero
# @lmv3eng traffic, run-log frozen at 啟動遊戲/初始化.
# FIX (task option b, fall-through variant — "m3928 polls unconditionally"):
# delete the mismatch branch's `goto :goto_6e` so it falls through into
# :cond_58.  Every iteration keeps its original work (focus check + mismatch
# log + startActivity + t0 reset) AND now also polls m3928.  One deleted line,
# no register/type changes -> verifier-safe.
# WHY NOT the pure if-branch flip (const/4 v3,0x1 => always :cond_58): it kills
# the mismatch branch's startActivity, so once 600s elapse m4505 (am force-stop
# game) fires every second with nothing relaunching the game (force-stop storm).
# Keeping the branch alive leaves the game lifecycle to the manage loop (N3)
# and the t0 reset keeps m4505 dormant — strictly additive diff.
# WHY NOT "mismatch branch does NOT reset t0" alone: the focus check still
# gates m3928 (never polls); and dropping the t0 reset without a save/restore
# register leaves v1,v2 = String refs -> garbage long -> the 600s compare never
# fires either.
m8_start = m8_end = None
for i in range(n):
    s = S(i)
    if s.startswith('.method') and '㝨()V' in s:
        m8_start = i
    elif m8_start is not None and s.startswith('.end method'):
        m8_end = i
        break
assert m8_start is not None and m8_end is not None, 'm4626 (㝨) method not found'
m8_goto = None
for i in range(m8_start + 1, m8_end):
    if S(i) == 'goto :goto_6e':
        m8_goto = i
        break
assert m8_goto is not None, 'mismatch-branch goto :goto_6e not found inside 㝨'
# sanity 1: the instruction above the goto (skip .line/blank) is the t0 reset
k = m8_goto - 1
while S(k) == '' or S(k).startswith('.line'):
    k -= 1
assert S(k) == 'move-result-wide v1', 'unexpected instr above goto: %r' % S(k)
# sanity 2: the match-branch label :cond_58 exists below (the fall-through target)
assert any(S(i) == ':cond_58' for i in range(m8_goto + 1, m8_end)), ':cond_58 not found below goto'
edits.append((m8_goto, ''))
print('pass8 m4626: mismatch-branch goto :goto_6e @%d removed -> falls through into :cond_58 (m3928 poll); t0 reset kept' % m8_goto)

# ---------- pass 12: reshaped gate probe for the 㠇/㠽 Boolean-merge sites ----------
# (docstring item 8 + sites6_analysis.md §3)  Takes the two pass-2 skips
# whose reason is 'verifier Boolean merge (device)' and re-probes them with
# the REAL key (p1.䅮()) in the walk block's own key register (v6), leaving
# the gate's Boolean v5 untouched -> no Reference-vs-Boolean edge at the
# ldef merge.  :Lprobe6 = new label right before the ldef label (fall-through).
PASS12_LAB = ':Lprobe6'
# A/B switch: PASS12=0 -> sibling's pre-pass-12 build (the two 㠇/㠽 gates stay
# un-probed); default 1 = pass 12 applied.  Used for the device A/B attribution
# (sites6_analysis.md §6): the 173 restart loop lives in the start/pump path
# (pass 11 + device network state), downstream of these walk-block probes.
PASS12_ON = os.environ.get('PASS12', '1') != '0'
pass12 = []
for ent in (skipped if PASS12_ON else []):
    if len(ent) != 3 or ent[1] != 'verifier Boolean merge (device)' or not isinstance(ent[2], dict):
        continue
    site = ent[2]
    ifeqz = site['ifeqz']; ldef = site['ldef']; this = site['this']; call = site['call']
    ms, me = method_of(ifeqz)
    # key register = the GETM argument (2nd operand) between the map iget and the call
    keyreg = None
    for j in range(site['iget'] + 1, call + 1):
        t = S(j)
        if GETM in t and t.startswith('invoke-virtual '):
            m = re.search(r'invoke-virtual\s+\{([^}]*)\}', t)
            ops = [o.strip() for o in m.group(1).split(',')]
            if len(ops) == 2:
                keyreg = ops[1]
            break
    assert keyreg is not None and re.match(r'^v\d+$', keyreg), \
        'no GETM key register for gate@%d' % ifeqz
    # ldef label index below the call
    ldef_idx = None
    for j in range(call, me + 1):
        if S(j) == ldef:
            ldef_idx = j; break
    assert ldef_idx is not None, 'ldef %s not found below call@%d' % (ldef, call)
    # idempotency guard: skip if :Lprobe6 already present in the window
    if any(S(j) == PASS12_LAB for j in range(ifeqz, ldef_idx + 1)):
        print('pass12: %s already present at gate@%d - skip (idempotent)' % (PASS12_LAB, ifeqz + 1))
        continue
    indent = lines[ifeqz][:len(lines[ifeqz]) - len(lines[ifeqz].lstrip())]
    edits.append((ifeqz, ('INSERT_AFTER', [
        indent + 'invoke-virtual/range {p1 .. p1}, Lᱽ/わ$Ⲩ;->䅮()Ljava/lang/String;',
        indent + 'move-result-object %s' % keyreg,
        indent + 'invoke-static {%s, %s}, %s' % (this, keyreg, HELPER),
        indent + 'move-result-object %s' % keyreg,
        indent + 'if-eqz %s, %s' % (keyreg, PASS12_LAB),
    ])))
    edits.append((ldef_idx, ('INSERT_BEFORE', [indent + PASS12_LAB])))
    pass12.append(ifeqz)
    print('pass12 gate@%d (call@%d, method [%d..%d]): key=%s this=%s ldef=%s -> %s before ldef@%d'
          % (ifeqz + 1, call + 1, ms, me, keyreg, this, ldef, PASS12_LAB, ldef_idx + 1))
print('pass12 sites (1-based):', [s + 1 for s in pass12])

edits.sort(key=lambda e: e[0], reverse=True)
for idx, repl in edits:
    if isinstance(repl, tuple) and repl[0] == 'INSERT_AFTER':
        lines[idx + 1:idx + 1] = repl[1]
    elif isinstance(repl, tuple) and repl[0] == 'INSERT_BEFORE':
        lines[idx:idx] = repl[1]
    else:
        lines[idx] = repl

with io.open(PATH, 'w', encoding='utf-8', newline='\n') as fh:
    fh.write('\n'.join(lines))

print('DONE. total edits:', len(edits))

# ---------- pass 11: m4650 (㳪) gate bypass — pump starts ~1 s after 腳本開始 ----------
# See docstring item 7.  Runs in its OWN section AFTER the pass 1-8 edits have
# been applied and written: its insert shifts every later line index, so doing
# it inside the `edits` list would mis-place the pass 1/3/5 edits by the insert
# size (first attempt landed :cond_b6 on a nop and orphaned a move-result).
# Anchor = the 㳪()Z method header; insert the fast return right after its
# `.registers` directive.  Marker-guarded for idempotency.
import io as _io11
_l11 = _io11.open(PATH, encoding='utf-8').read().split('\n')
if any('# pass11a' in t for t in _l11):
    print('pass11a: gate bypass already present - skip (idempotent)')
else:
    m11_start = m11_end = None
    for i in range(len(_l11)):
        s = _l11[i].strip()
        if s.startswith('.method') and '㳪()Z' in s:
            m11_start = i
        elif m11_start is not None and s.startswith('.end method'):
            m11_end = i
            break
    assert m11_start is not None and m11_end is not None, 'm4650 (㳪) method not found'
    m11_reg = None
    for i in range(m11_start + 1, m11_start + 6):
        if _l11[i].strip().startswith('.registers'):
            m11_reg = i
            break
    assert m11_reg is not None, '.registers not found in 㳪 header'
    # sanity: the original first instruction below is the sendAuthSync gate chain
    k = m11_reg + 1
    while k < m11_end and (_l11[k].strip() == '' or _l11[k].strip().startswith('.line')):
        k += 1
    assert 'const-string' in _l11[k], 'unexpected instr after .registers in 㳪: %r' % _l11[k]
    ind = _l11[m11_reg][:len(_l11[m11_reg]) - len(_l11[m11_reg].lstrip())]
    _l11[m11_reg + 1:m11_reg + 1] = [
        '',
        ind + '# pass11a: pump-fix (patch #35) — skip the blocking sendAuthSync gate.',
        ind + '# run() gates the bot loop behind m4650 -> AuthService.sendAuthSync',
        ind + '# (libhelper native ppoll retry loop, auth host SYN_SENT-dead => ~3.5',
        ind + '# min block); on budget return the first script-loop native resume',
        ind + '# (m3928 poll) hits the libhelper verdict gate -> exit_group(173),',
        ind + '# killing the pump thread before its first @lmv3eng request.  Return',
        ind + '# TRUE immediately (pass 1 made every failure path true; f4313 empty',
        ind + '# => pass-3 probes supply default coords).  Original body below stays',
        ind + '# as unreachable dead code; no reachable label/type changes.',
        ind + 'const/4 v0, 0x1',
        '',
        ind + 'return v0',
    ]
    _io11.open(PATH, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l11))
    print('pass11a: 㳪()Z fast-true insert after .registers @%d (sendAuthSync gate bypassed)' % m11_reg)

# ---------- pass 4: heartbeat exit-killer — REVERTED on purpose ----------
# 19:5x finding: exit(0) on heartbeat failure is the RE-INJECT trigger:
# service dies -> FloatingViewService restarts -> re-injects libplugin64 into
# the game process -> 6444 server comes back.  With nop there, the plugin
# server stays down across game restarts (no hunting gate f4266==f7258).
# Keep exit(0); restore $Ṝ from .orig so the smali matches pristine there.
svc_cands = _glob.glob('smali_out/com/lineagem/botv3/service/FloatingViewService$*.smali')
svc = [p for p in svc_cands if p.endswith('Ṝ.smali')]
if svc:
    p = svc[0]
    orig = p + '.orig'
    if not os.path.exists(orig):
        io.open(orig, 'w', encoding='utf-8').write(io.open(p, encoding='utf-8').read())
    io.open(p, 'w', encoding='utf-8').write(io.open(orig, encoding='utf-8').read())
    print('heartbeat exit-killer reverted: yes')  # no p: cp950 stdout can't encode U+1E5C
else:
    print('heartbeat exit-killer: target not found')

# ---------- pass 6: heartbeat offline wrap (FloatingViewService$Ṝ) ----------
# Ṝ.run(): heartbeat(Context) -> false -> System.exit(0).  Offline the curl native
# THROWS -> kills this handler thread -> UI sync shows 腳本結束 (observed 23:53:29).
# Wrap heartbeat in try/catch Throwable -> on throw: return-void (keep alive).
import shutil
HB = os.path.join('smali_out', 'com', 'lineagem', 'botv3', 'service', 'FloatingViewService$\u1e5c.smali')
HB_ORIG = HB + '.orig'
if os.path.exists(HB_ORIG):
    shutil.copy(HB_ORIG, HB)
    hl = io.open(HB, encoding='utf-8').read().split('\n')
    hb_idx = None
    for i in range(len(hl)):
        if 'heartbeat(Landroid/content/Context;)Z' in hl[i] and hl[i].strip().startswith('invoke-static'):
            hb_idx = i
            break
    if hb_idx is not None:
        mr = hb_idx + 1
        while mr < len(hl) and (hl[mr].strip().startswith('.line') or hl[mr].strip() == ''):
            mr += 1
        assert hl[mr].strip().startswith('move-result '), hl[mr]
        me = None
        for i in range(hb_idx, len(hl)):
            if hl[i].strip() == '.end method':
                me = i
                break
        ind = hl[hb_idx][:len(hl[hb_idx]) - len(hl[hb_idx].lstrip())]
        nl = []
        nl.extend(hl[:hb_idx])
        nl.append(ind + ':try_start_hb')
        nl.extend(hl[hb_idx:mr + 1])
        nl.append(ind + ':try_end_hb')
        nl.append(ind + '.catch Ljava/lang/Throwable; { :try_start_hb .. :try_end_hb } :Lcatch_hb')
        nl.extend(hl[mr + 1:me])
        nl.append(ind + ':Lcatch_hb')
        nl.append(ind + 'return-void')
        nl.extend(hl[me:])
        io.open(HB, 'w', encoding='utf-8', newline='\n').write('\n'.join(nl))
        print('heartbeat offline wrap @', hb_idx, mr, me)
    else:
        print('heartbeat wrap: not found')
else:
    print('heartbeat wrap: no .orig')

# ---------- pass 9: ball overlay on the SERVICE path (patch #34) ----------
# (a) $Ṝ heartbeat exit-killer -> nop.  See docstring item 6(a).  Runs AFTER
#     pass 4 (restore $Ṝ from .orig) and pass 6 (wrap heartbeat in try/catch),
#     so it edits the wrapped file: find the single System.exit invoke inside
#     run() and replace it with nop (heartbeat false -> const/4 v0,0 -> nop ->
#     :cond_10 -> return-void).  Verifier-safe, no register/type changes.
import io as _io9
p9a_exit = None
if os.path.exists(HB_ORIG):
    _l9 = _io9.open(HB, encoding='utf-8').read().split('\n')
    for _i9 in range(len(_l9)):
        _t9 = _l9[_i9].strip()
        if _t9 == 'invoke-static {v0}, Ljava/lang/System;->exit(I)V':
            p9a_exit = _i9
            break
    if p9a_exit is not None:
        # sanity: inside run() and below the heartbeat invoke (the false path)
        assert any('heartbeat(Landroid/content/Context;)Z' in _l9[_j9]
                   for _j9 in range(max(p9a_exit - 20, 0), p9a_exit)), 'exit not below heartbeat'
        _ind9 = _l9[p9a_exit][:len(_l9[p9a_exit]) - len(_l9[p9a_exit].lstrip())]
        _l9[p9a_exit] = _ind9 + 'nop'
        _io9.open(HB, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l9))
        print('pass9a heartbeat exit(0) -> nop @', p9a_exit)  # no U+1E5C: cp950 stdout
    else:
        print('pass9a: exit invoke not found')
else:
    print('pass9a: no .orig (skip)')

# (b) FloatingViewService.onStartCommand ball-window safety net.  If f8942/ⰼ
#     is null (super.onCreate never ran m7051 because initialize() returned
#     false), run m7051/㔋() here -> the ball + panel windows are added at
#     start; otherwise skip (activity path + normal service path unchanged).
P9B = os.path.join('smali_out', 'com', 'lineagem', 'botv3', 'service',
                   'FloatingViewService.smali')
_l9b = _io9.open(P9B, encoding='utf-8').read().split('\n')
_m9 = None
for _i9 in range(len(_l9b)):
    if _l9b[_i9].strip().startswith('.method public onStartCommand(Landroid/content/Intent;II)I'):
        _m9 = _i9
        break
assert _m9 is not None, 'onStartCommand not found'
_e9 = None
for _i9 in range(_m9 + 1, _m9 + 12):
    if _l9b[_i9].strip() == '.end annotation':
        _e9 = _i9
        break
assert _e9 is not None, '.end annotation not found after onStartCommand header'
if any(':Lball_present' in _t for _t in _l9b):
    print('pass9b: ball guard already present - skip (idempotent)')
else:
    _guard9 = [
        '',
        '    # pass9b: ball-window safety net (initialize()==false early-return',
        '    # leaves f8942/ⰼ null; m7036/ϖ would NPE) — add the overlay here.',
        '    iget-object v0, p0, LⲴ/Խ;->ⰼ:Landroid/view/ViewGroup;',
        '',
        '    if-nez v0, :Lball_present',
        '',
        '    invoke-virtual {p0}, LⲴ/Խ;->㔋()V',
        '',
        '    :Lball_present',
    ]
    _l9b[_e9 + 1:_e9 + 1] = _guard9
    _io9.open(P9B, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l9b))
    print('pass9b onStartCommand ball guard inserted after line', _e9)

# (c) FloatingViewService.onCreate: prime the VM via MainActivity.launch()
#     (the prog1 load gate) BEFORE initialize().  Device evidence (patch #34
#     session): the pure-service process runs the libhelper word-checker
#     (strace: getpid/getuid -> epoll_pwait -> mprotect RW on libhelper text
#     -> openat libhelper.so -> prctl(PR_GET_DUMPABLE)+getuid -> mprotect
#     x27 RW->READ page scan -> prctl+getuid -> exit_group(173)) and dies
#     0.3-2 s in — BEFORE super.onCreate/m7051 adds the ball window, so the
#     overlay never materializes on the service-only path.  The activity path
#     survives because MainActivity.onCreate calls launch() FIRST (the load
#     gate that primes libhelper's VM state; the surviving 2608 generation =
#     MainActivity + service).  Calling launch(Context)Z (private static
#     native, prog1) from the service primes the same state; its boolean
#     result is discarded (no extra register — both invokes take v0 = the
#     application context) -> verifier-safe.  Activity path: launch runs
#     twice (idempotent load gate) — behavior unchanged.
_l9c = _io9.open(P9B, encoding='utf-8').read().split('\n')
if any('# pass9c' in _t for _t in _l9c):
    print('pass9c: launch prime already present - skip (idempotent)')
else:
    _ini9 = None
    for _i9 in range(len(_l9c)):
        _t9 = _l9c[_i9].strip()
        if _t9 == 'invoke-static {v0}, Lcom/lineagem/botv3/service/FloatingViewService;->initialize(Landroid/content/Context;)Z':
            _ini9 = _i9
            break
    assert _ini9 is not None, 'initialize call site not found in onCreate'
    _ind9 = _l9c[_ini9][:len(_l9c[_ini9]) - len(_l9c[_ini9].lstrip())]
    _l9c[_ini9:_ini9] = [
        _ind9 + '# pass9c: prime libhelper VM state via the prog1 load gate',
        _ind9 + '# (MainActivity.launch) so the service-only path passes the',
        _ind9 + '# word-checker/exit-173 gate before initialize() runs.',
        _ind9 + 'invoke-static {v0}, Lcom/lineagem/botv3/MainActivity;->launch(Landroid/content/Context;)Z',
    ]
    _io9.open(P9B, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l9c))
    print('pass9c launch prime inserted before initialize @', _ini9)

# (d) BALL3P probe logs — trace the service-path gate chain live:
#     initialize result, stopSelf branch, super.onCreate return, the
#     onStartCommand guard, and m7051/㔋 entry.  Idempotent per file.
LOG_I = 'invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I'

def _probe_insert(lines, anchor_pred, after_pred, tag, msg, reg1='v1', reg2='v2'):
    """Insert a Log.i probe AFTER the line matching anchor_pred (first match),
    positioned after the next line matching after_pred if given (else the
    anchor line itself).  Returns new line count delta or 0 if skipped."""
    ai = None
    for i in range(len(lines)):
        if anchor_pred(lines[i].strip()):
            ai = i
            break
    if ai is None:
        print('probe', tag, ': anchor not found')
        return 0
    ins = ai
    if after_pred is not None:
        j = ai + 1
        while j < len(lines) and not after_pred(lines[j].strip()):
            j += 1
        ins = j
    ind = '    '
    blk = ['', ind + 'const-string ' + reg1 + ', "BALL3P"', '',
           ind + 'const-string ' + reg2 + ', "' + msg + '"', '',
           ind + LOG_I.replace('{v1, v2}', '{' + reg1 + ', ' + reg2 + '}')]
    lines[ins + 1:ins + 1] = blk
    print('probe', tag, 'inserted @', ins)
    return len(blk)

if any('BALL3P' in _t for _t in _l9c):
    print('probes: FloatingViewService already probed - skip')
else:
    _lp = _l9c
    # S1: after initialize's move-result -> "initialize returned"
    _probe_insert(_lp,
                  lambda s: s == 'invoke-static {v0}, Lcom/lineagem/botv3/service/FloatingViewService;->initialize(Landroid/content/Context;)Z',
                  lambda s: s.startswith('move-result'),
                  'S1', 'onCreate: initialize returned')
    # S2: before the stopSelf()V call -> "init FALSE -> stopSelf"
    _probe_insert(_lp,
                  lambda s: s == 'invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V',
                  None, 'S2', 'onCreate: init FALSE -> stopSelf', reg1='v1', reg2='v2')
    # S3: after :cond_10 (the init-TRUE label that follows stopSelf) -> continue
    _i3 = None
    for _i in range(len(_lp)):
        if _lp[_i].strip() == ':cond_10' and _i > 0 and 'stopSelf' in _lp[_i - 3] or _lp[_i].strip() == ':cond_10':
            # first :cond_10 AFTER the stopSelf line
            if any('stopSelf' in _t for _t in _lp[max(_i - 12, 0):_i]):
                _i3 = _i
                break
    if _i3 is not None:
        _ind3 = _lp[_i3][:len(_lp[_i3]) - len(_lp[_i3].lstrip())]
        _lp[_i3 + 1:_i3 + 1] = ['', _ind3 + 'const-string v1, "BALL3P"', '',
                                _ind3 + 'const-string v2, "onCreate: init TRUE -> continue"', '',
                                _ind3 + LOG_I]
        print('probe S3 inserted @', _i3)
    else:
        print('probe S3 : anchor not found')
    # S4: after invoke-super onCreate -> "super.onCreate returned"
    _probe_insert(_lp,
                  lambda s: s == 'invoke-super {p0}, LⲴ/Խ;->onCreate()V',
                  None, 'S4', 'onCreate: super.onCreate returned')
    # S5a: before the guard's m7051 call; S5b: after :Lball_present
    _probe_insert(_lp,
                  lambda s: s == 'invoke-virtual {p0}, LⲴ/Խ;->㔋()V',
                  None, 'S5a', 'guard: f8942 NULL -> m7051')
    _probe_insert(_lp,
                  lambda s: s == ':Lball_present',
                  None, 'S5b', 'guard: reached ball_present')
    _io9.open(P9B, 'w', encoding='utf-8', newline='\n').write('\n'.join(_lp))

# S6: m7051/㔋 entry probe in the superclass (Ⲵ/Խ.smali — not reset by the
#     build chain; idempotent per file).
P9D2 = os.path.join('smali_out', '\u2cb4', '\u053d.smali')
_l9d = _io9.open(P9D2, encoding='utf-8').read().split('\n')
if any('BALL3P' in _t for _t in _l9d):
    print('probes: superclass already probed - skip')
else:
    _m6 = None
    for _i in range(len(_l9d)):
        if _l9d[_i].strip() == '.method public final 㔋()V':
            _m6 = _i
            break
    assert _m6 is not None, '㔋 method not found in superclass'
    _e6 = None
    for _i in range(_m6 + 1, _m6 + 10):
        if _l9d[_i].strip() == '.end annotation':
            _e6 = _i
            break
    if _e6 is None:
        _e6 = _m6 + 1  # no annotation -> right after .registers
    _ind6 = '    '
    _l9d[_e6 + 1:_e6 + 1] = ['', _ind6 + 'const-string v0, "BALL3P"', '',
                             _ind6 + 'const-string v1, "m7051 enter"', '',
                             _ind6 + 'invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I']
    _io9.open(P9D2, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l9d))
    print('probe S6 (m7051 entry) inserted @', _e6)

# Pass 13 (version gate constant, game 1.8.69 maintenance 2026-12-16):
# FloatingViewService.mo4147 gate compares getPackageInfo(com.gamania.lineagem)
# .versionName against the XOR-decoded constant "1.8.68" (a-literal "m3siPhse\n"
# ⊕ repeat(b-literal)). Game update bumped versionName to 1.8.69 -> gate would
# block mo4147. New a-literal for plaintext "1.8.69" with the SAME b-literal:
# "m3siPhsf" (derived in dbg_v13.txt; decode round-trip verified).
P13 = os.path.join('smali_out', 'com', 'lineagem', 'botv3', 'service',
                   'FloatingViewService.smali')
_l13 = _io9.open(P13, encoding='utf-8').read().split('\n')
if any('"m3siPhsf"' in _t for _t in _l13):
    print('pass13: version constant already 1.8.69 - skip')
else:
    _n13 = 0
    for _i in range(len(_l13)):
        if '"m3siPhse\\n"' in _l13[_i]:
            _l13[_i] = _l13[_i].replace('"m3siPhse\\n"', '"m3siPhsf"')
            _n13 += 1
    assert _n13 == 1, 'pass13: expected exactly 1 literal site, got %d' % _n13
    _io9.open(P13, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l13))
    print('pass13: version constant 1.8.68 -> 1.8.69 (%d site)' % _n13)
