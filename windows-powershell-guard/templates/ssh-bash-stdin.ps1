$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3.0
$PSDefaultParameterValues['*:Encoding'] = 'utf8'
$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)
$OutputEncoding = $Utf8NoBom
[Console]::OutputEncoding = $Utf8NoBom

$Key = 'C:\Users\you\.ssh\id_ed25519'
$RemoteUser = 'root'
$HostName = 'example.com'
$Port = 22

$RemoteScript = @'
set -u
urls='https://www.gstatic.com/generate_204 https://www.google.com/generate_204 https://cp.cloudflare.com/generate_204'

for u in $urls; do
  curl -A Mozilla/5.0 -o /dev/null -sS --connect-timeout 6 --max-time 12 -w "$u code=%{http_code} ip=%{remote_ip} dns=%{time_namelookup} connect=%{time_connect} app=%{time_appconnect} ttfb=%{time_starttransfer} total=%{time_total}\n" "$u" || echo "$u failed=$?"
done
'@

$RemoteScript = $RemoteScript.Replace("`r", "").TrimEnd("`n") + "`n"

$sshArgs = @(
    '-o', 'BatchMode=yes',
    '-o', 'ConnectTimeout=8',
    '-o', 'ServerAliveInterval=5',
    '-o', 'ServerAliveCountMax=2',
    '-o', 'StrictHostKeyChecking=accept-new',
    '-i', $Key
)

if ($Port -ne 22) {
    $sshArgs = @('-p', [string]$Port) + $sshArgs
}

$sshArgs += "$RemoteUser@$HostName"

$Runner = 'tmp=$(mktemp); trap ''rm -f "$tmp"'' EXIT; tr -d ''\015'' > "$tmp"; bash -n "$tmp" && bash "$tmp"'

$RemoteScript | ssh @sshArgs $Runner
$code = $LASTEXITCODE
if ($code -ne 0) {
    throw "远端脚本失败，ssh/bash 退出码 $code"
}
