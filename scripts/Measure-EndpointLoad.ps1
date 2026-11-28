#requires -Version 5.1
<#
.SYNOPSIS
    Samples CPU utilization and available physical memory.
.DESCRIPTION
    Results describe a workload snapshot, not a speedup estimate.
#>
[CmdletBinding()]
param(
    [ValidateRange(2, 120)]
    [int]$Samples = 10,
    [ValidateRange(1, 60)]
    [int]$IntervalSeconds = 2
)

$ErrorActionPreference = 'Stop'
$records = @(
    for ($i = 0; $i -lt $Samples; $i++) {
        $cpu = Get-CimInstance Win32_PerfFormattedData_PerfOS_Processor -Filter "Name='_Total'"
        $memory = Get-CimInstance Win32_PerfFormattedData_PerfOS_Memory
        if ($null -eq $cpu.PercentProcessorTime -or $null -eq $memory.AvailableMBytes) {
            throw 'Required performance data is unavailable.'
        }
        [pscustomobject]@{
            CPUPercent = [double]$cpu.PercentProcessorTime
            AvailableMemoryMiB = [double]$memory.AvailableMBytes
        }
        if ($i -lt ($Samples - 1)) {
            Start-Sleep -Seconds $IntervalSeconds
        }
    }
)

$cpuStats = $records | Measure-Object -Property CPUPercent -Average -Minimum -Maximum
$memStats = $records | Measure-Object -Property AvailableMemoryMiB -Average -Minimum -Maximum

[pscustomobject]@{
    Samples = $records.Count
    RequestedIntervalSeconds = $IntervalSeconds
    CPUAveragePercent = [math]::Round($cpuStats.Average, 2)
    CPUMinPercent = $cpuStats.Minimum
    CPUMaxPercent = $cpuStats.Maximum
    AvailableMemoryAverageMiB = [math]::Round($memStats.Average, 2)
    AvailableMemoryMinMiB = $memStats.Minimum
    AvailableMemoryMaxMiB = $memStats.Maximum
}
