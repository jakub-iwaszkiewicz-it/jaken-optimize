# PowerShell diagnostic toolkit

[Home](../README.md)

New read-only examples designed for Windows PowerShell 5.1 and PowerShell 7 on Windows with relevant modules available. They do not download software, request elevation or modify settings.

| Script | Output |
| --- | --- |
| [Get-EndpointInventory.ps1](Get-EndpointInventory.ps1) | Selected OS, CPU, memory, disk and device error indicators |
| [Get-EndpointSecurity.ps1](Get-EndpointSecurity.ps1) | Defender, PUA, TPM, Secure Boot and BitLocker status |
| [Measure-EndpointLoad.ps1](Measure-EndpointLoad.ps1) | CPU and available-memory sample summaries |

Run in an authorized Windows session. Some fields require administrator privileges; missing commands and access errors are reported as unavailable. CIM providers are required for inventory and load measurement. Sampling reports workload snapshots, not a benchmark score.

Review code and respect execution policies. No hostnames, serial numbers, recovery passwords or usernames are intentionally selected. Inspect output before sharing.

## Validation status

The exact published scripts have not been executed on Windows. Native syntax validation can be performed on a Windows test system:

```powershell
Get-ChildItem .\scripts\*.ps1 | ForEach-Object {
    $tokens = $null
    $errors = $null
    [void][System.Management.Automation.Language.Parser]::ParseFile(
        $_.FullName, [ref]$tokens, [ref]$errors
    )
    if ($errors.Count -gt 0) { $errors } else { "Syntax OK: $($_.Name)" }
}
```

Parser success does not establish runtime compatibility.
