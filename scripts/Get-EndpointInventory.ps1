#requires -Version 5.1
<#
.SYNOPSIS
    Reports selected endpoint inventory without device identifiers.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

function Get-Section {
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

Get-Section 'OS' {
    Get-CimInstance Win32_OperatingSystem |
        Select-Object Caption, Version, BuildNumber, OSArchitecture
}
Get-Section 'CPU' {
    Get-CimInstance Win32_Processor |
        Select-Object Name, NumberOfCores, NumberOfLogicalProcessors
}
Get-Section 'Memory' {
    Get-CimInstance Win32_ComputerSystem |
        Select-Object @{Name='InstalledRAMGiB'; Expression={
            [math]::Round($_.TotalPhysicalMemory / 1GB, 2)
        }}
}
Get-Section 'System drive' {
    Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$env:SystemDrive'" |
        Select-Object @{Name='SizeGiB'; Expression={[math]::Round($_.Size / 1GB, 2)}},
                      @{Name='FreeGiB'; Expression={[math]::Round($_.FreeSpace / 1GB, 2)}}
}
Get-Section 'Device status' {
    $devices = @(Get-CimInstance Win32_PnPEntity -Filter 'ConfigManagerErrorCode <> 0')
    [pscustomobject]@{ DevicesWithNonzeroErrorCode = $devices.Count }
}
