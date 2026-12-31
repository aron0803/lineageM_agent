# -*- coding: utf-8 -*-
"""
Crack patches for lineagem_botv3_261216 (com.lineagem.botv3) in ??鄐?smali
(= jadx p015.C0882 of the 1209 tree; full 1209 port ??36 edits + passes
11a/11b/12/13/14/15 ??re-anchored to the new obfuscation pool; see the
rename map above and reapply261216.md):

1. m4650 (蒬?)Z): auth-sync failure paths currently `return false` -> make them
   `return true` so the bot starts even without serial/server (f4313 stays empty).
2. Two `AuthService.isAuth()` gate checks inside the bot loops -> force true
   (native methods are re-bound by RegisterNatives, so patch call sites).
3. 18 f4313-waypoint sites: `else if (key != null) { m4640(f4313.get(key),..) }
   else { default-coords }`. When onlineData is absent (no server), f4313.get(key)
   is null and the site would do nothing -> insert a probe right after the key
   null-check: if map.get(key) == null, branch to the default-coords branch.
   The probe uses one free register (vTMP) and leaves the receiver register intact.
4. ??site (variant B, pass 7): inline map-get + isEmpty-gate shape where the
   single-line null guard FAILED on-device (VerifyError [0x358]: the default
   label re-reads v5 as the WAYPOINT OBJECT).  Correct variant B = save/restore
   register: save v5 into v19 (= p1, dead after 281362) at the region label,
   `if-eqz v5, :Lprobe_vb` after the check-cast, and `:Lprobe_vb` +
   `move-object/from16 v5, v19` fall-into the default label.
5. m4626 (?? pass 8): tree_probe N1 ??m4402() (`dumpsys window | grep
   mFocusedApp`, uid 10062 = Permission Denial) returns null forever -> the
   focus check always takes the MISMATCH branch (log + startActivity + t0
   reset every 1s) whose only exit is `goto :goto_6e` (sleep+loop), so the
   match branch ??the C0755.m3928 (cmd-101 plugin) poll ??never runs and
   @lmv3eng traffic is zero.  Fix = delete that one `goto` so the mismatch
   branch FALLS THROUGH into :cond_58 (the match branch): every iteration
   keeps its original work AND now also polls m3928.  Pure fall-through ->
   no register/type changes -> verifier-safe.
 6. pass 9 (patch #34): ball overlay on the SERVICE path ??three edits:
    (a) FloatingViewService$廜? heartbeat false -> System.exit(0) is the
        pure-service killer: on the service-only path prog1/launch (called
        from MainActivity) never primed libhelper's auth state, so the
        1-Hz $廜?TimerTask (schedule delay 0!) gets heartbeat()==false at
        +0.3-0.6 s and exits the whole process ??taking the ball window
        (added moments earlier by super.onCreate -> m7051/?? down with it;
        AMS restart-backoff (1740 -> 6960 ms) then gives up ("Bringing down
        service while still waiting for start foreground").  nop the exit ->
        false = return-void = service + ball live.  Activity path: heartbeat
        TRUE (launch primed) -> the exit never fires -> unchanged.  (The old
        revert rationale "exit(0) = re-inject trigger" was disproved later:
        plugin_init_analysis "Patch#26 ??? 6444 -> ??auth/re-inject
        閫貊"; libload_analysis concurs.)
    (b) FloatingViewService.onStartCommand: ball-window safety net ??if the
        superclass window setup never ran (the initialize()==false early
        return leaves f8942/滶?null; m7036/? would then NPE), run m7051/??)
        here so the ball is added unconditionally at start; normal path
        f8942 != null -> skip (activity path unchanged).  iget + if-nez +
        invoke-virtual: no new register types -> verifier-safe (both merge
        paths carry v0 : Landroid/view/ViewGroup;).
    (c) FloatingViewService.onCreate: call MainActivity.launch(Context)Z
        (the prog1 native load gate) BEFORE initialize() ??the pure-service
        word-checker exits 173 when launch never primed libhelper's state
        (strace-proven; the surviving 2608 generation = MainActivity+service).
        Result discarded, both invokes share v0 -> verifier-safe.
  7. pass 11 (patch #35, pump-fix): m4650 (蒬?)Z) gate bypass ??the pump
     starts within ~1 s of ?單?? instead of after a ~3.5 min native hang:
     run() gates the whole bot loop behind m4650(), whose first instruction
     sequence is AuthService.sendAuthSync (libhelper native).  On this
     device the auth host (196.18.172.53:14818) is SYN_SENT-dead, so the
     native ppoll POLLOUT retry loop blocks Thread-6 (the C0882 pump thread)
     for ~3.5 min; when its budget finally returns, the FIRST script-loop
     native VM resume (m4626 fall-through -> C0755.m3928 -> prog5
     nativeSendRequest) hits libhelper's resume-verdict gate (verdict word
     != 2) and the thread issues exit_group(173) ??killing the process with
     the pump still one syscall short of its first @lmv3eng request
     (strace-proven: the C0882 thread's tid = exit_group(173) at 3:33 after
     ?單??; hunt_lines.md 禮4/禮7 "the pump never starts").  Fix = insert
     `const/4 v0, 0x1; return v0` at the top of 蒬?)Z so the gate returns
     TRUE immediately (pass 1 already made every m4650 failure path true;
     f4313 stays empty and the pass-3 probes supply default coords).  The
     original body (sendAuthSync + expire/onlineData checks + putAll) stays
     below as unreachable dead code ??one insert, no register/type changes
     at any reachable label -> verifier-safe.  Idempotent via a # pass11a
     marker comment.
8. pass 12 (sites6_analysis.md 禮3): reshaped gate probe for the two ????   Boolean-merge sites (gate@254212/257878, walk call@254298/257964).  The
   pass-2 probe clobbered v5 (= 舕?膍? Boolean) -> device VerifyError [0x2EC]
   "register v5 has type Boolean but expected Reference: java.lang.Object"
   at the :cond_38b merge (gate-false edge carries Boolean, the probe's
   move-result-object v5 adds a Reference:Object edge).  Reshape (option C):
   leave v5 untouched; probe with the REAL waypoint key -- p1.??), the same
   String the walk block (:cond_309) computes into v6 -- reusing v6 as the
   probe scratch (dead across the probe window: 舕?consumed 膍?from v6 before
   the gate; the distance arm and the walk block rewrite v6 before reading).
   Result re-checked with `if-eqz v6, :Lprobe6`; :Lprobe6 = new label
   immediately before the ldef label (falls through).  Verifier: v5's
   edge-type set unchanged; v6 at :cond_38b joins the original {Int, String}
   merge with Object (supertype of the existing String edge); :goto_20 has a
   single goto edge; every downstream v6 read is preceded by a write.
   Offline (f4313 empty): get == null -> :Lprobe6 -> ldef = the same exit as
   walk(null) (膋?returns false on null p1 @271298).  Online: get != null ->
   fall-through -> original behavior (2 extra invokes/iteration; key
   double-compute has the 蓎?variant-B precedent @281678+281702).
9. pass 16/16b (canvas_probe.md 禮4, modal_live.md): live-modal refresh ??   after the ??String,String) log-writer's Handler.post site in
   FloatingViewService.smali, a visibility-gated refresh: if the cached
   log-modal view ??!= null and getVisibility() == VISIBLE (0), post a
   runnable (new class 膇??? mirrors the overlay runnable 膇??? that re-checks
   ??visibility ON THE UI THREAD and re-runs the ??populate (addAll(聜? ->
   reverse -> join -> setText -> setVisibility(0)), so an OPEN ?亦????亥?
   modal shows newly appended 聜?lines WITHOUT a reopen.  v1 pass-16 called
   ??INLINE on the bot thread -> device CalledFromWrongThreadException
   (EditText.setText -> requestLayout -> ViewRootImpl.checkThread) which also
   killed the pump thread; the post-to-UI-thread shape is what the overlay
   strip's own runnable already proves safe.  Reuses the dead locals
   v1/v2/v3 + the still-dead-after-use Handler v0 -> no .registers bump
   (budget 7 kept); straight-line insert between post and return-void -> no
   label merges; marker-guarded (`# pass16b` / `:Lmodal_live_end`) for
    idempotency; the runnable class file is written deterministically.
10. pass 17 (modal_drop_fix.md, soak_final30 R1): the cycle/supply UI rebuild
    DROPS the open ???亥? modal (4?/30 min, shots s30_m_drop*).  The modal view
    ??is a child of the panel-window root ??(built once per service onCreate by
    嵿?)??(inflater)??()); nothing on the bot-driven path touches ??s visibility,
    and at the drop moments the panel window leaves the front of the hierarchy
    while the ball window lives ??so the drop is the REBUILD hiding/detaching the
    window chain (or tearing the service down), not a modal-level dismiss.
    Fix, three mechanisms all covered:
    (a) static 廎?Z mirrors ??s open state; onDestroy captures it (pass17b),
        onCreate re-shows + re-populates the rebuilt modal from it (pass17c,
        runnable 膇??? ??survives a service teardown/recreate;
    (b) the pass-16b refresh runnable 膇? (rewritten, pass17d) additionally
        REPAIRS the chain when the modal should be open but the cycle hid or
        detached it: ??GONE -> setVisibility(0); ??detached from WindowManager
        -> re-add with 玼/聜? ??detached from ??-> re-add MATCH_PARENT; then ??        re-populates.  The cycle's own ?單蝯?/??/鋆策 appends post the
        runnable, so the repair lands within one append of the rebuild.
    Register budgets: onDestroy 2->3; onCreate 14 (v0-v2, written before any
    read after the merge label); 膇? run() 4->7; 膇? run() 3.  Verifier-safe:
    every merge label's registers are rewritten before read on every edge.
     Marker-guarded (`# pass17a/b/c`); the runnable files are written
     deterministically (also repairs the tree where the 16b runnable file went
     missing while the hook still references it).
11. pass 18 (r3_star_fix.md, soak_final30 residual R3): while the ???亥? modal
    is OPEN the ball's star is SWALLOWED ??the panel window (root ?? 玼 lp =
    MATCH_PARENT x MATCH_PARENT, gravity 0x33, flags 0x420, OVERLAY_TYPE 0x7d2
    added AFTER the ball window in 嵿?)) sits ABOVE the ball window (漟? ??lp =
    WRAP_CONTENT, flags 0x8) and its content ??the modal root RelativeLayout
    (popup_log_history: fill_parent + clickable + focusable) ??consumes every
    touch in the ball region [1232,172][1280,369].  FLAG_NOT_TOUCH_MODAL (0x20)
    is already in the panel lp (0x420) but useless: the window is full-screen,
    nothing is "outside" it.  Fix = Z-order bump (candidate (c)):
    (a) pass18a ????(the ONLY modal-VISIBLE writer; the pass-16b/17 repair and
        restore runnables also call it) appends, after ??setVisibility(0):
        remove+add the ball window 漟?(same ??lp) so it lands at the TOP of the
        window stack => the star tap reaches the ball menu (??expand) while
        the modal stays open;
    (b) pass18b ??? (the ONLY modal-GONE writer, a STATIC bridge with no this)
        appends, after ??setVisibility(8): remove+add the panel window ??(玼 lp)
        so the original Z-order (panel above ball) is restored on close =>
        choreography unchanged.  Needs a service reference: pass18c adds the
        static field 廎?(mirror) and pass18d sets it in ??) (the modal builder,
        once per service generation).
    Register budgets: ??keeps .registers 4 (v0/v1 free scratch, v3 = the dead
    p1 after setText, v2 = p0 live); ? 2->3 (v0/v1 = dead args after
    setVisibility, v2 = mirror).  Merge labels :Lr3a_bump/:Lr3a_end/:Lr3b_add/
    :Lr3b_end read no register, or are rewritten before read on every edge.
    Marker-guarded (`# pass18a/b/c/d`) for idempotency.
"""
import re, io, os, glob as _glob, base64

