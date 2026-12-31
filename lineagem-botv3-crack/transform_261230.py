# -*- coding: utf-8 -*-
"""Transform patch_smali_261216.py -> patch_smali_261230.py by re-anchoring the
obfuscation-pool names + tree paths.  Ordered string replacements; idempotent
because the output is regenerated from the 261216 source each run."""
import io
SRC = r'C:\\Github\\lineageM_agent\\lineagem-botv3-crack\patch_smali_261216.py'
DST = r'C:\\Github\\lineageM_agent\\lineagem-botv3-crack\patch_smali_261230.py'
ROOT = r'C:\Github\lineageM_agent\heavenm-assistant\out\smali-261230-patched'

t = io.open(SRC, encoding='utf-8').read()
R = []

# ---- paths / tree root ----
R.append(("PATH = r'C:\\Github\\lineageM_agent\\smali_out_261216\\?\鄐?smali'",
          "ROOT = r'" + ROOT + "'\nPATH = os.path.join(ROOT, '廜?, '??smali')"))
R.append(("os.path.join('smali_out_261216',", "os.path.join(ROOT,"))
R.append(("_glob.glob('smali_out_261216/com/lineagem/botv3/service/FloatingViewService$*.smali')",
          "_glob.glob(os.path.join(ROOT, 'com', 'lineagem', 'botv3', 'service', 'FloatingViewService$*.smali'))"))
R.append(("open(r'native\\lib_x86_64_libhelper_261216_v3.so', 'rb')",
          "open(r'C:\\Github\\lineagem-botv3-crack\\native\\lib_x86_64_libhelper_261216_v3.so', 'rb')"))
# file-path escapes: superclass 漍?鄐?-> ????; m7177 ????-> ????; runnable pkg ??-> 膇?R.append(("'\\u2dae', '\\u0922.smali'", "'\\u34e2', '\\u42df.smali'"))
R.append(("'\\u4128', '\\u1760.smali'", "'\\u1186', '\\u3048.smali'"))
R.append(("'\\u314c', '\\u133c.smali'", "'\\u39ed', '\\u133c.smali'"))
R.append(("'\\u314c', '\\u133d.smali'", "'\\u39ed', '\\u133d.smali'"))

# ---- main class / walk / waypoint field / map / dialog / gates ----
R.append(("L??鄐?", "L廜???"))
R.append(("膍?Ljava/lang/String;IZ)Z", "??Ljava/lang/String;IZ)Z"))
R.append(("->屣?L鄏?鄐?", "->??L????"))
R.append(("L鄏?鄐?->get(Ljava/lang/Object;)Ljava/lang/Object;", "L????->get(Ljava/lang/Object;)Ljava/lang/Object;"))
R.append(("???;->蒺?Ljava/lang/String;)V", "蒧???->??Ljava/lang/String;)V"))
R.append(("嶀?)Z", "??)Z"))
R.append(("??)V", "??)V"))
R.append(("L漍?鄐?", "L????"))

# ---- FVS superclass fields / methods ----
R.append(("漟?Landroid/view/ViewGroup;", "?:Landroid/view/ViewGroup;"))
R.append(("嵿?)V", chr(0x09AE) + "()V"))   # 261230 ball method = U+09AE (not U+092E look-alike)
R.append(("玼:Landroid/view/WindowManager$LayoutParams;", "??Landroid/view/WindowManager$LayoutParams;"))
R.append(("聜?Landroid/view/WindowManager;", "蒤?Landroid/view/WindowManager;"))
R.append(("??Landroid/view/WindowManager$LayoutParams;", "鉦?Landroid/view/WindowManager$LayoutParams;"))
R.append(("??Landroid/view/ViewGroup;", "嵽?Landroid/view/ViewGroup;"))
R.append(("??)Landroid/view/ViewGroup;", "嶈?)Landroid/view/ViewGroup;"))

# ---- heartbeat inner class escape 廘?U+1D4B) -> 蒝?U+3FAA) ----
R.append(("\\u1d4b", "\\u3faa"))

# ---- m7177 x86_64 branch key ----
R.append(("JWBJ47qqkDb4rbEpe6ncVbs3lHcLyDKJ3jIemvGlgJw=", "7jBO1SQCkeC3glndpM9dlUmMGIaDGXvI4E1bq6aPdIk="))

# ---- FVS single-char anchors (global; unambiguous) ----
R.append(("搨", "??))      # modal view
R.append(("??Z", "??Z"))  # anchor bool field
R.append(("膌?, "聜?))      # log list
R.append(("??, "??))      # FVS log writer (also m7177 gate name; both -> ??in 261230)
R.append(("??, "??))      # populate
R.append(("??, "?"))      # close bridge
R.append(("??, "??))      # builder

# ---- version-gate a-literal ----
R.append(('"gRXwisyY', '"5LXaDLcY'))

# ---- runnable package (hook-code literal 彃?U+1FCB -> 膇?U+39ED) ----
R.append(("彃?, "膇?))

# ---- header comment + 261230 anchor map (LAST: survives the globals above) ----
R.append((
"# --- 261216 re-anchor: new tree smali_out_261216, new obfuscation names ---",
"# --- 261230 re-anchor: tree = out/smali-261230-patched (copy of out/smali-261230); pool re-randomized again.\n"
"# 261216 -> 261230 anchor map:\n"
"#   main ??鄐?-> 廜???  superclass 漍?鄐?-> ????  walk 膍?-> ??  gate 嶀?-> ?n"
"#   m4626 ??-> ??  heartbeat $廘?-> $蒝?  m7177 ????-> ????  dialog 蒺?-> ??  field 屣?-> ??(map 鄏?鄐?-> ????\n"
"#   ball 漟?-> ?   ballmethod 嵿?-> 鄐?  panellp 玼 -> ??  balllp ??-> 鉦?  panelroot ??-> 嵽?  WM 聜?-> 蒤n"
"#   getter ??-> 嶈?  FVS writer ??-> ??  populate ??-> ??  close ??-> ?   builder ??-> ??  modal 搨 -> ?吒n"
"#   loglist 膌?-> 聜?  anchor ??Z -> ??Z   runnablepkg 彃?-> 膇?  verpair gRXwisyY -> 5LXaDLcY   m7177key JWBJ47 -> 7jBO1SQC"
))

for old, new in R:
    c = t.count(old)
    t = t.replace(old, new)
    print('%3d x %s' % (c, old[:46].replace('\n', '\\n')))

io.open(DST, 'w', encoding='utf-8', newline='\n').write(t)

print('--- leftover 261216 anchors (want 0) ---')
for probe in ['L??鄐?', '膍?', '嶀?)Z', '??)V', 'L漍?鄐?', '嵿?)V', '搨', '??, '??, '??,
              '膌?, '??Z', '彃?, '\\u1d4b', 'JWBJ47', 'gRXwisyY', 'smali_out_261216',
              'native\\lib', '漟?', '玼:', '聜?', '??', '??', '??', '->屣?', 'L鄏?鄐?->get',
              '???;->蒺?]:
    print('  %-22r -> %d' % (probe, t.count(probe)))
print('WROTE', DST, len(t), 'chars')