# hello_gem5

This folder is for the first syscall-emulation experiment.

Useful commands after gem5 is built:

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
./scripts/build_hello.sh
```

- This tries `gcc -O2 -static` first and writes `hello_static` on success.
- If static linking fails, it falls back to `hello` and prints a warning.
- For gem5 SE mode, prefer the static binary.

Manual commands:

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
gcc -O2 -static -o ./experiments/hello_gem5/hello_static \
    ./experiments/hello_gem5/hello.c
```

If static linking fails on your Ubuntu setup, use:

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
gcc -O2 -o ./experiments/hello_gem5/hello \
    ./experiments/hello_gem5/hello.c
```

Make targets:

```bash
cd /home/pallab-pal/eda/design/DRAM_proj
make build-hello
make run-local-hello
make stats-local
```
