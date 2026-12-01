## Pin constraints for the Digilent Cmod A7 (pin names follow Digilent's master XDC).

set_property -dict { PACKAGE_PIN L17 IOSTANDARD LVCMOS33 } [get_ports sysclk]
create_clock -name sysclk -period 83.33 [get_ports sysclk]

set_property -dict { PACKAGE_PIN A17 IOSTANDARD LVCMOS33 } [get_ports {led[0]}]
set_property -dict { PACKAGE_PIN C16 IOSTANDARD LVCMOS33 } [get_ports {led[1]}]
set_property -dict { PACKAGE_PIN A18 IOSTANDARD LVCMOS33 } [get_ports {btn[0]}]
set_property -dict { PACKAGE_PIN B18 IOSTANDARD LVCMOS33 } [get_ports {btn[1]}]

## USB serial port (names are from the FTDI chip's point of view)
set_property -dict { PACKAGE_PIN J18 IOSTANDARD LVCMOS33 } [get_ports uart_rxd_out]
set_property -dict { PACKAGE_PIN J17 IOSTANDARD LVCMOS33 } [get_ports uart_txd_in]

## The two PIO pins: DIP pin 1 = PIN0, DIP pin 2 = PIN1, with weak pull-ups.
## I2C needs proper external pull-ups (a few kilohms to 3.3 V).
set_property -dict { PACKAGE_PIN M3 IOSTANDARD LVCMOS33 PULLUP true } [get_ports pio1]
set_property -dict { PACKAGE_PIN L3 IOSTANDARD LVCMOS33 PULLUP true } [get_ports pio2]

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

## Inputs from outside are synchronised in the design; outputs have no timing requirement.
set_false_path -from [get_ports {btn[*] uart_txd_in pio1 pio2}]
set_false_path -to   [get_ports {led[*] uart_rxd_out pio1 pio2}]
