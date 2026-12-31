# -*- coding: utf-8 -*-
"""Rebuild the 261216 APK: copy all entries from the original, swap classes.dex
+ assets/libplugin64.bin + lib/x86_64/libhelper.so, keep compression types,
4-byte-align stored entries (zipalign-style extra padding).

261216 re-anchor (see reapply261216.md):
  SRC       = downloads\\lineagem_botv3_261216.apk  (new obfuscation pool)
  NEW_DEX   = classes_261216_patched.dex           (patch_smali_261216.py output,
                                                    36 edits + passes 11a/12/13/14/15)
  NEW_PLUGIN= decrypted\\libplugin64_261216_tp3.bin (dbg_r26_plugin7.py: cave @0x47babc
                                                    + trampoline @0x29eefc + stage-2 key
                                                    @0x6ec010, loader-ks re-wrap)
              integrate261216df variant: decrypted\\libplugin64_261216_df_ks.bin
              (dbg_df26 (b') worker-entry ret @0x2d86f8 + stage-2 key re-fold
              @0x6ec010, re-wrapped with the LOADER keystream -- dbg_id2.py: the
              loader RC4-K2 inits i=j=0, ks == v6.bin ^ v6.so is that stream; the
              staged dbg_df26 bin used an i-leak rc4 and decoded to garbage)
  NEW_LIBHELPER = native\\lib_x86_64_libhelper_261216_v3.so
                                                    (dbg_r26_helper2.py: rec261/rec982
                                                    conds + resume-gate jne->nop + K7'
                                                    re-fold @0x6e7068)
  arm64 libhelper: untouched (m7177 arm64 branch decodes to its sha already).
"""
import zipfile, struct, io, sys

SRC = r'C:\Github\lineageM_agent\downloads\lineagem_botv3_261216.apk'
NEW_DEX = r'C:\Github\lineageM_agent\classes_261216_patched.dex'
DST = r'C:\Github\lineageM_agent\lineagem_botv3_261216_cracked.apk'
NEW_PLUGIN = r'C:\Github\lineageM_agent\decrypted\libplugin64_261216_tp3.bin'

import os as _os
if _os.environ.get('ID_DF_WRAP') == '1':
    # integrate261216df: df plugin (worker-ret) in loader-ks wrap -> separate APK,
    # leaving the tp3 canonical (census build B) untouched.
    NEW_PLUGIN = r'C:\Github\lineageM_agent\decrypted\libplugin64_261216_df_ks.bin'
    DST = r'C:\Github\lineageM_agent\lineagem_botv3_261216_cracked_df.apk'
if _os.environ.get('ID_SD_WRAP') == '1':
    # serializer_drop: df tree + sret probe @0x29d4fc (cave @0x47babc records the
    # sent string tag/len/prefix into envelope+0x48/0x50/0x58) -> separate APK.
    NEW_PLUGIN = r'C:\Github\lineageM_agent\decrypted\libplugin64_261216_sd.bin'
    DST = r'C:\Github\lineageM_agent\lineagem_botv3_261216_cracked_sd.apk'
if _os.environ.get('ID_SD2_WRAP') == '1':
    # serializer_drop FIX: sd2 = probe cave + signature-gate bypass
    # (@0x29d810 tbz w19 -> b 0x29d814: cmd switch always reached).
    NEW_PLUGIN = r'C:\Github\lineageM_agent\decrypted\libplugin64_261216_sd2.bin'
    DST = r'C:\Github\lineageM_agent\lineagem_botv3_261216_cracked_sd2.apk'
if _os.environ.get('ID_SD3_WRAP') == '1':
    # serializer_drop FIX v3: sd3 = sd2 + type-check bypass (@0x29d0e4 b
    # 0x29d2f4 -> b 0x29d104: fail2 "connection closed" starved the walk)
    # + probe v3 (prefix load [x11,#8] = message chars "conn"/"Sign").
    NEW_PLUGIN = r'C:\Github\lineageM_agent\decrypted\libplugin64_261216_sd3.bin'
    DST = r'C:\Github\lineageM_agent\lineagem_botv3_261216_cracked_sd3.apk'
if _os.environ.get('ID_SD4_WRAP') == '1':
    # serializer_drop FIX v4: sd4 = sd3 + FIRST signature-gate bypass
    # (@0x29d6e4 b 0x29d9cc -> b 0x29d820: the gate that actually fires).
    NEW_PLUGIN = r'C:\Github\lineageM_agent\decrypted\libplugin64_261216_sd4.bin'
    DST = r'C:\Github\lineageM_agent\lineagem_botv3_261216_cracked_sd4.apk'
NEW_LIBHELPER = r'C:\Github\lineageM_agent\native\lib_x86_64_libhelper_261216_v3.so'

src = zipfile.ZipFile(SRC)
dex_data = open(NEW_DEX, 'rb').read()
plugin_data = open(NEW_PLUGIN, 'rb').read()
libhelper_data = open(NEW_LIBHELPER, 'rb').read()

def entry_data(zi):
    if zi.filename == 'classes.dex':
        return dex_data
    if zi.filename == 'assets/libplugin64.bin':
        return plugin_data
    if zi.filename == 'lib/x86_64/libhelper.so':
        return libhelper_data
    return src.read(zi.filename)

out = zipfile.ZipFile(DST, 'w', allowZip64=True)

def align_extra(pos, name_len, base_extra_len):
    """padding bytes needed so data starts at a 4-byte boundary"""
    return (4 - ((pos + 30 + name_len + base_extra_len) % 4)) % 4

count = 0
for zi in src.infolist():
    data = entry_data(zi)
    nzi = zipfile.ZipInfo(zi.filename, date_time=zi.date_time)
    nzi.compress_type = zi.compress_type
    nzi.external_attr = zi.external_attr
    nzi.internal_attr = zi.internal_attr
    nzi.comment = zi.comment
    nzi.create_system = zi.create_system
    out.writestr(nzi, data)  # first pass without alignment padding
    count += 1

out.close()
src.close()
print('written', count, 'entries ->', DST)

# --- second pass: re-write with alignment padding for STORED entries ---
src = zipfile.ZipFile(SRC)
out = zipfile.ZipFile(DST + '.tmp', 'w', allowZip64=True)
offset = 0
for zi in src.infolist():
    data = entry_data(zi)
    name_bytes = zi.filename.encode('utf-8')
    extra = zi.extra or b''
    if zi.compress_type == zipfile.ZIP_STORED:
        pad = align_extra(offset, len(name_bytes), len(extra))
        if pad:
            extra = extra + struct.pack('<HH', 0x0000, pad) + b'\x00' * pad
    nzi = zipfile.ZipInfo(zi.filename, date_time=zi.date_time)
    nzi.compress_type = zi.compress_type
    nzi.external_attr = zi.external_attr
    nzi.internal_attr = zi.internal_attr
    nzi.comment = zi.comment
    nzi.create_system = zi.create_system
    nzi.extra = extra
    out.writestr(nzi, data)
    if zi.compress_type == zipfile.ZIP_STORED:
        offset += 30 + len(name_bytes) + len(extra) + len(data)
    else:
        info = out.filelist[-1]
        offset += 30 + len(name_bytes) + len(extra) + info.compress_size
out.close()
src.close()

import os
os.replace(DST + '.tmp', DST)
print('done ->', DST, os.path.getsize(DST), 'bytes')
