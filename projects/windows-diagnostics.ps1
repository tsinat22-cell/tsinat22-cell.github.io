# Read-only Windows diagnostic script; run in PowerShell locally.
$ErrorActionPreference = 'Continue'
Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,LastBootUpTime
Get-PSDrive -PSProvider FileSystem | Select-Object Name,Used,Free
Get-NetIPConfiguration
Get-Service -Name Spooler,Dnscache | Select-Object Name,Status
Test-Connection -ComputerName localhost -Count 2
