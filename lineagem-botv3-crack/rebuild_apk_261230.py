# -*- coding: utf-8 -*-
"""Rebuild the 261230 APK: copy all entries from the VENDOR 261230 apk, swap
classes.dex + assets/libplugin64.bin + lib/x86_64/libhelper.so, keep compression
types, 4-byte-align stored entries (zipalign-style extra padding).

261230 re-anchor (re-applies the 261216 crack onto the 261230 vendor apk):
  SRC        = heavenm-assistant\\out\\dl\\botv3-update-today.apk
               (VENDOR 261230 apk; versionName 261230; signed CN=BlackDesert)
  NEW_DEX    = heavenm-assistant\\out\\classes_261230_patched.dex
               (patch_smali_261230.py output: 36 edits + passes 11a/12/13/14/15/
                16/17/18, re-anchored to the 261230 obfuscation pool; see
                transform_261230.py for the 261216->261230 anchor map)
  NEW_PLUGIN = lineagem-botv3-crack\\decrypted\\libplugin64_261216_sd4.bin
               (sd4 = serializer_drop FIX v4: seed cave + trampoline + stage-2 key
                + worker-ret + 3 dispatch-signature-gate bypasses, loader-ks re-wrap;
                md5 BC0F1CCE69410502598255A916AB0623 == deploy\\libplugin64.bin)
  NEW_LIBHELPER = lineagem-botv3-crack\\native\\lib_x86_64_libhelper_261216_v3.so
               (rec261/rec982 conds + resume-gate jne->nop + K7' re-fold; sha256
                77361974a0966d89... which pass14 re-encoded into the m7177 gate)

  Native blobs are REUSED from 261216 on purpose: they are self-consistent (their
  SHA gates check their own blobs) and the game is still 1.8.69.  The arm64
  libhelper is untouched (m7177 arm64 branch decodes to its sha already).

  Env switches (ID_DF_WRAP / ID_SD_WRAP / ID_SD2_WRAP / ID_SD3_WRAP) select the
  other plugin variants; default (no env) = sd4 -> ..._cracked_sd4.apk.
"""
import zipfile, struct, io, sys, os as _os

SRC = r'C:\Github\lineageM_agent\heavenm-assistant\out\dl\botv3-update-today.apk'
NEW_DEX = r'C:\Github\lineageM_agent\heavenm-assistant\out\classes_261230_patched.dex'
DST = r'C:\Github\lineageM_agent\heavenm-assistant\out\dl\天堂M助手_261230_cracked_sd4.apk'
NEW_PLUGIN = r'C:\\Github\\lineageM_agent\\lineagem-botv3-crack\decrypted\libplugin64_261216_sd4.bin'
NEW_LIBHELPER = r'C:\\Github\\lineageM_agent\\lineagem-botv3-crack\native\lib_x86_64_libhelper_261216_v3.so'
_DEC = r'C:\\Github\\lineageM_agent\\lineagem-botv3-crack\decrypted'

if _os.environ.get('ID_DF_WRAP') == '1':
    NEW_PLUGIN = _DEC + r'\libplugin64_261216_df_ks.bin'
    DST = r'C:\Github\lineageM_agent\heavenm-assistant\out\dl\天堂M助手_261230_cracked_df.apk'
if _os.environ.get('ID_SD_WRAP') == '1':
    NEW_PLUGIN = _DEC + r'\libplugin64_261216_sd.bin'
    DST = r'C:\Github\lineageM_agent\heavenm-assistant\out\dl\天堂M助手_261230_cracked_sd.apk'
if _os.environ.get('ID_SD2_WRAP') == '1':
    NEW_PLUGIN = _DEC + r'\libplugin64_261216_sd2.bin'
    DST = r'C:\Github\lineageM_agent\heavenm-assistant\out\dl\天堂M助手_261230_cracked_sd2.apk'
if _os.environ.get('ID_SD3_WRAP') == '1':
    NEW_PLUGIN = _DEC + r'\libplugin64_261216_sd3.bin'
    DST = r'C:\Github\lineageM_agent\heavenm-assistant\out\dl\天堂M助手_261230_cracked_sd3.apk'
if _os.environ.get('ID_SD4_WRAP') == '1':
    NEW_PLUGIN = _DEC + r'\libplugin64_261216_sd4.bin'
    DST = r'C:\Github\lineageM_agent\heavenm-assistant\out\dl\天堂M助手_261230_cracked_sd4.apk'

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

_os.replace(DST + '.tmp', DST)
print('done ->', DST, _os.path.getsize(DST), 'bytes')