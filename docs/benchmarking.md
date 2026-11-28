# Performance benchmarking

[Home](../README.md) · [CSV capture template](../templates/benchmark.csv)

## Observed data

The HP endpoint workload observation recorded average CPU utilization of 40%, average available RAM of 1,524.7 MiB and average committed-memory utilization of 62.7%. These values are descriptive, not a before/after speedup.

A separate personal CS2 Dust II benchmark compared NVIDIA Reflex off and on in November 2026. Retained summary values were approximately 564 and 557 average FPS, respectively. The original capture, complete settings and individual runs are not available in this repository. These approximate historical notes are not validated comparative evidence; no causal conclusion or latency claim is made.

## Repeatable test protocol

1. Record OS, GPU driver, CPU/GPU settings, application build, resolution, workload and capture tool.
2. Keep hardware, thermal state, background tasks and scene comparable.
3. Warm up the workload and alternate conditions to reduce order effects.
4. Capture at least three comparable runs per condition; retain original frame-time data privately.
5. Report median run average FPS, a consistently defined low-FPS metric and frame-time percentiles. Keep latency measurements separate.
6. Document variation. Do not claim an improvement if the effect falls within ordinary run-to-run variation.

For general Windows workloads, sample CPU utilization, available memory and storage separately and record the workload and sampling interval.

Higher FPS does not necessarily mean lower input latency. A change that improves a benchmark may worsen stability or usability. The CSV template is deliberately empty; no synthetic measurements are presented as real results.
