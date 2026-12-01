# 100MHz system clock
set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports {sys_clk}]

# Bank 0 voltage settings (required)
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

# Reset switches
set_property -dict {PACKAGE_PIN V2 IOSTANDARD LVCMOS33} [get_ports {clk_reset}]
set_property -dict {PACKAGE_PIN U2 IOSTANDARD LVCMOS33} [get_ports {ext_reset}]

# Vehicle speed selector switches
set_property -dict {PACKAGE_PIN U1 IOSTANDARD LVCMOS33} [get_ports {speed_sel[0]}]
set_property -dict {PACKAGE_PIN T2 IOSTANDARD LVCMOS33} [get_ports {speed_sel[1]}]

# Inter-board UART RX (from stimulus board's Pmod TX pin)
set_property -dict {PACKAGE_PIN A14 IOSTANDARD LVCMOS33} [get_ports {rx_uart}]

# UART TX to this board's own PC (via onboard USB-UART bridge)
set_property -dict {PACKAGE_PIN U11 IOSTANDARD LVCMOS33} [get_ports {tx_final}]