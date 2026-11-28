# CASE-001 | Windows 11 endpoint maintenance

[Home](../README.md) · [Evidence](../evidence/2026-11-26.md)

**Date:** 26 November 2026  
**Platform:** HP 250 G8, Intel Core i3-1115G4, 8 GB single-channel DDR4-3200, 512 GB nominal SSD.

## Objective

Reduce unnecessary software overhead while preserving everyday productivity, device functionality, security and recoverability.

## Assessment

A workload observation recorded average CPU utilization of 40%, average available memory of 1,524.7 MiB and average committed-memory utilization of 62.7%. CPU utilization ranged from 6% to 100%. These observations suggest investigating contention; they do not isolate a bottleneck. Storage reported healthy, with approximately 416.81 GiB available. A health status is not a guarantee against failure.

## Documented changes

| Area | Action |
| --- | --- |
| Applications | Selective removal of unnecessary HP utilities, McAfee components and unused bundled apps |
| Telemetry | HP Touchpoint Analytics service disabled |
| Retained functionality | Phone Link retained; HP Documentation left after unsuccessful uninstall |
| Memory management | Memory compression enabled; SysMain retained |
| Power | Lid-close action configured to hibernate on battery and AC |
| Security | Defender PUA protection enabled; BitLocker and platform security verified |

Historical notes identify HP QuickDrop, HP Energy Star, HP Support Assistant, HP Connection Optimizer, McAfee WebAdvisor and unused Xbox and news/weather components among removed applications. This is a record of one endpoint, not a universal removal list.

## Validation

The final record reported memory compression enabled, SysMain running/automatic, BitLocker protection on with full encryption, TPM ready, Secure Boot enabled, Defender and tamper protection enabled, and no reported device problems. The lid-close hibernation test passed.

No controlled post-change performance test is available. No percentage improvement or latency reduction is claimed.

## Lessons

Application removal is a user-specific decision. Keep recovery keys private, preserve security, and test required functions after changes.