# --- 261230 re-anchor: tree = out/smali-261230-patched (copy of out/smali-261230); pool re-randomized again.
# 261216 -> 261230 anchor map:
#   main ??鄐?-> 廜???  superclass 漍?鄐?-> ????  walk 膍?-> ??  gate 嶀?-> ??#   m4626 ??-> ??  heartbeat $廘?-> $蒝?  m7177 ????-> ????  dialog 蒺?-> ??  field 屣?-> ??(map 鄏?鄐?-> ????
#   ball 漟?-> ?   ballmethod 嵿?-> 鄐?  panellp 玼 -> ??  balllp ??-> 鉦?  panelroot ??-> 嵽?  WM 聜?-> 蒤?#   getter ??-> 嶈?  FVS writer ??-> ??  populate ??-> ??  close ??-> ?   builder ??-> ??  modal 搨 -> ??#   loglist 膌?-> 聜?  anchor ??Z -> ??Z   runnablepkg 彃?-> 膇?  verpair gRXwisyY -> 5LXaDLcY   m7177key JWBJ47 -> 7jBO1SQC
# (old 1209 -> new 261216):  main class 鄍?埣 -> ??鄐?  walk 膋?-> 膍?
# field ??L嵼?埣 -> 屣?L鄏?鄐?  dialog ?/寣?->? -> ???;->蒺?
# auth gate 蒬?-> 嶀?  m4626 ??-> ??  superclass 漜?埣 -> 漍?鄐?
# ball field 滶?-> 漟?  ball method ??-> 嵿?  heartbeat $廜?-> $廘?
# m7177 class ??漜?-> ????  Key method (old ?? is per-site (pass 12).
ROOT = r'C:\Github\lineageM_agent\heavenm-assistant\out\smali-261230-patched'
PATH = os.path.join(ROOT, '廜?, '??smali')
CHUAN = 'L廜???->??Ljava/lang/String;IZ)Z'
FIELD = 'L廜???->??L????'
GETM = 'L????->get(Ljava/lang/Object;)Ljava/lang/Object;'
HELPER_NAME = '??
HELPER = 'L廜???->%s(L廜???Ljava/lang/Object;)Ljava/lang/Object;' % HELPER_NAME

# --- idempotent rebuild base: restore the main class + heartbeat inner class
# from .orig when present (the old chain did this via Copy-Item in the shell).
HB_PATH_EARLY = os.path.join(ROOT, 'com', 'lineagem', 'botv3',
                             'service', 'FloatingViewService$\u3faa.smali')
for _p in (PATH, HB_PATH_EARLY):
    if os.path.exists(_p + '.orig'):
        io.open(_p, 'w', encoding='utf-8', newline='\n').write(
            io.open(_p + '.orig', encoding='utf-8').read())
    elif os.path.exists(_p):
        io.open(_p + '.orig', 'w', encoding='utf-8', newline='\n').write(
            io.open(_p, encoding='utf-8').read())
        print('orig snapshot created:', _p)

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
msg_calls = []      # ???;->蒺?String)V display calls inside the auth gate (trial dialogs)

MSG = 'L蒧???->??Ljava/lang/String;)V'
# m4650 bounds (new name ??)Z)
m4650_start = m4650_end = None
for i in range(n):
    s = S(i)
    if s.startswith('.method') and '??)Z' in s:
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
    # shape guard for the widened window: the gate's vkey is the map KEY ??    # it must be consumed by the map-get invoke between iget and the call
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
# Shape (??@281721): key=obj.??); isEmpty gate `if-nez vK, :LDEF` -> default on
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
    # 261216: the old hardcoded skip set (call@254298/257964, methods ???? is
    # replaced by SHAPE detection: when the gate's vkey register is written by a
    # PRIMITIVE move-result (Boolean/int feature gate, e.g. the old
    # 舕?I)Z shape) the probe's move-result-object vkey collides with the
    # Boolean edge at the ldef merge -> device VerifyError [0x2EC].  Pass 12
    # re-probes those sites with the walk block's own key register instead.
    _boolean_gate = False
    _k = site['ifeqz'] - 1
    while _k >= 0:
        _t = S(_k)
        if _t.startswith('.line') or _t == '':
            _k -= 1
            continue
        _dm = re.match(r'^(move-result|move-result-object|move-object(?:/from16)?|iget-object(?:/from16)?|const-string(?:/jumbo)?)\s+(v\d+)', _t)
        if _dm and _dm.group(2) == site['vkey']:
            if _dm.group(1) == 'move-result':
                _boolean_gate = True
            break
        _k -= 1
    if _boolean_gate:
        skipped.append((site['ifeqz'], 'verifier Boolean merge (device)', site))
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
    '.method public static final ' + HELPER_NAME + '(L廜???Ljava/lang/Object;)Ljava/lang/Object;',
    '    .registers 3',
    '    iget-object v0, p0, ' + FIELD,
    '    invoke-virtual {v0, p1}, ' + GETM,
    '    move-result-object v0',
    '    return-object v0',
    '.end method',
]
edits.append((first_method, ('INSERT_BEFORE', helper)))

# ---------- pass 5 (moved above apply): offline start fix ??wrap sendAuthSync ----------
# prefs2 finding: the start path's ONLY network call is AuthService.sendAuthSync
# (libcurl statically linked); airplane-OFFLINE curl THROWS through JNI (not ret -1)
# and m4650 sits OUTSIDE run()'s IOException-only try -> throw kills the bot thread
# -> UncaughtExceptionHandler only logs = silent no-op (禮4.7).  Wrap the call so a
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

