$RegistryKeyPath1 = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos\ProxyServers"
$RegistryValue1 = "KERBEROS.MICROSOFTONLINE.COM"

$RegistryKeyPath2 = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos"
$RegistryValue2 = "KdcProxyServer_Enabled"

$Key1Exists = Test-Path $RegistryKeyPath1
$Key2Exists = Test-Path $RegistryKeyPath2

$Value1Exists = (Test-Path $RegistryKeyPath1) -and (Get-ItemProperty -Path $RegistryKeyPath1 -Name $RegistryValue1 -ErrorAction SilentlyContinue)
$Value2Exists = (Test-Path $RegistryKeyPath2) -and (Get-ItemProperty -Path $RegistryKeyPath2 -Name $RegistryValue2 -ErrorAction SilentlyContinue)

if ($Key1Exists -and $Key2Exists -and $Value1Exists -and $Value2Exists) {
    Write-Host "Rgistry Files Exist"
    Exit 0
} else {
    Write-Host "Rgistry Files Dont Exist"
    Exit 1
    }
