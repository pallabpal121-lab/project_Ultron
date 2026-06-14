# DRAM_proj

This project is a clean starting point for DRAM-architecture interview preparation with gem5.

## Folder Layout

```text
DRAM_proj/
├── tools/
│   └── gem5/                     # appears after cloning gem5
├── experiments/
│   └── hello_gem5/
├── scripts/
├── notes/
├── outputs/
└── Makefile
```

## Step 1: Enter the Project

```bash
cd /home/pallab-pal/eda/design
mkdir -p DRAM_proj
cd DRAM_proj
```

- `cd`: moves into the design workspace.
- `mkdir -p DRAM_proj`: creates the project folder if it does not already exist.

## Step 2: Install Dependencies

```bash
sudo apt update
sudo apt install -y build-essential git m4 scons zlib1g zlib1g-dev \
libprotobuf-dev protobuf-compiler libprotoc-dev libgoogle-perftools-dev \
python3-dev python3-pip
cd /home/pallab-pal/eda/design/DRAM_proj
./scripts/check_env.sh
```

- `build-essential`: installs `gcc`, `g++`, `make`, and common build tools.
- `scons`: gem5 build system.
- `protobuf` packages: used by some gem5 features.
- `python3-dev` and `python3-pip`: Python headers and Python tooling.
- `./scripts/check_env.sh`: confirms the host has the required commands and a working HTTPS-capable `git`.

## Step 3: Clone Official gem5

```bash
cd tools
git clone https://github.com/gem5/gem5.git
cd gem5
```

- This clones gem5 from the official repository only.
- If `git clone` fails with `git: 'remote-https' is not a git command`, reinstall `git` from Ubuntu apt and rerun `./scripts/check_env.sh`.

## Step 4: Build gem5 for X86

```bash
scons build/X86/gem5.opt -j2
```

- `build/X86/gem5.opt`: optimized gem5 binary with X86 ISA support.
- `-j2`: use 2 parallel jobs.

If memory is tight:

```bash
scons build/X86/gem5.opt -j1
```

## Step 5: Verify the Build

```bash
build/X86/gem5.opt --help
```

- Confirms the binary was built and can start correctly.

## Step 6: Find the SE Config Script

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
find ./tools/gem5/configs -name "*.py" | grep -i se
find ./tools/gem5 -name "se.py"
```

- Newer gem5 versions keep `se.py` under `configs/deprecated/example/se.py`.
- The helper script `scripts/find_se_config.sh` checks this automatically.

## Step 7: Run a First Simple Experiment

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
SE_SCRIPT="$(./scripts/find_se_config.sh)"
./tools/gem5/build/X86/gem5.opt \
    --outdir=./outputs/hello_gem5 \
    "$SE_SCRIPT" \
    -c /bin/echo -o "Hello gem5"
```

- `--outdir=...`: sends gem5 output files into a clean experiment output folder.
- `-c /bin/echo`: guest workload to run in syscall-emulation mode.
- `-o "Hello gem5"`: argument passed to `/bin/echo`.
- `SE_SCRIPT=...`: resolves the right `se.py` location for your gem5 version.

## Step 7a: Build a Local Guest Binary

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
./scripts/build_hello.sh
```

- This first tries to build a static `hello_static` binary for gem5 SE mode.
- If static linking fails, it falls back to a dynamic `hello` binary and prints a warning.
- For gem5 SE runs, prefer the static binary.

## Step 8: Create a Small Cache Experiment

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
make build-cache-test
make run-cache-seq
make run-cache-stride
make cache-stats
```

- `experiments/simple_cache_test/cache_test.c` compares sequential access with strided access.
- The Makefile uses `--cpu-type=TimingSimpleCPU --caches --l2cache` so cache statistics are meaningful.
- The official gem5 example-config documentation explicitly shows that cache sizes alone are not enough; `--caches` must also be passed for caches to be created.
- Output folders are kept separate in `outputs/cache_seq` and `outputs/cache_stride`.

## Step 9: Inspect Output

```bash
ls
ls ./outputs/hello_gem5
less ./outputs/hello_gem5/stats.txt
grep -i "simInsts\|simTicks\|ipc\|numCycles\|cache\|miss\|memory" \
./outputs/hello_gem5/stats.txt
```

- `stats.txt`: primary stats report from a gem5 run.
- `config.ini` and `config.json`: exact simulated configuration.
- `simout` and `simerr`: stdout/stderr from the simulated run.

## Step 10: Use the Makefile Flow

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
./scripts/check_env.sh
make build-gem5
make verify-gem5
make run-hello
make stats
make build-hello
make run-local-hello
make stats-local
make build-cache-test
make run-cache-seq
make run-cache-stride
make cache-stats
```

- `./scripts/check_env.sh`: checks whether the host has the required commands.
- `make verify-gem5`: checks that the gem5 checkout, `gem5.opt`, and `se.py` are all in place.
- `make build-gem5`: reruns `check-env`, then wraps `scons build/X86/gem5.opt -j2`.
- `make run-hello`: runs the first SE-mode example using `/bin/echo` into `outputs/hello_gem5`.
- `make stats`: filters key lines from `outputs/hello_gem5/stats.txt`.
- `make build-hello`: builds the local `hello.c` guest workload.
- `make run-local-hello`: runs the local static hello workload under gem5 SE mode into `outputs/hello_gem5_local`.
- `make stats-local`: filters key lines from `outputs/hello_gem5_local/stats.txt`.
- `make build-cache-test`: builds the sequential/strided memory-access workload.
- `make run-cache-seq`: runs the sequential mode into `outputs/cache_seq`.
- `make run-cache-stride`: runs the strided mode into `outputs/cache_stride`.
- `make cache-stats`: prints filtered statistics for both cache experiment runs.

## Notes

- Interview notes live in `notes/interview_notes.md`.
- A local example source file lives in `experiments/hello_gem5/hello.c`.
