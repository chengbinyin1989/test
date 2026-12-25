## led_test constraints
## Device : xcau15p-ffvb676-1-i
## Bank 84 is HDIO (LVCMOS33). Pins are legal package balls; no board schematic was given.

## Physical pins
set_property PACKAGE_PIN AC13 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

set_property PACKAGE_PIN AF14 [get_ports resetn]
set_property IOSTANDARD LVCMOS33 [get_ports resetn]

set_property PACKAGE_PIN AE13 [get_ports led_o]
set_property IOSTANDARD LVCMOS33 [get_ports led_o]
set_property DRIVE 8 [get_ports led_o]
set_property SLEW SLOW [get_ports led_o]

## Clock: 100 MHz
create_clock -period 10.000 -name clk [get_ports clk]