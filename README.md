# JAKEN OPTIMIZE

I used AI guidance during troubleshooting. The PowerShell examples were prepared with AI after the maintenance work and have not yet been run on Windows. The case records configuration checks and a workload sample.

**Windows maintenance, configuration checks and diagnostic examples**

![Platform](https://img.shields.io/badge/Platform-Windows-0078D4?style=flat-square)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?style=flat-square)
![Scope](https://img.shields.io/badge/Scope-Personal%20Lab-2563EB?style=flat-square)

Part of the **JAKEN ecosystem**.

JAKEN OPTIMIZE documents practical Windows endpoint maintenance in a personal lab: establishing a baseline, identifying unnecessary components, preserving security, validating configuration and recording limitations. The priority is a reliable workstation, not aggressive registry tweaks or unverified FPS gains.

![Operational workflow](assets/workflow.svg)

## Featured case study

On 26 November 2026, an HP 250 G8 running Windows 11 was selectively optimized. Work included application cleanup, security verification and lid-close power configuration.

| Observation | Recorded result |
| --- | --- |
| Processor | Intel Core i3-1115G4, 2 cores / 4 threads |
| Memory | 8 GB DDR4-3200, single channel |
| Workload average CPU utilization | 40% |
| Workload average available RAM | 1,524.7 MiB |
| BitLocker | Protection on, fully encrypted, XTS-AES 128 |
| Secure Boot / TPM | Enabled / present and ready |
| Defender / tamper protection | Reported enabled |
| Lid-close action | Hibernate on AC and battery; functional test passed |

Resource measurements describe one workload snapshot, not a controlled before/after comparison. Security states are dated observations, not a certification.

## Documentation

| Resource | Purpose |
| --- | --- |
| [Endpoint case study](docs/endpoint-case-study.md) | Maintenance decisions and outcome |
| [Optimization methodology](docs/methodology.md) | Repeatable change-control workflow |
| [Security and recovery](docs/security-recovery.md) | Protection and recovery options |
| [Performance benchmarking](docs/benchmarking.md) | Measurement and interpretation |
| [Sanitized evidence](evidence/2026-11-26.md) | Historical endpoint observations |
| [PowerShell toolkit](scripts/README.md) | Read-only diagnostic examples |
| [Change record](templates/change-record.md) | Baseline, validation and rollback |
| [Benchmark CSV](templates/benchmark.csv) | Repeatable measurement template |
| [Roadmap](docs/roadmap.md) | Outstanding validation |

## Diagnostic toolkit

Run from an authorized Windows PowerShell 5.1 or later session after reviewing the scripts.

```powershell
.\scripts\Get-EndpointInventory.ps1
.\scripts\Get-EndpointSecurity.ps1
.\scripts\Measure-EndpointLoad.ps1 -Samples 5 -IntervalSeconds 2
```

The scripts read configuration and sample performance. They do not install or remove applications, elevate privileges, or change system settings. They are newly authored portfolio examples, not the original historical scripts, and have not been executed on Windows.

## Engineering principles

- Inspect before modifying.
- Preserve security, update and recovery capabilities.
- Avoid blanket service disabling and untrusted optimization scripts.
- Measure repeatable workloads before claiming improvements.
- Protect identifiers, credentials and personal information.

## Author

Jakub Iwaszkiewicz | Computer Science student at PJATK, Warsaw.

Personal learning project with AI-assisted scripting, research and documentation. Historical observations are based on the owner's maintenance records. Not an enterprise hardening baseline or a commercial optimization product.

[GitHub](https://github.com/jakub-iwaszkiewicz-it) · [LinkedIn](https://www.linkedin.com/in/jakub-iwaszkiewicz-it) · [JAKEN NODE](https://github.com/jakub-iwaszkiewicz-it/jaken-node)

**JAKEN** | Technology. Systems. Intelligence.
