# Security and recovery

[Home](../README.md)

Optimization must not trade away security or recoverability. The endpoint case retained Microsoft Defender, tamper protection, TPM and Secure Boot, and reported BitLocker protection on. These dated observations are not evidence that every attack path is mitigated.

## Operating boundaries

- Keep Windows Update, firewall and endpoint protection functional.
- Do not bypass execution policy, disable integrity checks or apply broad registry modifications for performance.
- Store BitLocker recovery material securely outside the public repository.
- Before changing boot, firmware or disk configuration, confirm authorized recovery access and a tested backup.
- Prefer supported application uninstallers and review dependencies.

## Read-only inspection

```powershell
Get-MpComputerStatus |
    Select-Object AntivirusEnabled, RealTimeProtectionEnabled, IsTamperProtected
Get-MpPreference | Select-Object PUAProtection
Get-Tpm | Select-Object TpmPresent, TpmReady
Confirm-SecureBootUEFI
Get-BitLockerVolume -MountPoint $env:SystemDrive |
    Select-Object VolumeStatus, ProtectionStatus, EncryptionPercentage, EncryptionMethod
```

Some commands require elevation or supported hardware/Windows editions. Unavailable data is unknown, not disabled. Do not export full BitLocker protector objects, recovery passwords, raw event logs or serial numbers.

## Recovery

Record the affected component, confirm backup availability, validate recovery in an isolated location when possible, and preserve the original until verification. No full system restore test was recorded for CASE-001.
