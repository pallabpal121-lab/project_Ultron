This directory is a small open-source DV starter around `counter.v`.

The structure follows an industry-style split:
- `lint/`: static RTL lint entry point
- `cocotb/`: simulation-based regression
- `formal/`: property-based formal checks
- `verification_plan.md`: what is being checked and why
- `Makefile`: one command surface for common DV tasks

Run inside the container:

```bash
cd /foss/designs/rtl2gds_counter/dv
make lint
make sim
make formal
make all
```

Run from the host:

```bash
cd ~/eda/designs/rtl2gds_counter
./run_dv_from_host.sh lint
./run_dv_from_host.sh sim
./run_dv_from_host.sh formal
./run_dv_from_host.sh all
```

Notes:
- `SIM=iverilog` is the default for compatibility.
- You can try `SIM=verilator` for faster regressions:

```bash
make sim SIM=verilator
```
