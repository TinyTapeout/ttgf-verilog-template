# Makefile
# See https://docs.cocotb.org/en/stable/quickstart.html for more info

# defaults
SIM ?= icarus
FST ?= -fst # Use more efficient FST format
TOPLEVEL_LANG ?= verilog
SRC_DIR = $(PWD)/../src
PROJECT_SOURCES = \
	main/triple_t_devEclipse2.v \
	main/standalone/brains.v\
	main/standalone/chipset_bridge.v\
	main/standalone/clock_addr_wall.v\
	main/standalone/pin_gpio_mux.v\
	main/standalone/serial_io_engine.v\
	main/standalone/spi_flash_ctrl.v\
	main/alu/native_wrapper_sim.v\
	main/standalone/octalram_opi_ctrl.v\
	main/thread/ternary_pc_12t.v\
	main/alu/simulated/bt_add3_4t.v \
	main/alu/simulated/bt_fa_1t.v \
	main/alu/simulated/bt_fa3_1t.v \
	main/alu/simulated/bt_mul_4t.v \
	main/alu/simulated/tritwise_1.v \
	main/alu/simulated/tritwise_2.v \
	main/alu/simulated/tritwise_3.v \
	main/collab/components/sram/macros/128x8dp_3v3r/saad_macros.v \
	t3_harness.v
	
ifneq ($(GATES),yes)

# RTL simulation:
SIM_BUILD				= sim_build/rtl
VERILOG_SOURCES += $(addprefix $(SRC_DIR)/,$(PROJECT_SOURCES))

else

# Gate level simulation:
SIM_BUILD				= sim_build/gl
COMPILE_ARGS    += -DGL_TEST
COMPILE_ARGS    += -DFUNCTIONAL
COMPILE_ARGS    += -DUSE_POWER_PINS
COMPILE_ARGS    += -DSIM
COMPILE_ARGS    += -DUNIT_DELAY=\#1
VERILOG_SOURCES += $(PDK_ROOT)/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/verilog/primitives.v
VERILOG_SOURCES += $(PDK_ROOT)/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/verilog/gf180mcu_fd_sc_mcu7t5v0.v

# this gets copied in by the GDS action workflow
VERILOG_SOURCES += $(PWD)/gate_level_netlist.v
VERILOG_SOURCES += $(PWD)/../src/silicon_art_macro_m4.v

endif

# Allow sharing configuration between design and testbench via `include`:
COMPILE_ARGS 		+= -I$(SRC_DIR)

# Include the testbench sources:
VERILOG_SOURCES += $(PWD)/tb.v
TOPLEVEL = tb

# List test modules to run, separated by commas and without the .py suffix:
COCOTB_TEST_MODULES = test

# include cocotb's make rules to take care of the simulator setup
include $(shell cocotb-config --makefiles)/Makefile.sim