# ---------- pass 7: variant B CORRECT ??save/restore register (??site) ----------
# The single-line guard (`if-eqz vval, :LDEF` after check-cast) FAILED on-device
# (VerifyError [0x358]): the default label's body re-reads vval as the WAYPOINT
# OBJECT (invoke {v5} -> 漹?)Point x/y), but the map-get result clobbered vval.
# Correct variant B (3 edits at this site):
#   (a) save vval into vTMP right AFTER the region label (:cond_33b), before the
#       first ??invoke ??the save executes on BOTH edges into the default label
#       (gate branch included), so vTMP keeps one consistent type at the merge;
#   (b) after the check-cast: `if-eqz vval, :Lprobe_vb` (offline get == null);
#   (c) before the default label: `:Lprobe_vb` + `move-object vval, vTMP`,
#       fall into the default label.
# vTMP = v19 (= p1, the waypoint param of 蓎?L嵿???漜?)Z): last read @281362,
# dead across the site region 281676-281730 AND for the rest of method 蓎?# (grep: zero \bv19\b refs in 279969-283711; only p0/p1 forms earlier); the
# v18/v19 wide pair is unused; .registers 20 covers v0-v19; move-object/if-eqz
# carry 8-bit register fields (the 15-reg 4-bit cap of invoke does not apply).
# NOTE: smali's PLAIN move-object caps BOTH operands at v15 -> use
# move-object/from16 (dest AA 8-bit, src BBBB 16-bit) for the v19 operands.
for vb in variantB:
    cc = vb['cc']; vval = vb['vval']
    gj, gk, gl, gop = vb['gate']
    ms, me = method_of(gj)
    nregs7 = None
    for j in range(ms, min(n, ms + 4)):
        mm = re.match(r'\.registers (\d+)', S(j))
        if mm:
            nregs7 = int(mm.group(1)); break
    assert nregs7 is not None, 'no .registers on variant-B method'
    np7 = param_count(ms)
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
    # sanity: the instruction right after the label is the key invoke on vval
    # (261216: the old '?? name check -> signature check; the key method
    # differs per site in the new obfuscation layout)
    k = label_idx + 1
    while S(k) == '' or S(k).startswith('.line'):
        k += 1
    assert S(k).startswith('invoke-virtual') and ('{%s}' % vval) in S(k) \
        and '()Ljava/lang/String;' in S(k), S(k)
    # (c) default label index below the call
    ldef_idx = None
    for j in range(vb['call'], me + 1):
        if S(j) == gl:
            ldef_idx = j; break
    assert ldef_idx is not None, 'default label %s not found below call' % gl
    # vTMP selection (261216: dynamic ??the old tree hand-picked v19 = p1 with
    # a manual deadness audit).  Requirements, old-tree semantics:
    #   (i)  zero \bvN\b references in [label_idx .. me]  (no clobber between
    #        save and restore, no read downstream -> no merge conflict);
    #   (ii) when vN is a p-alias (N >= nregs7 - np7): zero \bpK\b references
    #        in [label_idx .. me] either (the alias must be dead too).
    # Highest-numbered candidate wins (closest to the old v19 choice).
    VTMP7 = None
    for cand in range(nregs7 - 1, 0, -1):
        if any(re.search(r'\bv%d\b' % cand, lines[j]) for j in range(label_idx, me + 1)):
            continue
        alias = cand - (nregs7 - np7)
        if alias >= 0 and any(re.search(r'\bp%d\b' % alias, lines[j])
                              for j in range(label_idx, me + 1)):
            continue
        VTMP7 = 'v%d' % cand
        break
    assert VTMP7 is not None, 'no dead vTMP register for variant-B site'
    print('pass7 vTMP = %s (nregs=%d np=%d)' % (VTMP7, nregs7, np7))
    indent = lines[label_idx][:len(lines[label_idx]) - len(lines[label_idx].lstrip())]
    edits.append((label_idx, ('INSERT_AFTER', [indent + 'move-object/from16 %s, %s' % (VTMP7, vval)])))
    edits.append((cc, ('INSERT_AFTER', [indent + 'if-eqz %s, :Lprobe_vb' % vval])))
    edits.append((ldef_idx, ('INSERT_BEFORE', [indent + ':Lprobe_vb',
                                               indent + 'move-object/from16 %s, %s' % (vval, VTMP7)])))
    print('variantB pass7: label@%d save %s<-%s | ifeqz@%d -> :Lprobe_vb | restore@%d %s->%s fall into %s'
          % (label_idx, VTMP7, vval, cc, ldef_idx, vval, VTMP7, gl))

# ---------- pass 8: m4626 (?? ??unconditional m3928 poll (m4402 dumpsys-denial fix) ----------
# tree_probe N1: m4402() (?/寣??? smali_out/?/寣?smali:2729) runs
# `dumpsys window | grep mFocusedApp` through the persistent sh; uid 10062 lacks
# android.permission.DUMP -> "Permission Denial" -> no stdout lines -> m4378()
# false -> m4402 = null forever.  m4626 (鄍?埣.?? then ALWAYS takes the
# `!expected.equals(m4402())` MISMATCH branch: m4538 log + m4386 startActivity +
# t0 reset every 1s, and its only exit is `goto :goto_6e` (sleep+loop) ??which
# SKIPS the match branch :cond_58 that polls C0755.m3928 (cmd-101 plugin query).
# Result: 600s timeout never fires, m3928/m3932/m3955 never called, zero
# @lmv3eng traffic, run-log frozen at ???/????
# FIX (task option b, fall-through variant ??"m3928 polls unconditionally"):
# delete the mismatch branch's `goto :goto_6e` so it falls through into
# :cond_58.  Every iteration keeps its original work (focus check + mismatch
# log + startActivity + t0 reset) AND now also polls m3928.  One deleted line,
# no register/type changes -> verifier-safe.
# WHY NOT the pure if-branch flip (const/4 v3,0x1 => always :cond_58): it kills
# the mismatch branch's startActivity, so once 600s elapse m4505 (am force-stop
# game) fires every second with nothing relaunching the game (force-stop storm).
# Keeping the branch alive leaves the game lifecycle to the manage loop (N3)
# and the t0 reset keeps m4505 dormant ??strictly additive diff.
# WHY NOT "mismatch branch does NOT reset t0" alone: the focus check still
# gates m3928 (never polls); and dropping the t0 reset without a save/restore
# register leaves v1,v2 = String refs -> garbage long -> the 600s compare never
# fires either.
m8_start = m8_end = None
for i in range(n):
    s = S(i)
    if s.startswith('.method') and '??)V' in s:
        m8_start = i
    elif m8_start is not None and s.startswith('.end method'):
        m8_end = i
        break
assert m8_start is not None and m8_end is not None, 'm4626 (?? method not found'
m8_goto = None
for i in range(m8_start + 1, m8_end):
    if S(i) == 'goto :goto_6e':
        m8_goto = i
        break
assert m8_goto is not None, 'mismatch-branch goto :goto_6e not found inside ??
# sanity 1: the instruction above the goto (skip .line/blank) is the t0 reset
k = m8_goto - 1
while S(k) == '' or S(k).startswith('.line'):
    k -= 1
assert S(k) == 'move-result-wide v1', 'unexpected instr above goto: %r' % S(k)
# sanity 2: the match-branch label :cond_58 exists below (the fall-through target)
assert any(S(i) == ':cond_58' for i in range(m8_goto + 1, m8_end)), ':cond_58 not found below goto'
edits.append((m8_goto, ''))
print('pass8 m4626: mismatch-branch goto :goto_6e @%d removed -> falls through into :cond_58 (m3928 poll); t0 reset kept' % m8_goto)

