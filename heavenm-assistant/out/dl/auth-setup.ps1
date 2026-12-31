# auth-setup.ps1 - route the assistant's auth packets to the local auth server.
# usage: pwsh -File auth-setup.ps1 [-Port 8765] [-Mode free|unlimited] [-LanIp 192.168.8.165]
#   1. start LocalAuthServer if not already listening
#   2. add iptables DNAT on emulator-5556: 196.18.172.53:14818 -> <LanIp>:<Port>
#   3. self-test (PC round-trip + device curl through DNAT)
param(
    [int]$Port = 8765,
    [string]$Mode = 'free',
    [string]$LanIp = '192.168.51.71',
    [string]$Serial = 'emulator-5556'
)
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$adb = 'C:\LDPlayer\LDPlayer9\adb.exe'

$listening = Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue
if (-not $listening) {
    Write-Host "== starting LocalAuthServer on :$Port mode=$Mode"
    Start-Process java -ArgumentList "$here\LocalAuthServer.java", $Port, $Mode `
        -RedirectStandardOutput "$here\authsrv.log" -RedirectStandardError "$here\authsrv.err" `
        -WindowStyle Hidden
    Start-Sleep 6
} else {
    Write-Host "== LocalAuthServer already listening on :$Port (pid $($listening[0].OwningProcess))"
}

Write-Host "== DNAT 196.18.172.53:14818 -> ${LanIp}:$Port on $Serial"
& $adb -s $Serial shell "su -c 'iptables -t nat -F OUTPUT; iptables -t nat -A OUTPUT -p tcp -d 196.18.172.53 --dport 14818 -j DNAT --to-destination ${LanIp}:$Port'" 2>&1

$code = (Invoke-WebRequest -Uri "http://127.0.0.1:$Port/probe" -UseBasicParsing -TimeoutSec 5).StatusCode
Write-Host "== PC self-test :$Port/probe => $code"
$dcode = (& $adb -s $Serial shell "curl -s -m 8 -o /dev/null -w '%{http_code}' 'http://196.18.172.53:14818/probe'" 2>&1)
Write-Host "== device via DNAT => $dcode"
Write-Host "== server log tail:"
Get-Content "$here\authsrv.log" -Tail 3 -ErrorAction SilentlyContinue