PROJECT_DIR := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
GEM5_DIR := $(PROJECT_DIR)/tools/gem5
GEM5_BIN := $(GEM5_DIR)/build/X86/gem5.opt
HELLO_DIR := $(PROJECT_DIR)/experiments/hello_gem5
HELLO_BIN_FINDER := $(PROJECT_DIR)/scripts/find_hello_bin.sh
HELLO_BUILD := $(PROJECT_DIR)/scripts/build_hello.sh
CACHE_TEST_DIR := $(PROJECT_DIR)/experiments/simple_cache_test
CACHE_TEST_BIN_FINDER := $(PROJECT_DIR)/scripts/find_cache_test_bin.sh
CACHE_TEST_BUILD := $(PROJECT_DIR)/scripts/build_cache_test.sh
OUTDIR := $(PROJECT_DIR)/outputs/hello_gem5
LOCAL_OUTDIR := $(PROJECT_DIR)/outputs/hello_gem5_local
CACHE_SEQ_OUTDIR := $(PROJECT_DIR)/outputs/cache_seq
CACHE_STRIDE_OUTDIR := $(PROJECT_DIR)/outputs/cache_stride
SE_FINDER := $(PROJECT_DIR)/scripts/find_se_config.sh
VERIFY_GEM5 := $(PROJECT_DIR)/scripts/verify_gem5.sh
CACHE_ARGS := --cpu-type=TimingSimpleCPU --caches --l2cache --l1i_size=32KiB --l1d_size=32KiB --l2_size=256KiB

.PHONY: setup-dirs check-env verify-gem5 build-gem5 build-hello build-cache-test run-hello run-local-hello run-cache-seq run-cache-stride stats stats-local cache-stats clean-output

setup-dirs:
	mkdir -p $(PROJECT_DIR)/tools
	mkdir -p $(HELLO_DIR)
	mkdir -p $(CACHE_TEST_DIR)
	mkdir -p $(PROJECT_DIR)/scripts
	mkdir -p $(PROJECT_DIR)/notes
	mkdir -p $(PROJECT_DIR)/outputs

check-env:
	$(PROJECT_DIR)/scripts/check_env.sh

verify-gem5:
	$(VERIFY_GEM5)

build-gem5: check-env
	test -d $(GEM5_DIR)/.git || { \
		echo "gem5 repository not found at $(GEM5_DIR)"; \
		echo "Run: cd $(PROJECT_DIR)/tools && git clone https://github.com/gem5/gem5.git"; \
		exit 1; \
	}
	cd $(GEM5_DIR) && scons build/X86/gem5.opt -j2

build-hello:
	$(HELLO_BUILD)

build-cache-test:
	$(CACHE_TEST_BUILD)

run-hello: setup-dirs verify-gem5
	SE_SCRIPT=`$(SE_FINDER)` && \
	mkdir -p $(OUTDIR) && \
	$(GEM5_BIN) --outdir=$(OUTDIR) $$SE_SCRIPT -c /bin/echo -o "Hello gem5"

run-local-hello: setup-dirs build-hello verify-gem5
	HELLO_TARGET=`$(HELLO_BIN_FINDER) --require-static` && \
	SE_SCRIPT=`$(SE_FINDER)` && \
	mkdir -p $(LOCAL_OUTDIR) && \
	$(GEM5_BIN) --outdir=$(LOCAL_OUTDIR) $$SE_SCRIPT -c $$HELLO_TARGET

run-cache-seq: setup-dirs build-cache-test verify-gem5
	CACHE_TARGET=`$(CACHE_TEST_BIN_FINDER)` && \
	SE_SCRIPT=`$(SE_FINDER)` && \
	mkdir -p $(CACHE_SEQ_OUTDIR) && \
	$(GEM5_BIN) --outdir=$(CACHE_SEQ_OUTDIR) $$SE_SCRIPT $(CACHE_ARGS) -c $$CACHE_TARGET -o "seq"

run-cache-stride: setup-dirs build-cache-test verify-gem5
	CACHE_TARGET=`$(CACHE_TEST_BIN_FINDER)` && \
	SE_SCRIPT=`$(SE_FINDER)` && \
	mkdir -p $(CACHE_STRIDE_OUTDIR) && \
	$(GEM5_BIN) --outdir=$(CACHE_STRIDE_OUTDIR) $$SE_SCRIPT $(CACHE_ARGS) -c $$CACHE_TARGET -o "stride 16"

stats:
	test -f $(OUTDIR)/stats.txt || { \
		echo "stats.txt not found at $(OUTDIR)/stats.txt"; \
		echo "Run: make run-hello"; \
		exit 1; \
	}
	$(PROJECT_DIR)/scripts/inspect_stats.sh $(OUTDIR)/stats.txt

stats-local:
	test -f $(LOCAL_OUTDIR)/stats.txt || { \
		echo "stats.txt not found at $(LOCAL_OUTDIR)/stats.txt"; \
		echo "Run: make run-local-hello"; \
		exit 1; \
	}
	$(PROJECT_DIR)/scripts/inspect_stats.sh $(LOCAL_OUTDIR)/stats.txt

cache-stats:
	test -f $(CACHE_SEQ_OUTDIR)/stats.txt || { \
		echo "stats.txt not found at $(CACHE_SEQ_OUTDIR)/stats.txt"; \
		echo "Run: make run-cache-seq"; \
		exit 1; \
	}
	test -f $(CACHE_STRIDE_OUTDIR)/stats.txt || { \
		echo "stats.txt not found at $(CACHE_STRIDE_OUTDIR)/stats.txt"; \
		echo "Run: make run-cache-stride"; \
		exit 1; \
	}
	$(PROJECT_DIR)/scripts/inspect_stats.sh $(CACHE_SEQ_OUTDIR)/stats.txt
	$(PROJECT_DIR)/scripts/inspect_stats.sh $(CACHE_STRIDE_OUTDIR)/stats.txt

clean-output:
	rm -rf $(OUTDIR) $(LOCAL_OUTDIR) $(CACHE_SEQ_OUTDIR) $(CACHE_STRIDE_OUTDIR)