# ---------- pass 12: reshaped gate probe for the ????Boolean-merge sites ----------
# (docstring item 8 + sites6_analysis.md 禮3)  Takes the two pass-2 skips
# whose reason is 'verifier Boolean merge (device)' and re-probes them with
# the REAL key (p1.??)) in the walk block's own key register (v6), leaving
# the gate's Boolean v5 untouched -> no Reference-vs-Boolean edge at the
# ldef merge.  :Lprobe6 = new label right before the ldef label (fall-through).
PASS12_LAB = ':Lprobe6'
# A/B switch: PASS12=0 -> sibling's pre-pass-12 build (the two ????gates stay
# un-probed); default 1 = pass 12 applied.  Used for the device A/B attribution
# (sites6_analysis.md 禮6): the 173 restart loop lives in the start/pump path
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
    geti = None
    for j in range(site['iget'] + 1, call + 1):
        t = S(j)
        if GETM in t and t.startswith('invoke-virtual '):
            m = re.search(r'invoke-virtual\s+\{([^}]*)\}', t)
            ops = [o.strip() for o in m.group(1).split(',')]
            if len(ops) == 2:
                keyreg = ops[1]
            geti = j
            break
    assert keyreg is not None and re.match(r'^v\d+$', keyreg), \
        'no GETM key register for gate@%d' % ifeqz
    # 261216: the key METHOD is per-site (old tree hard-coded p1.??)).
    # Recover it from the walk block's own key computation: the
    # move-result-object keyreg directly above the GETM invoke; the invoke
    # above that is the key call.  The probe reuses that exact invoke (the
    # receiver still holds the waypoint object at the probe point: its last
    # write is at/above the gate ??asserted below).
    assert geti is not None
    mrj = geti - 1
    while mrj > site['iget'] and (S(mrj).startswith('.line') or S(mrj) == ''):
        mrj -= 1
    assert S(mrj).startswith('move-result-object ') \
        and S(mrj).split()[1].rstrip(',') == keyreg, \
        'no move-result-object %s above GETM for gate@%d: %r' % (keyreg, ifeqz, S(mrj))
    kvj = mrj - 1
    while kvj > site['iget'] and (S(kvj).startswith('.line') or S(kvj) == ''):
        kvj -= 1
    assert S(kvj).startswith('invoke-virtual') and '()Ljava/lang/String;' in S(kvj), \
        'no key invoke above move-result for gate@%d: %r' % (ifeqz, S(kvj))
    key_invoke = S(kvj)
    _rm = re.search(r'invoke-virtual(?:/range)?\s+\{([^}]*)\}', key_invoke)
    _ops = [o.strip() for o in _rm.group(1).split(',')]
    _recv = _ops[-1]
    _probe_ok = True
    if not _recv.startswith('p'):
        # receiver register: SAFE only when it is NOT written between the gate
        # and the walk-block key invoke ??then the value at the probe point
        # equals the value at the invoke (the probe calls the key method on
        # the same waypoint object the walk block would).
        _stale = False
        for _j in range(ifeqz + 1, kvj):
            _t = S(_j)
            if _t.startswith('.line') or _t == '':
                continue
            if re.match(r'^(move-result-object|move-object(?:/from16)?|iget-object(?:/from16)?)\s+%s\b' % re.escape(_recv), _t):
                _stale = True
                break
        if _stale:
            _probe_ok = False
            print('pass12 gate@%d: key receiver %s rewritten between gate and key '
                  'invoke - SKIP probe (loose pairing)' % (ifeqz, _recv))
    # keyreg must not be READ between the gate and its next WRITE in the walk
    # block: the probe clobbers keyreg, so a read while still "dirty" would
    # see the probe's value.  (Old ??precedent: v6 was a dead int at the gate
    # and the distance-check block re-wrote v6 before reading it ??dirty-state
    # scan reproduces exactly that audit.)
    if _probe_ok:
        _W12 = re.compile(r'^(move-result-object|move-object(?:/from16)?|move(?:/from16)?|'
                          r'move-wide(?:/from16)?|iget-object(?:/from16)?|iget(?:/from16)?|'
                          r'sget-object(?:/from16)?|sget(?:/from16)?|'
                          r'const(?:-string)?(?:/jumbo|/4|/16|/32|/high16)?)\s+%s\b'
                          % re.escape(keyreg))
        _kr_dirty = True    # probe clobbers keyreg -> dirty until its next write
        _kr_live = None
        for _j in range(ifeqz + 1, mrj):
            _t = S(_j)
            if _t.startswith('.line') or _t == '':
                continue
            if _W12.match(_t):
                _kr_dirty = False
                continue
            if _kr_dirty and re.search(r'\b%s\b' % re.escape(keyreg), _t):
                _kr_live = _j
                break
        if _kr_live is not None:
            _probe_ok = False
            print('pass12 gate@%d: keyreg %s read-while-dirty at %d - SKIP probe'
                  % (ifeqz, keyreg, _kr_live + 1))
    if not _probe_ok:
        continue
    print('pass12 gate@%d key invoke: %s' % (ifeqz, key_invoke))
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
        indent + key_invoke,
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

# ---------- pass 11: m4650 (蒬? gate bypass ??pump starts ~1 s after ?單?? ----------
# See docstring item 7.  Runs in its OWN section AFTER the pass 1-8 edits have
# been applied and written: its insert shifts every later line index, so doing
# it inside the `edits` list would mis-place the pass 1/3/5 edits by the insert
# size (first attempt landed :cond_b6 on a nop and orphaned a move-result).
# Anchor = the 蒬?)Z method header; insert the fast return right after its
# `.registers` directive.  Marker-guarded for idempotency.
import io as _io11
_l11 = _io11.open(PATH, encoding='utf-8').read().split('\n')
PASS11A = False  # 261230: authsrv alive (NAT 196.18.172.53:14818->192.168.8.165:8765) -> let sendAuthSync run + hit it
if not PASS11A:
    print('pass11a: DISABLED - sendAuthSync gate runs normally (authsrv alive)')
elif any('# pass11a' in t for t in _l11):
    print('pass11a: gate bypass already present - skip (idempotent)')
else:
    m11_start = m11_end = None
    for i in range(len(_l11)):
        s = _l11[i].strip()
        if s.startswith('.method') and '??)Z' in s:
            m11_start = i
        elif m11_start is not None and s.startswith('.end method'):
            m11_end = i
            break
    assert m11_start is not None and m11_end is not None, 'm4650 (嶀? method not found'
    m11_reg = None
    for i in range(m11_start + 1, m11_start + 6):
        if _l11[i].strip().startswith('.registers'):
            m11_reg = i
            break
    assert m11_reg is not None, '.registers not found in 嶀?header'
    # sanity: the original first instruction below is the sendAuthSync gate chain
    k = m11_reg + 1
    while k < m11_end and (_l11[k].strip() == '' or _l11[k].strip().startswith('.line')):
        k += 1
    assert 'const-string' in _l11[k], 'unexpected instr after .registers in 嶀? %r' % _l11[k]
    ind = _l11[m11_reg][:len(_l11[m11_reg]) - len(_l11[m11_reg].lstrip())]
    _l11[m11_reg + 1:m11_reg + 1] = [
        '',
        ind + '# pass11a: pump-fix (patch #35) ??skip the blocking sendAuthSync gate.',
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
    print('pass11a: ??)Z fast-true insert after .registers @%d (sendAuthSync gate bypassed)' % m11_reg)

# ---------- pass 4: heartbeat exit-killer ??REVERTED on purpose ----------
# 19:5x finding: exit(0) on heartbeat failure is the RE-INJECT trigger:
# service dies -> FloatingViewService restarts -> re-injects libplugin64 into
# the game process -> 6444 server comes back.  With nop there, the plugin
# server stays down across game restarts (no hunting gate f4266==f7258).
# Keep exit(0); restore $廜?from .orig so the smali matches pristine there.
svc_cands = _glob.glob(os.path.join(ROOT, 'com', 'lineagem', 'botv3', 'service', 'FloatingViewService$*.smali'))
svc = [p for p in svc_cands if p.endswith('\u3faa.smali')]   # FloatingViewService$廘?if svc:
    p = svc[0]
    orig = p + '.orig'
    if not os.path.exists(orig):
        io.open(orig, 'w', encoding='utf-8').write(io.open(p, encoding='utf-8').read())
    io.open(p, 'w', encoding='utf-8').write(io.open(orig, encoding='utf-8').read())
    print('heartbeat exit-killer reverted: yes')  # no p: cp950 stdout can't encode U+1E5C
else:
    print('heartbeat exit-killer: target not found')

# ---------- pass 6: heartbeat offline wrap (FloatingViewService$廜? ----------
# 廜?run(): heartbeat(Context) -> false -> System.exit(0).  Offline the curl native
# THROWS -> kills this handler thread -> UI sync shows ?單蝯? (observed 23:53:29).
# Wrap heartbeat in try/catch Throwable -> on throw: return-void (keep alive).
import shutil
HB = os.path.join(ROOT, 'com', 'lineagem', 'botv3', 'service', 'FloatingViewService$\u3faa.smali')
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
# (a) $廜?heartbeat exit-killer -> nop.  See docstring item 6(a).  Runs AFTER
#     pass 4 (restore $廜?from .orig) and pass 6 (wrap heartbeat in try/catch),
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

# (b) FloatingViewService.onStartCommand ball-window safety net.  If f8942/滶?#     is null (super.onCreate never ran m7051 because initialize() returned
#     false), run m7051/??) here -> the ball + panel windows are added at
#     start; otherwise skip (activity path + normal service path unchanged).
P9B = os.path.join(ROOT, 'com', 'lineagem', 'botv3', 'service',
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
        '    # leaves the ball field (漟? null; the panel opener would NPE) ??add the',
        '    # overlay here.',
        '    iget-object v0, p0, L????->?:Landroid/view/ViewGroup;',
        '',
        '    if-nez v0, :Lball_present',
        '',
        '    invoke-virtual {p0}, L????->鄏?)V',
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
#     0.3-2 s in ??BEFORE super.onCreate/m7051 adds the ball window, so the
#     overlay never materializes on the service-only path.  The activity path
#     survives because MainActivity.onCreate calls launch() FIRST (the load
#     gate that primes libhelper's VM state; the surviving 2608 generation =
#     MainActivity + service).  Calling launch(Context)Z (private static
#     native, prog1) from the service primes the same state; its boolean
#     result is discarded (no extra register ??both invokes take v0 = the
#     application context) -> verifier-safe.  Activity path: launch runs
#     twice (idempotent load gate) ??behavior unchanged.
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

# (d) BALL3P probe logs ??trace the service-path gate chain live:
#     initialize result, stopSelf branch, super.onCreate return, the
#     onStartCommand guard, and m7051/??entry.  Idempotent per file.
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
                  lambda s: s == 'invoke-super {p0}, L????->onCreate()V',
                  None, 'S4', 'onCreate: super.onCreate returned')
    # S5a: before the guard's m7051 call; S5b: after :Lball_present
    _probe_insert(_lp,
                  lambda s: s == 'invoke-virtual {p0}, L????->鄏?)V',
                  None, 'S5a', 'guard: ball field NULL -> m7051')
    _probe_insert(_lp,
                  lambda s: s == ':Lball_present',
                  None, 'S5b', 'guard: reached ball_present')
    _io9.open(P9B, 'w', encoding='utf-8', newline='\n').write('\n'.join(_lp))

# S6: m7051/嵿?entry probe in the superclass (漍?鄐?smali ??not reset by the
#     build chain; idempotent per file).
P9D2 = os.path.join(ROOT, '\u34e2', '\u42df.smali')   # 漍?鄐?smali (superclass)
_l9d = _io9.open(P9D2, encoding='utf-8').read().split('\n')
if any('BALL3P' in _t for _t in _l9d):
    print('probes: superclass already probed - skip')
else:
    _m6 = None
    for _i in range(len(_l9d)):
        if _l9d[_i].strip() == '.method public final 鄏?)V':
            _m6 = _i
            break
    assert _m6 is not None, '嵿?method not found in superclass'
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

# Pass 13 (version gate constant, game 1.8.69 maintenance):
# FloatingViewService version gate compares getPackageInfo(com.gamania.lineagem)
# .versionName against the XOR-decoded constant pair (a-literal ??repeat
# (b-literal), base64).  The NEW 261216 build already ships the pair decoding
# to "1.8.69" (a-literal "5LXaDLcY\n", b-literal "sDvIpPqhWExF2bRrE+z4eki0lUC5
# iMUai8jMjDYWJ9g\n" ??verified in dbg_r26 re-anchor session), so this pass is
# a GUARDED NO-OP: decode-check the pair; only re-derive the a-literal if the
# game bumps the version again.
P13 = os.path.join(ROOT, 'com', 'lineagem', 'botv3', 'service',
                   'FloatingViewService.smali')
_l13 = _io9.open(P13, encoding='utf-8').read().split('\n')

def _dec13(a, b):
    da = base64.b64decode(a.replace('\\n', ''))
    db = base64.b64decode(b.replace('\\n', ''))
    return bytes(x ^ db[i % len(db)] for i, x in enumerate(da))

_ia = None
for _i in range(len(_l13)):
    if '"5LXaDLcY' in _l13[_i]:
        _ia = _i
        break
assert _ia is not None, 'pass13: version a-literal "5LXaDLcY not found in FVS'
_ib = _ia + 1
while _l13[_ib].strip().startswith('.line') or _l13[_ib].strip() == '':
    _ib += 1
_ma = re.search(r'"(.*)"', _l13[_ia])
_mb = re.search(r'"(.*)"', _l13[_ib])
assert _ma and _mb, 'pass13: version literal pair not parseable'
_pt13 = _dec13(_ma.group(1), _mb.group(1)).decode('utf-8', 'replace')
if _pt13 == '1.8.69':
    print('pass13: version constant already 1.8.69 - skip (guarded no-op)')
else:
    _db13 = base64.b64decode(_mb.group(1).replace('\\n', ''))
    _newa = base64.b64encode(bytes(x ^ _db13[i % len(_db13)]
                                   for i, x in enumerate(b'1.8.69'))).decode()
    _l13[_ia] = _l13[_ia][:_ma.start(1)] + _newa + _l13[_ia][_ma.end(1):]
    _io9.open(P13, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l13))
    print('pass13: version constant %s -> 1.8.69' % _pt13)

