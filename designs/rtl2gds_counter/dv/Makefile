SIM ?= iverilog

.PHONY: lint sim formal all clean

all: lint sim formal

lint:
	./lint/run_lint.sh

sim:
	$(MAKE) -C cocotb SIM=$(SIM)

formal:
	cd formal && sby -f counter.sby

clean:
	rm -rf cocotb/sim_build
	rm -f cocotb/results.xml
	rm -rf cocotb/__pycache__
	rm -rf cocotb/.pytest_cache
	rm -rf formal/counter
