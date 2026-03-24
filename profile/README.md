# Panda Profiling Guide

## Shared `xrt.ini` for `hw` and `hw_emu`

The repository provides a single shared `xrt.ini` in [xrt.ini](/home/pietrobenecchi/MDP/profile/xrt.ini) that can also be used to collect profiling data in real hardware runs (`hw`).

The same file also contains emulation-specific options under the `[Emulation]` section. If you use this `xrt.ini` during `hw_emu`, XRT may print warnings saying that some flags are disabled or ignored. This is expected and does not generate functional problems for the run or for the produced profiling data.

## Open the profiling GUI

To inspect the profiling results with the Xilinx GUI, open the run summary from the hardware profile directory:

```bash
cd profile/profile_hw_v1
vitis_analyzer xrt.run_summary
```

This opens the standard Vitis Analyzer view for the run stored in `profile_hw_v1`.

## Python utilities

### `extract_native_events.py`

This script reads `native_trace.csv` and extracts paired host-side XRT API events.

Generated CSV:

- `native_trace_events.csv`

By default, the output file is written in the same directory as the input trace.

### `extract_hbm_events.py`

This script reads `device_trace_0.csv` and extracts paired kernel memory transactions on HBM, split into read/write events.

Generated CSV:

- `device_trace_events.csv`

By default, the output file is written in the same directory as the input trace.

## CSV files to inspect

The generated CSV files are placed next to the source trace files:

- `native_trace_events.csv`
- `device_trace_events.csv`

Examples in this repository:

- `profile/profile_hw_emu_v1/native_trace_events.csv`
- `profile/profile_hw_v1/native_trace_events.csv`