# ---------- pass 14: m7177 word-checker gate ??re-encode the x86_64 branch ----------
# ????smali method ??)Ljava/lang/String; embeds, per ABI branch,
# enc = b64( sha256hex(libhelper) ??repeat(b64dec(key)) ) ??the word-checker
# gate that compares the decoded hex against the runtime libhelper sha.  The
# crack patches lib/x86_64/libhelper.so (K7 rekey + resume gate + rec bytes)
# -> the x86_64 branch constant must be re-encoded for the PATCHED image
# (native/lib_x86_64_libhelper_261216_v3.so).  The arm64 branch decodes to
# sha256(new arm64 libhelper) already (verified: the crack ships arm64
# unpatched) and the mid branch decodes to the ABI string "x86_64" ??both
# untouched, same as the old 1209 chain.
P14 = os.path.join(ROOT, '\u1186', '\u3048.smali')   # ????smali (m7177)
_l14 = _io9.open(P14, encoding='utf-8').read().split('\n')
_KEY14 = '7jBO1SQCkeC3glndpM9dlUmMGIaDGXvI4E1bq6aPdIk='
_ki14 = None
for _i in range(len(_l14)):
    if _KEY14 in _l14[_i]:
        _ki14 = _i
        break
assert _ki14 is not None, 'pass14: x86_64 branch key literal not found'
_ei14 = _ki14 - 1
while _l14[_ei14].strip().startswith('.line') or _l14[_ei14].strip() == '':
    _ei14 -= 1
_me14 = re.search(r'"(.*)"', _l14[_ei14])
assert _me14, 'pass14: no quoted enc literal above the key: %r' % _l14[_ei14]
_sha14 = __import__('hashlib').sha256(
    open(r'C:\\Github\\lineageM_agent\\lineagem-botv3-crack\native\lib_x86_64_libhelper_261216_v3.so', 'rb').read()).hexdigest().encode()
_ks14 = base64.b64decode(_KEY14)
_new14 = base64.b64encode(bytes(x ^ _ks14[i % len(_ks14)]
                                for i, x in enumerate(_sha14))).decode()
# round-trip verify before writing
_da14 = base64.b64decode(_new14)
assert bytes(x ^ _ks14[i % len(_ks14)] for i, x in enumerate(_da14)) == _sha14
if _me14.group(1).replace('\\n', '') == _new14:
    print('pass14: m7177 enc constant already re-encoded - skip (idempotent)')
else:
    _l14[_ei14] = _l14[_ei14][:_me14.start(1)] + _new14 + _l14[_ei14][_me14.end(1):]
    _io9.open(P14, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l14))
    print('pass14: m7177 x86_64 enc re-encoded @line %d (sha256 %s...)' % (_ei14 + 1, _sha14.decode()[:16]))

# ---------- pass 15: MainActivity.launch private -> public ----------
# pass 9c (FVS onCreate priming) invokes Lcom/lineagem/botv3/MainActivity;
# ->launch(Landroid/content/Context;)Z from the SERVICE class ??the method is
# `private static native` in the new build (same as the old tree before the
# old crack made it public).  Verifier needs the wider visibility.
P15 = os.path.join(ROOT, 'com', 'lineagem', 'botv3', 'MainActivity.smali')
_l15 = _io9.open(P15, encoding='utf-8').read().split('\n')
_f15 = False
for _i in range(len(_l15)):
    _t15 = _l15[_i].strip()
    if _t15.startswith('.method ') and ' launch(Landroid/content/Context;)Z' in _t15:
        _f15 = True
        if _t15.startswith('.method private'):
            _l15[_i] = _l15[_i].replace('private', 'public', 1)
            _io9.open(P15, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l15))
            print('pass15: MainActivity.launch private -> public @line %d' % (_i + 1))
        else:
            print('pass15: MainActivity.launch already public - skip (idempotent)')
        break
assert _f15, 'pass15: launch(Landroid/content/Context;)Z not found in MainActivity.smali'

# ---------- pass 16: live-modal refresh ??the ?亦????亥? modal updates while open ----------
# canvas_probe.md 禮4: the run-log modal (EditText edt_log_history inside the
# cached view ?? built by ??@60455) is a click-time SNAPSHOT ??the only
# populate path is ??View) @69386, called once per btn_view_log click
# (??@23450).  The bot-loop writer ??String,String) @41900 appends to 聜?# synchronously (cap 1000) and posts the overlay-strip-only runnable
# (膇???-> 漹?-> 蓂?@66568 touches tv_log, never the modal), so an open modal
# freezes at its open time by design (modal_live.md task).
# FIX (pass 16b): insert the hook AFTER the Handler.post site inside ????if
# ??!= null and ??getVisibility() == VISIBLE (0), POST a runnable (new class
# 膇??? mirroring the overlay runnable 膇??? onto the main looper; the runnable
# re-checks ??visibility ON THE UI THREAD (the user may have closed the modal
# between post and run) and then re-runs the ??populate.  v1 pass-16 called
# ??INLINE on the bot thread -> device CalledFromWrongThreadException
# (EditText.setText -> checkForRelayout -> requestLayout ->
# ViewRootImpl.checkThread; ml3 @16:09:04, and the throw also killed the pump
# thread).  The post-to-UI-thread shape is exactly what the overlay strip's
# own runnable (膇? -> 漹?-> 蓂? already proves safe on this build.
# Register budget: ??is .registers 7 (v0-v3 locals; v4-v6 = p0/p1/p2).  After
# the original post invoke, v0 (Handler) is still dead-but-valid and v1/v2/v3
# (Runnable/String/StringBuilder) are dead: the hook reuses v0 as the Handler
# and v1/v2/v3 as scratch (view / visibility int / new runnable) -> NO
# .registers bump, no new v-range.  Verifier-safe: straight-line insert
# between post and return-void (the only branch in ??is :cond_10 above, no
# join at the insert point); every scratch register is rewritten before any
# read on every edge (the label sits before return-void, which reads nothing).
# Idempotent: '# pass16b' comment marker; a leftover v1 block ('# pass16:') is
# removed and replaced; the runnable class file is written deterministically.
import io as _io16
P16 = os.path.join(ROOT, 'com', 'lineagem', 'botv3', 'service',
                   'FloatingViewService.smali')
