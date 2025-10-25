Param(
	[Parameter(Mandatory=$true)]
	[ValidateSet("Install", "Uninstall")]
	[String[]]
	$Mode
)

# Author: Warren Sherwen
# Version: 1.0
# Script: Create Kerbos Token Filescd 

# Defines the log file location.
$Logfile = "$env:systemdrive\Temp\Logs\kerberostoken.log"

# LogWrite Function.
Function LogWrite{
   Param ([string]$logstring)
   Add-content $Logfile -value $logstring
   write-output $logstring
}

function Get-TimeStamp {
    return "[{0:dd/MM/yy} {0:HH:mm:ss}]" -f (Get-Date)
}

if (!(Test-Path "$env:systemdrive\Temp\Logs\")) {
   mkdir $env:systemdrive\Temp\Logs
   LogWrite "$(Get-TimeStamp): Kerberos Token script has started."
   LogWrite "$(Get-TimeStamp): Log directory created."
}
else {
   LogWrite "$(Get-TimeStamp): Kerberos Token script has started."
   LogWrite "$(Get-TimeStamp): Log directory exists."
}


If ($Mode -eq "Install") {

    LogWrite "$(Get-TimeStamp): Adding Kerberos registry keys"
    LogWrite "$(Get-TimeStamp): Adding KDC URL"
    reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos\ProxyServers" /v "KERBEROS.MICROSOFTONLINE.COM" /t REG_SZ /d "<https login.microsoftonline.com:443:850fd981-47d4-49ab-975b-d9fef0a5b452/kerberos />" /f
    LogWrite "$(Get-TimeStamp): KDC URL Added"
    LogWrite "$(Get-TimeStamp): Setting Kerberos Server status to true"
    reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos" /v KdcProxyServer_Enabled /t REG_DWORD /d 1 /f
    LogWrite "$(Get-TimeStamp): Kerberos status set"
    LogWrite "$(Get-TimeStamp): Script has been completed."
    exit
}

If ($Mode -eq "Uninstall") {
    LogWrite "$(Get-TimeStamp): Removing Kerberos registry keys"
    LogWrite "$(Get-TimeStamp): Deleting KDC URL"
    reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos\ProxyServers" /v "KERBEROS.MICROSOFTONLINE.COM" /f
    LogWrite "$(Get-TimeStamp): Deleting KDC Proxy Status"
    LogWrite "$(Get-TimeStamp): Deleting KDC Proxy Status"
    reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos" /v KdcProxyServer_Enabled /f
    LogWrite "$(Get-TimeStamp): Script has been completed."
    exit
}
