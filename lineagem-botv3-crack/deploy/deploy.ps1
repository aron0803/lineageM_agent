# deploy.ps1 — 天堂M助手 cracked APK 一鍵部署（其它電腦用）
# 用法：把 deploy\ 四檔放同一目錄，adb 在 PATH 或改 $adb 路徑，執行本腳本。
# 依賴說明：APK 自帶 classes.dex + libhelper + libplugin64.bin(assets)；
#           但 loader 讀 /data/local/tmp/libplugin64.bin（libload 的唯一路徑引用），
#           libload_x64.so + libAKx64.so 由 zygote64 開機時 maps（children COW inherit）
#           → 這三檔必须在 guest boot 前就在 /data/local/tmp。
param(
    [string]$adb = "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe",
    [string]$serial = "emulator-5556"
)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "== 1. install APK"
& $adb -s $serial install -r -g "$here\天堂M助手_261216_cracked_sd4.apk" | Select-Object -Last 1

Write-Host "== 2. enable package"
& $adb -s $serial shell "pm enable com.lineagem.botv3"

Write-Host "== 3. push native deps to /data/local/tmp"
& $adb -s $serial push "$here\libplugin64.bin" /data/local/tmp/libplugin64.bin
& $adb -s $serial push "$here\libload_x64.so"  /data/local/tmp/libload_x64.so
& $adb -s $serial push "$here\libAKx64.so"     /data/local/tmp/libAKx64.so
& $adb -s $serial shell "su -c 'chattr +i /data/local/tmp/libplugin64.bin'"

Write-Host "== 4. device settings"
& $adb -s $serial shell "settings put global private_dns_mode off"

Write-Host "== 5. reboot guest (zygote must map libload/libAK)"
& $adb -s $serial reboot
Write-Host "   wait ~60s then:"
& $adb -s $serial wait-for-device
Start-Sleep -Seconds 45
& $adb -s $serial shell "pm enable com.lineagem.botv3"

Write-Host "== 6. verify"
& $adb -s $serial shell "dumpsys package com.gamania.lineagem | grep -m1 versionName"
& $adb -s $serial shell "ls -l /data/local/tmp/libplugin64.bin /data/local/tmp/libload_x64.so /data/local/tmp/libAKx64.so"
Write-Host "   → 開助手：立即啟動 → su 授權 ×3 → 球 → 啟動 → 腳本開始 + 黃星"
Write-Host "== done"