RUN16 = os.path.join(ROOT, '\u39ed', '\u133c.smali')   # 膇???smali (same pkg dir as the overlay runnable 膇?)
_M16 = ':Lmodal_live_end'
_l16 = _io16.open(P16, encoding='utf-8').read().split('\n')
if any('# pass16b' in t for t in _l16):
    print('pass16b: UI-thread modal hook already present - skip (idempotent)')
else:
    # remove a leftover v1 inline block (comment .. label) if present
    _s16 = _e16 = None
    for _i in range(len(_l16)):
        if _l16[_i].lstrip().startswith('# pass16:'):
            _s16 = _i
        if _l16[_i].strip() == _M16 and _s16 is not None:
            _e16 = _i
            break
    if _s16 is not None and _e16 is not None:
        del _l16[_s16:_e16 + 1]
        print('pass16: removed v1 inline block (lines %d..%d)' % (_s16 + 1, _e16 + 1))
    POST16 = 'invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z'
    m16s = m16e = None
    for i in range(len(_l16)):
        s = _l16[i].strip()
        if s.startswith('.method') and '??Ljava/lang/String;Ljava/lang/String;)V' in s:
            m16s = i
        elif m16s is not None and s == '.end method':
            m16e = i
            break
    assert m16s is not None and m16e is not None, 'pass16: writer ??method not found'
    p16 = None
    for i in range(m16s + 1, m16e):
        if _l16[i].strip() == POST16:
            p16 = i
            break
    assert p16 is not None, 'pass16: Handler.post site not found inside ??
    # sanity: the next non-.line instruction after the post is return-void
    k = p16 + 1
    while k < m16e and (_l16[k].strip() == '' or _l16[k].strip().startswith('.line')):
        k += 1
    assert _l16[k].strip() == 'return-void', \
        'pass16: unexpected instr after post: %r' % _l16[k]
    # register-budget check: the method must be .registers 7 (v0-v3 dead after
    # the post invoke) ??otherwise the reuse would collide with live registers.
    _regs16 = None
    for j in range(m16s + 1, min(m16s + 5, m16e)):
        mm = re.match(r'\.registers (\d+)', _l16[j].strip())
        if mm:
            _regs16 = int(mm.group(1))
            break
    assert _regs16 == 7, 'pass16: unexpected .registers %s in ?? % _regs16
    ind = '    '
    _l16[p16 + 1:p16 + 1] = [
        '',
        ind + '# pass16b: live-modal refresh (canvas_probe.md 禮4) ??when the cached',
        ind + '# log-modal view ??is VISIBLE (modal open), post the 膇???runnable',
        ind + '# onto the main looper; it re-checks visibility on the UI thread and',
        ind + '# re-runs the ??populate so the open modal shows new 聜?lines',
        ind + '# without a reopen.  v0 = the Handler the original post just used',
        ind + '# (dead after it); v1/v2/v3 = dead locals (Runnable/String/',
        ind + '# StringBuilder) -> no .registers bump (budget 7 kept);',
        ind + '# straight-line, no merges.',
        ind + 'iget-object v1, p0, Lcom/lineagem/botv3/service/FloatingViewService;->??Landroid/view/View;',
        '',
        ind + 'if-eqz v1, :Lmodal_live_end',
        '',
        ind + 'invoke-virtual {v1}, Landroid/view/View;->getVisibility()I',
        '',
        ind + 'move-result v2',
        '',
        ind + 'if-nez v2, :Lmodal_live_end',
        '',
        ind + 'new-instance v3, L膇???',
        '',
        ind + 'invoke-direct {v3, p0}, L膇???-><init>(Lcom/lineagem/botv3/service/FloatingViewService;)V',
        '',
        ind + 'invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z',
        '',
        ind + ':Lmodal_live_end',
    ]
    _io16.open(P16, 'w', encoding='utf-8', newline='\n').write('\n'.join(_l16))
    print('pass16b: UI-thread modal hook inserted after post @%d (writer method [%d..%d])'
          % (p16 + 1, m16s + 1, m16e + 1))
    # the runnable class (deterministic content -> idempotent by overwrite)
    _run16 = [
        '.class public final synthetic L膇???',
        '.super Ljava/lang/Object;',
        '.source "SourceFile"',
        '',
        '# interfaces',
        '.implements Ljava/lang/Runnable;',
        '',
        '',
        '# instance fields',
        '.field public final synthetic ?:Lcom/lineagem/botv3/service/FloatingViewService;',
        '',
        '',
        '# direct methods',
        '.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;)V',
        '    .registers 2',
        '',
        '    invoke-direct {p0}, Ljava/lang/Object;-><init>()V',
        '',
        '    iput-object p1, p0, L膇???->?:Lcom/lineagem/botv3/service/FloatingViewService;',
        '',
        '    return-void',
        '.end method',
        '',
        '',
        '# virtual methods',
        '.method public final run()V',
        '    .registers 4',
        '',
        '    # pass16b: UI-thread modal refresh ??re-check ??visibility on the UI',
        '    # thread (the bot-thread hook posted us; the modal may have been',
        '    # closed in between), then re-run the ??snapshot populate (addAll(聜?',
        '    # -> reverse(copy) -> join -> setText -> setVisibility(0)).  setText/',
        '    # requestLayout now run on the view-hierarchy thread ??the',
        '    # CalledFromWrongThread fix (the click path ??>??was always UI-side).',
        '    iget-object v0, p0, L膇???->?:Lcom/lineagem/botv3/service/FloatingViewService;',
        '',
        '    iget-object v1, v0, Lcom/lineagem/botv3/service/FloatingViewService;->??Landroid/view/View;',
        '',
        '    if-eqz v1, :Lmlr_end',
        '',
        '    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I',
        '',
        '    move-result v2',
        '',
        '    if-nez v2, :Lmlr_end',
        '',
        '    invoke-virtual {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->??Landroid/view/View;)V',
        '',
        '    :Lmlr_end',
        '    return-void',
        '.end method',
        '',
    ]
    _io16.open(RUN16, 'w', encoding='utf-8', newline='\n').write('\n'.join(_run16))
    print('pass16b: runnable class written ->', RUN16)

# ---------- pass 17: modal-drop-fix ??the cycle/supply UI rebuild drops the open modal ----------
# See docstring item 10 (modal_drop_fix.md).  Anchors are content-based (the
# file is .orig-restored at the top of this script, so line numbers shift).
import io as _io17
P17 = os.path.join(ROOT, 'com', 'lineagem', 'botv3', 'service',
                   'FloatingViewService.smali')
RUN17D = os.path.join(ROOT, '\u39ed', '\u133c.smali')   # 膇???(16b runnable, extended)
RUN17C = os.path.join(ROOT, '\u39ed', '\u133d.smali')   # 膇???(case-A restore runnable)
SVC17 = 'Lcom/lineagem/botv3/service/FloatingViewService;'
ARW17 = SVC17 + '->'          # field/method reference prefix (class name + ARROW)
FLAG17 = ARW17 + '廎?Z'


def _r17():
    return _io17.open(P17, encoding='utf-8').read().split('\n')


def _w17(l):
    _io17.open(P17, 'w', encoding='utf-8', newline='\n').write('\n'.join(l))


# (a) static flag field -------------------------------------------------------
_l17 = _r17()
if any(t.strip() == '.field public static 廎?Z' for t in _l17):
    print('pass17a: flag field already present - skip (idempotent)')
else:
    _fa = None
    for _i in range(len(_l17)):
        if _l17[_i].strip() == '.field public ??Z':
            _fa = _i
            break
    assert _fa is not None, 'pass17a: anchor field ??Z not found'
    _l17[_fa + 1:_fa + 1] = [
        '',
        '# pass17a: modal-drop-fix ??static mirror of the open-modal state;',
        '# survives a service teardown/recreate (the cycle window rebuild).',
        '.field public static 廎?Z',
    ]
    _w17(_l17)
    print('pass17a: static flag field inserted after ??Z @%d' % (_fa + 2))

