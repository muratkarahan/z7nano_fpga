############## clock define##################
create_clock -period 20.000 [get_ports clk]
set_property PACKAGE_PIN N18 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

############## key define##################
set_property PACKAGE_PIN P16 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]


set_property PACKAGE_PIN U17 [get_ports {da_data[0]}]
set_property PACKAGE_PIN T16 [get_ports {da_data[1]}]
set_property PACKAGE_PIN R18 [get_ports {da_data[2]}]
set_property PACKAGE_PIN T17 [get_ports {da_data[3]}]
set_property PACKAGE_PIN R17 [get_ports {da_data[4]}]
set_property PACKAGE_PIN R16 [get_ports {da_data[5]}]
set_property PACKAGE_PIN P18 [get_ports {da_data[6]}]
set_property PACKAGE_PIN N17 [get_ports {da_data[7]}]
set_property PACKAGE_PIN W18 [get_ports da_clk]

set_property SLEW FAST [get_ports {da_data[*]}]
set_property SLEW FAST [get_ports da_clk]

set_property IOSTANDARD LVCMOS33 [get_ports {da_data[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports da_clk]

set_property PACKAGE_PIN R14 [get_ports ad_clk]
set_property PACKAGE_PIN T10 [get_ports {ad_data[0]}]
set_property PACKAGE_PIN T11 [get_ports {ad_data[1]}]
set_property PACKAGE_PIN T15 [get_ports {ad_data[2]}]
set_property PACKAGE_PIN T14 [get_ports {ad_data[3]}]
set_property PACKAGE_PIN W13 [get_ports {ad_data[4]}]
set_property PACKAGE_PIN V12 [get_ports {ad_data[5]}]
set_property PACKAGE_PIN Y14 [get_ports {ad_data[6]}]
set_property PACKAGE_PIN W14 [get_ports {ad_data[7]}]

set_property SLEW FAST [get_ports ad_clk]

set_property IOSTANDARD LVCMOS33 [get_ports ad_clk]
set_property IOSTANDARD LVCMOS33 [get_ports {ad_data[*]}]

set_property PACKAGE_PIN  P14 [get_ports ad_pd]
set_property IOSTANDARD LVCMOS33 [get_ports ad_pd]
set_property PACKAGE_PIN W19 [get_ports da_pd]
set_property IOSTANDARD LVCMOS33 [get_ports da_pd]