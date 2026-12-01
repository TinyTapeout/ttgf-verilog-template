# Build the Cmod A7 bitstream with Vivado, from the repository root:
#
#   vivado -mode batch -source fpga/build.tcl                          (Cmod A7-35T)
#   vivado -mode batch -source fpga/build.tcl -tclargs xc7a15tcpg236-1 (Cmod A7-15T)
#
# The result is fpga/build/piolite_cmod_a7.bit

set part [expr {[llength $argv] > 0 ? [lindex $argv 0] : "xc7a35tcpg236-1"}]
set here [file dirname [file normalize [info script]]]
file mkdir $here/build

read_verilog [list \
    $here/cmod_a7_top.v \
    $here/piolite_fpga.v \
    $here/piolite_bridge.v \
    $here/../src/project.v \
    $here/../src/piolite.v ]
read_xdc $here/cmod_a7.xdc

synth_design -top cmod_a7_top -part $part
opt_design
place_design
route_design

report_utilization    -file $here/build/utilization.rpt
report_timing_summary -file $here/build/timing.rpt
write_bitstream -force $here/build/piolite_cmod_a7.bit