# (b) onDestroy capture -------------------------------------------------------
_l17 = _r17()
if any('# pass17b' in t for t in _l17):
    print('pass17b: onDestroy capture already present - skip (idempotent)')
else:
    _sup = None
    for _i in range(len(_l17)):
        if _l17[_i].strip() == 'invoke-super {p0}, L????->onDestroy()V':
            _sup = _i
            break
    assert _sup is not None, 'pass17b: super.onDestroy anchor not found'
    _hd = _sup
    while not _l17[_hd].strip().startswith('.method'):
        _hd -= 1
    _rg = None
    for _j in range(_hd, min(_hd + 6, len(_l17))):
        _m = re.match(r'\s*\.registers (\d+)', _l17[_j])
        if _m:
            _rg = _j
            break
    assert _rg is not None and _l17[_rg].strip() == '.registers 2', \
        'pass17b: unexpected onDestroy .registers: %r' % (_l17[_rg] if _rg else None)
    _l17[_rg] = _l17[_rg].replace('.registers 2', '.registers 3')
    _l17[_sup + 1:_sup + 1] = [
        '',
        '    # pass17b: modal-drop-fix ??capture the open-modal state at teardown',
        '    # so a service recreate (window rebuild) re-shows + re-populates the',
        '    # ???亥? modal in onCreate (pass17c): static 廎?mirrors ??visibility.',
        '    iget-object v0, p0, ' + ARW17 + '??Landroid/view/View;',
        '',
        '    if-eqz v0, :Lmd_cap_end',
        '',
        '    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I',
        '',
        '    move-result v1',
        '',
        '    if-nez v1, :Lmd_cap_false',
        '',
        '    const/4 v0, 0x1',
        '',
        '    sput-boolean v0, ' + FLAG17,
        '',
        '    goto :Lmd_cap_end',
        '',
        '    :Lmd_cap_false',
        '    const/4 v0, 0x0',
        '',
        '    sput-boolean v0, ' + FLAG17,
        '',
        '    :Lmd_cap_end',
    ]
    _w17(_l17)
    print('pass17b: onDestroy capture inserted after super.onDestroy @%d (.registers 2->3)'
          % (_sup + 1))

# (c) onCreate restore trigger ------------------------------------------------
_l17 = _r17()
if any('# pass17c' in t for t in _l17):
    print('pass17c: onCreate restore trigger already present - skip (idempotent)')
else:
    _sup = None
    for _i in range(len(_l17)):
        if _l17[_i].strip() == 'invoke-super {p0}, L????->onCreate()V':
            _sup = _i
            break
    assert _sup is not None, 'pass17c: super.onCreate anchor not found'
    _l17[_sup + 1:_sup + 1] = [
        '',
        '    # pass17c: modal-drop-fix ??if a previous generation of this service',
        '    # died (onDestroy, pass17b) with the ???亥? modal OPEN (static 廎?,',
        '    # re-show + re-populate the freshly rebuilt modal (the cycle rebuild\'s',
        '    # window teardown drops it; a new instance\'s ??starts GONE).',
        '    sget-boolean v0, ' + FLAG17,
        '',
        '    if-eqz v0, :Lmd_restore_skip',
        '',
        '    new-instance v0, L膇???',
        '',
        '    invoke-direct {v0, p0}, L膇???-><init>(' + SVC17 + ')V',
        '',
        '    new-instance v1, Landroid/os/Handler;',
        '',
        '    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;',
        '',
        '    move-result-object v2',
        '',
        '    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V',
        '',
        '    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z',
        '',
        '    :Lmd_restore_skip',
    ]
    _w17(_l17)
    print('pass17c: onCreate restore trigger inserted after super.onCreate @%d'
          % (_sup + 1))

# (d) the extended pass-16b runnable 膇???(deterministic rewrite) --------------
# Repair chain when the modal SHOULD be open (??visibility 0) but the cycle
# hid/detached its window: ??GONE -> VISIBLE; ??detached -> re-add (玼/聜?;
# ??detached -> re-add MATCH_PARENT; then ??re-populates.  v0 service, v1 ??
# v2 vis, v3 ?? v4/v5 scratch -> .registers 7; every merge label's registers
# are rewritten before read on every edge (v4 at :Lmlr_win/:Lmlr_check2 is
# overwritten by move-result-object; the :Lmlr_fill2 merge reads none).
_run17d = [
    '.class public final synthetic L膇???',
    '.super Ljava/lang/Object;',
    '.source "SourceFile"',
    '',
    '# interfaces',
    '.implements Ljava/lang/Runnable;',
    '',
    '',
    '# instance fields',
    '.field public final synthetic ?:' + SVC17,
    '',
    '',
    '# direct methods',
    '.method public synthetic constructor <init>(' + SVC17 + ')V',
    '    .registers 2',
    '',
    '    invoke-direct {p0}, Ljava/lang/Object;-><init>()V',
    '',
    '    iput-object p1, p0, L膇???->?:' + SVC17,
    '',
    '    return-void',
    '.end method',
    '',
    '',
    '# virtual methods',
    '.method public final run()V',
    '    .registers 7',
    '',
    '    # pass16b: UI-thread modal refresh ??re-check ??visibility on the UI',
    '    # thread (the bot-thread hook posted us; the modal may have been',
    '    # closed in between), then re-run the ??snapshot populate.',
    '    # pass17d: cycle-rebuild drop repair ??when the modal SHOULD be open',
    '    # but the rebuild hid/detached its window chain (panel root ??GONE,',
    '    # ??detached from WindowManager, or the modal detached from ??,',
    '    # re-show + re-attach BEFORE refilling.',
    '    iget-object v0, p0, L膇???->?:' + SVC17,
    '',
    '    iget-object v1, v0, ' + ARW17 + '??Landroid/view/View;',
    '',
    '    if-eqz v1, :Lmlr_end',
    '',
    '    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I',
    '',
    '    move-result v2',
    '',
    '    if-nez v2, :Lmlr_end',
    '',
    '    invoke-virtual {v0}, L????->嶈?)Landroid/view/ViewGroup;',
    '',
    '    move-result-object v3',
    '',
    '    if-eqz v3, :Lmlr_fill2',
    '',
    '    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I',
    '',
    '    move-result v4',
    '',
    '    if-eqz v4, :Lmlr_win',
    '',
    '    const/4 v5, 0x0',
    '',
    '    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V',
    '',
    '    :Lmlr_win',
    '    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;',
    '',
    '    move-result-object v4',
    '',
    '    if-eqz v4, :Lmlr_cont',
    '',
    '    goto :Lmlr_check2',
    '',
    '    :Lmlr_cont',
    '    iget-object v4, v0, L????->??Landroid/view/WindowManager$LayoutParams;',
    '',
    '    iget-object v5, v0, L????->蒤?Landroid/view/WindowManager;',
    '',
    '    invoke-interface {v5, v3, v4}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V',
    '',
    '    :Lmlr_check2',
    '    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;',
    '',
    '    move-result-object v4',
    '',
    '    if-eqz v4, :Lmlr_readd',
    '',
    '    goto :Lmlr_fill2',
    '',
    '    :Lmlr_readd',
    '    new-instance v4, Landroid/view/ViewGroup$LayoutParams;',
    '',
    '    const/4 v5, -0x1',
    '',
    '    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V',
    '',
    '    invoke-virtual {v3, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V',
    '',
    '    :Lmlr_fill2',
    '    invoke-virtual {v0, v1}, ' + ARW17 + '??Landroid/view/View;)V',
    '',
    '    :Lmlr_end',
    '    return-void',
    '.end method',
    '',
]
_io17.open(RUN17D, 'w', encoding='utf-8', newline='\n').write('\n'.join(_run17d))
print('pass17d: extended UI-thread modal runnable written ->', RUN17D)

# (e) the case-A restore runnable 膇???(deterministic write) --------------------
_run17c = [
    '.class public final synthetic L膇???',
    '.super Ljava/lang/Object;',
    '.source "SourceFile"',
    '',
    '# interfaces',
    '.implements Ljava/lang/Runnable;',
    '',
    '',
    '# instance fields',
    '.field public final synthetic ?:' + SVC17,
    '',
    '',
    '# direct methods',
    '.method public synthetic constructor <init>(' + SVC17 + ')V',
    '    .registers 2',
    '',
    '    invoke-direct {p0}, Ljava/lang/Object;-><init>()V',
    '',
    '    iput-object p1, p0, L膇???->?:' + SVC17,
    '',
    '    return-void',
    '.end method',
    '',
    '',
    '# virtual methods',
    '.method public final run()V',
    '    .registers 3',
    '',
    '    # pass17c companion: post-teardown modal restore ??static 廎?says the',
    '    # previous generation died (onDestroy) with the ???亥? modal open;',
    '    # ??re-shows + re-populates the freshly built modal (onCreate).',
    '    iget-object v0, p0, L膇???->?:' + SVC17,
    '',
    '    sget-boolean v1, ' + FLAG17,
    '',
    '    if-eqz v1, :Lmd_restore_end',
    '',
    '    iget-object v1, v0, ' + ARW17 + '??Landroid/view/View;',
    '',
    '    if-eqz v1, :Lmd_restore_end',
    '',
    '    invoke-virtual {v0, v1}, ' + ARW17 + '??Landroid/view/View;)V',
    '',
    '    :Lmd_restore_end',
    '    return-void',
    '.end method',
    '',
]
_io17.open(RUN17C, 'w', encoding='utf-8', newline='\n').write('\n'.join(_run17c))
print('pass17: case-A restore runnable written ->', RUN17C)

