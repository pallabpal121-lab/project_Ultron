CONTAINER_NAME = iic-osic-tools_xvnc_uid_1000

.PHONY: all compile run clean

all: compile run

compile:
	docker exec -i $(CONTAINER_NAME) bash -lc 'cd /foss/designs/mixed_signal_demo && python3 build_cosim.py'

run:
	docker exec -i $(CONTAINER_NAME) bash -lc 'cd /foss/designs/mixed_signal_demo && ngspice tb_mixed.cir'

clean:
	rm -rf counter.so counter_obj_dir obj_dir digital_devices.h verilated.o
	rm -f output.txt test.cir vlnggen
