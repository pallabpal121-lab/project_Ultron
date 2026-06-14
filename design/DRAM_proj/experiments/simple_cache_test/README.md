# simple_cache_test

This experiment is a small interview-friendly workload for comparing cache and
memory behavior in gem5.

The program supports two modes:

- `seq`: sequential array access with strong spatial locality
- `stride <N>`: strided access that skips through the array in steps of `N`

Recommended flow after gem5 is available:

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
make build-cache-test
make run-cache-seq
make run-cache-stride
make cache-stats
```

The Makefile runs both modes with:

- `--cpu-type=TimingSimpleCPU`
- `--caches --l2cache`
- `--l1i_size=32KiB --l1d_size=32KiB --l2_size=256KiB`

Those options are intentionally simple so you can explain the cache hierarchy
choices in an interview.
