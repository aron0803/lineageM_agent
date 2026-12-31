# -*- coding: utf-8 -*-
"""Rebuild the APK: copy all entries from the original, swap classes.dex,
keep compression types, 4-byte-align stored entries (zipalign-style extra padding)."""
import zipfile, struct, io, sys

SRC = r'C:\Users\ron08\Downloads\天堂M助手+1209.apk'
NEW_DEX = r'C:\Github\lineageM_agent\classes_patched.dex'
DST = r'C:\Github\lineageM_agent\天堂M助手+1209_cracked.apk'
# patch #33: swap the RC4-K2-encrypted plugin asset (lazy-seed patched libplugin64.so)
NEW_PLUGIN = r'C:\Github\lineageM_agent\decrypted\libplugin64_patched.bin'
# patch #prog5: swap lib/x86_64/libhelper.so with the prog5 gate-patched copy
# (rec261 cond JE->never @0x7746A9 0xAD->0xA9; rec982 cond JGE->never @0x77E461 0x2C->0x21)
# patch #bot173: the p5 cond bytes sit inside seg4 = the word-checker fold range
# {seg1 || seg4(keyskip@0x6F70C8) || TBL}, so p5patched's digest != its 32-byte
# key block -> digest-compare mismatch -> verdict 3 -> exit_group(173) at the
# FIRST VM entry (the 0.40-0.48s churn).  p5keyed = p5patched + recomputed key
# K7 = sha256(stream) @file 0x6E70C8 (v6 recipe; self-consistent, 32-byte diff).
# Parallel candidate (ball-overlay): p5patched_v2 = p5patched + nop of the
# mismatch branch `jne 0x438972` @0x438882 (6 bytes).  See bot173.md.
NEW_LIBHELPER = r'C:\Github\lineageM_agent\native\lib_x86_64_libhelper_p5keyed_v3.so'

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
# simulate offsets to compute padding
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
    # advance offset: local header (30 + name + extra) + data (stored: raw, deflated: approx)
    if zi.compress_type == zipfile.ZIP_STORED:
        offset += 30 + len(name_bytes) + len(extra) + len(data)
    else:
        # compressed size unknown until written; use ZipInfo from written file
        info = out.filelist[-1]
        offset += 30 + len(name_bytes) + len(extra) + info.compress_size
out.close()
src.close()

import os
os.replace(DST + '.tmp', DST)
print('done ->', DST, os.path.getsize(DST), 'bytes')