# ---------- pass 18: r3-star-fix (soak_final30 residual R3) --------------------
# While the ???亥? modal is OPEN the ball star is swallowed: the panel window
# (?? 玼 lp full-screen, added AFTER the ball in 嵿?)) sits above the ball window
# (漟? ??lp WRAP_CONTENT) and its clickable full-screen modal root consumes the
# touches over the ball region.  Fix = Z-order bump: ??(modal open) re-adds the
# ball window on top; ? (modal close, static bridge) restores via the static 廎?# mirror (pass18c field / pass18d sput in ??.  Marker-guarded for idempotency.
P18 = P17
SVC18 = SVC17
ARW18 = ARW17
MIRROR18 = ARW18 + '廎?' + SVC18


def _r18():
    return _io17.open(P18, encoding='utf-8').read().split('\n')


def _w18(l):
    _io17.open(P18, 'w', encoding='utf-8', newline='\n').write('\n'.join(l))


def _method_bounds(l, sig):
    """Return (start, end) line indices of the .method ... sig ... .end method."""
    st = None
    for i, t in enumerate(l):
        if t.strip().startswith('.method') and sig in t:
            assert st is None, 'pass18: duplicate method %s' % sig
            st = i
        elif st is not None and t.strip() == '.end method':
            return st, i
    assert st is not None, 'pass18: method %s not found' % sig


# (c) static mirror field ------------------------------------------------------
_l18 = _r18()
if any('# pass18c' in t for t in _l18):
    print('pass18c: mirror field already present - skip (idempotent)')
else:
    _fa = None
    for _i in range(len(_l18)):
        if _l18[_i].strip() == '.field public static 廎?Z':
            _fa = _i
            break
    assert _fa is not None, 'pass18c: anchor field 廎?Z (pass17a) not found'
    _l18[_fa + 1:_fa + 1] = [
        '',
        '# pass18c: r3-star-fix ??static mirror of this service generation, set',
        '# by ??) (pass18d); read by the STATIC close bridge ? (pass18b) to',
        '# restore the window Z-order when the modal closes (? has no this).',
        '.field public static 廎?' + SVC18,
    ]
    _w18(_l18)
    print('pass18c: mirror field inserted after 廎?Z @%d' % (_fa + 2))

# (d) mirror sput in ??) -------------------------------------------------------
_l18 = _r18()
if any('# pass18d' in t for t in _l18):
    print('pass18d: mirror sput already present - skip (idempotent)')
else:
    _st, _en = _method_bounds(_l18, '??)Landroid/view/View;')
    _rg = None
    for _j in range(_st, min(_st + 6, _en)):
        if _l18[_j].strip().startswith('.registers'):
            _rg = _j
            break
    assert _rg is not None and _l18[_rg].strip() == '.registers 5', \
        'pass18d: unexpected ??.registers: %r' % (_l18[_rg] if _rg else None)
    _l18[_rg + 1:_rg + 1] = [
        '',
        '    # pass18d: r3-star-fix ??mirror this generation into static 廎?so the',
        '    # static close bridge ? (pass18b) can restore the Z-order on close.',
        '    sput-object p0, ' + MIRROR18,
    ]
    _w18(_l18)
    print('pass18d: mirror sput inserted at ??) @%d' % (_rg + 2))

# (a) the Z-order bump inside ??(the only modal-VISIBLE writer) -----------------
_l18 = _r18()
if any('# pass18a' in t for t in _l18):
    print('pass18a: ball-window bump already present - skip (idempotent)')
else:
    _st, _en = _method_bounds(_l18, '??Landroid/view/View;)V')
    _anchor = None
    for _j in range(_st, _en):
        if _l18[_j].strip() == \
                'invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V':
            assert _anchor is None, 'pass18a: multiple setVisibility in ??
            _anchor = _j
    assert _anchor is not None, 'pass18a: ??setVisibility(0) anchor not found in ??
    _l18[_anchor + 1:_anchor + 1] = [
        '',
        '    # pass18a: r3-star-fix ??BUMP the ball window above the panel window',
        '    # while the modal is open: the panel window (full-screen 玼 lp, added',
        '    # AFTER the ball in 嵿?)) covers the ball region and its clickable',
        '    # modal root swallows the star tap.  remove+add re-inserts 漟?at the',
        '    # TOP of the window stack => the ball menu stays reachable while the',
        '    # modal is open.  ? restores the order on close (pass18b).',
        '    iget-object v0, p0, L????->蒤?Landroid/view/WindowManager;',
        '',
        '    if-eqz v0, :Lr3a_end',
        '',
        '    iget-object v1, p0, L????->?:Landroid/view/ViewGroup;',
        '',
        '    if-eqz v1, :Lr3a_end',
        '',
        '    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;',
        '',
        '    move-result-object v0',
        '',
        '    if-eqz v0, :Lr3a_bump',
        '',
        '    iget-object v0, p0, L????->蒤?Landroid/view/WindowManager;',
        '',
        '    invoke-interface {v0, v1}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V',
        '',
        '    :Lr3a_bump',
        '    iget-object v0, p0, L????->蒤?Landroid/view/WindowManager;',
        '',
        '    iget-object v3, p0, L????->鉦?Landroid/view/WindowManager$LayoutParams;',
        '',
        '    invoke-interface {v0, v1, v3}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V',
        '',
        '    :Lr3a_end',
    ]
    _w18(_l18)
    print('pass18a: ball-window bump inserted after ??setVisibility @%d'
          % (_anchor + 1))

# (b) the Z-order restore inside ? (the only modal-GONE writer) ------------------
_l18 = _r18()
if any('# pass18b' in t for t in _l18):
    print('pass18b: panel-window restore already present - skip (idempotent)')
else:
    _st, _en = _method_bounds(_l18, '?(Landroid/view/View;Landroid/view/View;)V')
    _rg = None
    for _j in range(_st, min(_st + 6, _en)):
        if _l18[_j].strip().startswith('.registers'):
            _rg = _j
            break
    assert _rg is not None and _l18[_rg].strip() == '.registers 2', \
        'pass18b: unexpected ? .registers: %r' % (_l18[_rg] if _rg else None)
    _anchor = None
    for _j in range(_st, _en):
        if _l18[_j].strip() == \
                'invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V':
            assert _anchor is None, 'pass18b: multiple setVisibility in ?'
            _anchor = _j
    assert _anchor is not None, 'pass18b: ??setVisibility(8) anchor not found in ?'
    _l18[_rg] = _l18[_rg].replace('.registers 2', '.registers 3')
    _l18[_anchor + 1:_anchor + 1] = [
        '',
        '    # pass18b: r3-star-fix ??RESTORE the Z-order on modal close: the panel',
        '    # window goes back ABOVE the ball window (pass18a bumped the ball on',
        '    # open).  ? is a static bridge (no this) -> the service generation',
        '    # comes from the static 廎?mirror (pass18c/d, set in ??.',
        '    sget-object v2, ' + MIRROR18,
        '',
        '    if-eqz v2, :Lr3b_end',
        '',
        '    iget-object v0, v2, ' + ARW18 + '嵽?Landroid/view/ViewGroup;',
        '',
        '    if-eqz v0, :Lr3b_end',
        '',
        '    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;',
        '',
        '    move-result-object v1',
        '',
        '    if-eqz v1, :Lr3b_add',
        '',
        '    iget-object v1, v2, ' + ARW18 + '蒤?Landroid/view/WindowManager;',
        '',
        '    if-eqz v1, :Lr3b_end',
        '',
        '    invoke-interface {v1, v0}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V',
        '',
        '    :Lr3b_add',
        '    iget-object v1, v2, ' + ARW18 + '蒤?Landroid/view/WindowManager;',
        '',
        '    if-eqz v1, :Lr3b_end',
        '',
        '    iget-object v2, v2, ' + ARW18 + '??Landroid/view/WindowManager$LayoutParams;',
        '',
        '    invoke-interface {v1, v0, v2}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V',
        '',
        '    :Lr3b_end',
    ]
    _w18(_l18)
    print('pass18b: panel-window restore inserted after ? setVisibility @%d '
          '(.registers 2->3)' % (_anchor + 1))
