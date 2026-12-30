# Use PowerShell 7 with the per-device SSH identity. No password fallback.
param([string]$Command,[string]$Key="$env:LOCALAPPDATA\ElosiaAdmin\elosia_laptop")
$ErrorActionPreference="Stop"
if(!(Test-Path -LiteralPath $Key)){throw "Provision a separate device key using LIVE.md"}
$options=@('-i',$Key,'-o','IdentitiesOnly=yes','-o','BatchMode=yes','-o','StrictHostKeyChecking=yes','-o',"UserKnownHostsFile=$Key.hosts",'-o','ConnectTimeout=10')
if(!$Command){
 ssh @options root@130.51.23.69 'systemctl is-active elosia; free -h; df -h /srv; tail -15 /srv/elosia/logs/latest.log'
}else{
 if($Command -match '[\r\n]' -or $Command.StartsWith('/')){throw 'Provide a single Minecraft console command without a slash'}
 $encoded=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($Command+"`n"))
 ssh @options root@130.51.23.69 "set -e; systemctl is-active --quiet elosia; test -p /run/elosia/console; echo $encoded | timeout 5 base64 -d > /run/elosia/console; sleep 2; tail -8 /srv/elosia/logs/latest.log"
}
if($LASTEXITCODE){throw "SSH or remote command failed"}

