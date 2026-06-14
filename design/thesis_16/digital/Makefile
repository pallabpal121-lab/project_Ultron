# ========================================================================
# Root Wrapper Makefile for 16-Sensor Project (delegates to rtl/Makefile)
# ========================================================================

SHELL := /bin/bash

# Intercept targets starting with lint, synth, sta, layout, view, see, wave to allow optional files
ifeq ($(filter lint% synth% sta% layout% view% see% wave%,$(firstword $(MAKECMDGOALS))),$(firstword $(MAKECMDGOALS)))
  FILE_ARGS := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))
  $(eval .PHONY: $(FILE_ARGS))
  $(eval $(FILE_ARGS):;@:)
endif

RTL_FILES ?= $(FILE_ARGS)

.DEFAULT_GOAL := help

.PHONY: help all flow rtl-check implementation physical lint sim cdc synth sta power-compare power-vcd-compare layout gls summary clean clean-all uvm-lint uvm-sim view wave

help:
	@$(MAKE) -C rtl help

all:
	@$(MAKE) -C rtl all $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)") $(if $(CLOCK_PERIOD),CLOCK_PERIOD="$(CLOCK_PERIOD)")

flow:
	@$(MAKE) -C rtl flow $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)") $(if $(CLOCK_PERIOD),CLOCK_PERIOD="$(CLOCK_PERIOD)")

rtl-check:
	@$(MAKE) -C rtl rtl-check $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

implementation:
	@$(MAKE) -C rtl implementation $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)") $(if $(CLOCK_PERIOD),CLOCK_PERIOD="$(CLOCK_PERIOD)")

physical:
	@$(MAKE) -C rtl physical $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)") $(if $(CLOCK_PERIOD),CLOCK_PERIOD="$(CLOCK_PERIOD)")

lint:
	@$(MAKE) -C rtl lint $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

sim:
	@$(MAKE) -C rtl sim $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

cdc:
	@$(MAKE) -C rtl cdc $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

synth:
	@$(MAKE) -C rtl synth $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

sta:
	@$(MAKE) -C rtl sta $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)") $(if $(CLOCK_PERIOD),CLOCK_PERIOD="$(CLOCK_PERIOD)")

power-compare:
	@$(MAKE) -C rtl power-compare $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

power-vcd-compare:
	@$(MAKE) -C rtl power-vcd-compare $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

layout:
	@$(MAKE) -C rtl layout $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)") $(if $(CLOCK_PERIOD),CLOCK_PERIOD="$(CLOCK_PERIOD)")

gls:
	@$(MAKE) -C rtl gls $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

summary:
	@$(MAKE) -C rtl summary

clean:
	@$(MAKE) -C rtl clean

clean-all:
	@$(MAKE) -C rtl clean-all

uvm-lint:
	@$(MAKE) -C rtl uvm-lint $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)")

uvm-sim:
	@$(MAKE) -C rtl uvm-sim $(if $(RTL_FILES),RTL_FILES="$(RTL_FILES)") $(if $(SIM),SIM="$(SIM)") $(if $(UVM_TESTNAME),UVM_TESTNAME="$(UVM_TESTNAME)")

view:
	@$(MAKE) -C rtl view

wave:
	@$(MAKE) -C rtl wave
