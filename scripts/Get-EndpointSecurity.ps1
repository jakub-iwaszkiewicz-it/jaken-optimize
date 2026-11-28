#requires -Version 5.1
<#
.SYNOPSIS
    Reads selected security settings without exposing recovery material.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

function Get-SecuritySection {
    param([string]$Name, [scriptblock]$Query)
    try {
        $result = & $Query
        if ($null -eq $result) {
            [pscustomobject]@{ Section = $Name; Status = 'Unavailable' }
        } else {
            $result
        }
    }
    catch {
        [pscustomobject]@{ Section = $Name; Status = 'Unavailable' }
    }
}

Get-SecuritySection 'Defender' {
    Get-MpComputerStatus |
        Select-Object AntivirusEnabled, RealTimeProtectionEnabled, IsTamperProtected
}
Get-SecuritySection 'PUA' {
    Get-MpPreference | Select-Object PUAProtection
}
Get-SecuritySection 'TPM' {
    Get-Tpm | Select-Object TpmPresent, TpmReady
}
Get-SecuritySection 'Secure Boot' {
    [pscustomobject]@{ SecureBootEnabled = (Confirm-SecureBootUEFI) }
}
Get-SecuritySection 'BitLocker' {
    Get-BitLockerVolume -MountPoint $env:SystemDrive |
        Select-Object VolumeStatus, ProtectionStatus, EncryptionPercentage, EncryptionMethod
}
