# Simulates the FPGA harness (serial bridge + chip) with the PC-side driver.
#   make -B
SIM ?= icarus
TOPLEVEL_LANG ?= verilog
HERE := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

VERILOG_SOURCES += $(HERE)/../../src/project.v $(HERE)/../../src/piolite.v
VERILOG_SOURCES += $(HERE)/../piolite_bridge.v $(HERE)/../piolite_fpga.v $(HERE)/tb_fpga.v
TOPLEVEL = tb_fpga
COCOTB_TEST_MODULES = test_fpga

include $(shell cocotb-config --makefiles)/Makefile.sim
