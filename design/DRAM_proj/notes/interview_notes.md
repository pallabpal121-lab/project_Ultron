# Interview Notes: DRAM Architecture Prep

## gem5

- gem5 is an architecture simulator used to study CPU, cache, memory, and system behavior at a higher abstraction level than RTL.
- It is common to run workloads, collect `stats.txt`, and compare metrics across design choices.
- `gem5.opt` is the optimized build. It is the normal binary used for experiments.
- `build/X86/gem5.opt` means the binary was compiled with X86 ISA support.
- Syscall emulation (SE) mode runs a user-space program without booting a full OS image.

## DRAMSim3

- DRAMSim3 is a detailed DRAM timing and organization simulator.
- It is often used when a study needs stronger DRAM-model fidelity than a simpler built-in memory model.
- In research flows, gem5 can be connected to DRAMSim3 for memory-system studies.

## ChampSim

- ChampSim is a trace-based microarchitecture simulator commonly used for cache, prefetcher, and branch-predictor research.
- Compared with gem5, ChampSim is usually lighter-weight and faster for certain trace-driven studies.

## DRAM Basics

- Channel: independent path between memory controller and DRAM devices.
- Rank: a set of DRAM chips that operate together and share command/address.
- Bank: sub-array group inside a rank that allows partial parallelism.
- Row: a large chunk activated into the row buffer.
- Column: the subset read or written after the row is active.
- Row buffer: temporary sense-amplifier storage for the currently open row.

## DRAM Commands

- ACTIVATE: opens a row into the row buffer.
- READ: reads columns from the open row.
- WRITE: writes columns into the open row.
- PRECHARGE: closes the row and prepares the bank for another activate.
- REFRESH: restores charge to cells to prevent data loss.

## Key Metrics

- IPC: instructions per cycle; a high-level performance metric.
- Cache misses: indicate how often data was not found in a cache level.
- Memory latency: delay from request issue to data return.
- Memory bandwidth: volume of data transferred per unit time.

## Security Topics

- RowHammer: repeated row activations can induce bit flips in nearby rows.
- Secure DRAM: covers mitigation ideas such as TRR-like defenses, encryption, integrity, and access control.
- Memory isolation: aims to prevent one domain or tenant from affecting another domain's memory contents or timing behavior.

## Research Workflow

- Architecture researchers usually do not debug by staring at RTL waveforms.
- They run benchmarks and workloads, collect statistics, and compare configurations.
- Common comparisons include IPC, miss rate, latency, and bandwidth.
- Automation is usually done with shell scripts, Python, Makefiles, and organized experiment folders.
- gem5 is for architecture exploration and research evaluation, not RTL sign-off.

## Practical gem5 Setup I Completed

Use these bullets as interview wording after the host-side gem5 install, clone,
build, and first runs have been completed successfully:

- Installed Linux dependencies for gem5.
- Cloned official gem5 from GitHub.
- Built X86 `gem5.opt` using SCons.
- Ran a hello workload in syscall-emulation mode.
- Checked `stats.txt`.
- Created a Makefile-style flow similar to RTL simulation.
- Created a simple cache/memory access experiment.
- Understood that gem5 produces architectural statistics, not waveforms.

## How gem5 differs from RTL simulation

- RTL simulation checks signal-level correctness using waveforms/testbenches.
- gem5 models architecture-level behavior like CPU, cache, memory, and system performance.
- gem5 is used to compare design ideas using stats such as cycles, instructions, IPC, cache misses, memory accesses, and latency.
- For DRAM Architecture research, gem5 helps evaluate how memory-system changes affect performance/security.
