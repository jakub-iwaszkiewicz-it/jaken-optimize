# Optimization methodology

[Home](../README.md) · [Change record](../templates/change-record.md)

## 1. Establish a baseline

Record OS build, hardware class, workload, free storage, available memory and CPU utilization. Check device status, security controls, update state and recovery options. Keep raw evidence private.

## 2. Prioritize

Distinguish hardware limitations, workload contention, startup applications, vendor utilities, driver faults and security issues. A resource-consuming process is not necessarily unnecessary.

## 3. Plan an isolated change

Choose one change, explain its expected benefit and establish rollback. Obtain authorization before removing software or changing settings. Confirm recovery options and backups.

## 4. Apply and validate

Prefer supported Windows settings and vendor uninstall mechanisms. Check application functionality, peripherals and security after each change. Reboot only when necessary and authorized.

## 5. Measure and document

Repeat the same workload under comparable conditions. Record results, adverse effects and uncertainty. If comparable measurements are missing, document the configuration change without claiming performance gains.

## Exit criteria

- Required applications and peripherals work.
- Security controls remain enabled.
- Recovery options are available.
- Measurements and limitations are recorded.
- No unexplained critical errors are introduced.
