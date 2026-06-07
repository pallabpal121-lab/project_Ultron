SIM ?= icarus

TOPLEVEL_LANG = verilog
TOPLEVEL = tb

MODULE = test_counter

VERILOG_SOURCES = $(PWD)/../../counter.v \
                   $(PWD)/tb_counter.sv

COMPILE_ARGS += -g2012

export PYTHONPATH := $(PWD):$(PYTHONPATH)

export COCOTB_REDUCED_LOG_FMT = 1
export COCOTB_RESULTS_FILE ?= results.xml

include $(shell cocotb-config --makefiles)/Makefile.sim
