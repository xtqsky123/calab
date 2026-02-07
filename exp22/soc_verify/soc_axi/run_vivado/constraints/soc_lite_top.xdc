#set_property SEVERITY {Warning} [get_drc_checks RTSTAT-2]
#时钟信号连接
set_property PACKAGE_PIN AC19 [get_ports clk]
set_property CLOCK_DEDICATED_ROUTE BACKBONE [get_nets clk]
create_clock -period 10.000 -name clk -waveform {0.000 5.000} [get_ports clk]

#reset
set_property PACKAGE_PIN Y3 [get_ports resetn]


#LED
set_property PACKAGE_PIN K23 [get_ports {led[0]}]
set_property PACKAGE_PIN J21 [get_ports {led[1]}]
set_property PACKAGE_PIN H23 [get_ports {led[2]}]
set_property PACKAGE_PIN J19 [get_ports {led[3]}]
set_property PACKAGE_PIN G9 [get_ports {led[4]}]
set_property PACKAGE_PIN J26 [get_ports {led[5]}]
set_property PACKAGE_PIN J23 [get_ports {led[6]}]
set_property PACKAGE_PIN J8 [get_ports {led[7]}]
set_property PACKAGE_PIN H8 [get_ports {led[8]}]
set_property PACKAGE_PIN G8 [get_ports {led[9]}]
set_property PACKAGE_PIN F7 [get_ports {led[10]}]
set_property PACKAGE_PIN A4 [get_ports {led[11]}]
set_property PACKAGE_PIN A5 [get_ports {led[12]}]
set_property PACKAGE_PIN A3 [get_ports {led[13]}]
set_property PACKAGE_PIN D5 [get_ports {led[14]}]
set_property PACKAGE_PIN H7 [get_ports {led[15]}]

#led_rg 0/1
set_property PACKAGE_PIN G7 [get_ports {led_rg0[0]}]
set_property PACKAGE_PIN F8 [get_ports {led_rg0[1]}]
set_property PACKAGE_PIN B5 [get_ports {led_rg1[0]}]
set_property PACKAGE_PIN D6 [get_ports {led_rg1[1]}]

#NUM
set_property PACKAGE_PIN D3 [get_ports {num_csn[7]}]
set_property PACKAGE_PIN D25 [get_ports {num_csn[6]}]
set_property PACKAGE_PIN D26 [get_ports {num_csn[5]}]
set_property PACKAGE_PIN E25 [get_ports {num_csn[4]}]
set_property PACKAGE_PIN E26 [get_ports {num_csn[3]}]
set_property PACKAGE_PIN G25 [get_ports {num_csn[2]}]
set_property PACKAGE_PIN G26 [get_ports {num_csn[1]}]
set_property PACKAGE_PIN H26 [get_ports {num_csn[0]}]

set_property PACKAGE_PIN C3 [get_ports {num_a_g[0]}]
set_property PACKAGE_PIN E6 [get_ports {num_a_g[1]}]
set_property PACKAGE_PIN B2 [get_ports {num_a_g[2]}]
set_property PACKAGE_PIN B4 [get_ports {num_a_g[3]}]
set_property PACKAGE_PIN E5 [get_ports {num_a_g[4]}]
set_property PACKAGE_PIN D4 [get_ports {num_a_g[5]}]
set_property PACKAGE_PIN A2 [get_ports {num_a_g[6]}]
#set_property PACKAGE_PIN C4 :DP

#num_data
set_property PACKAGE_PIN U24 [get_ports {num_data[0]}]
set_property PACKAGE_PIN U25 [get_ports {num_data[1]}]
set_property PACKAGE_PIN U26 [get_ports {num_data[2]}]
set_property PACKAGE_PIN V26 [get_ports {num_data[3]}]
set_property PACKAGE_PIN W26 [get_ports {num_data[4]}]
set_property PACKAGE_PIN AB26 [get_ports {num_data[5]}]
set_property PACKAGE_PIN AC26 [get_ports {num_data[6]}]
set_property PACKAGE_PIN W25 [get_ports {num_data[7]}]
set_property PACKAGE_PIN Y26 [get_ports {num_data[8]}]
set_property PACKAGE_PIN Y25 [get_ports {num_data[9]}]
set_property PACKAGE_PIN V24 [get_ports {num_data[10]}]
set_property PACKAGE_PIN AB25 [get_ports {num_data[11]}]
set_property PACKAGE_PIN AA23 [get_ports {num_data[12]}]
set_property PACKAGE_PIN V23 [get_ports {num_data[13]}]
set_property PACKAGE_PIN W23 [get_ports {num_data[14]}]
set_property PACKAGE_PIN Y22 [get_ports {num_data[15]}]
set_property PACKAGE_PIN Y23 [get_ports {num_data[16]}]
set_property PACKAGE_PIN U22 [get_ports {num_data[17]}]
set_property PACKAGE_PIN V22 [get_ports {num_data[18]}]
set_property PACKAGE_PIN U21 [get_ports {num_data[19]}]
set_property PACKAGE_PIN V21 [get_ports {num_data[20]}]
set_property PACKAGE_PIN T20 [get_ports {num_data[21]}]
set_property PACKAGE_PIN T19 [get_ports {num_data[22]}]
set_property PACKAGE_PIN U15 [get_ports {num_data[23]}]
set_property PACKAGE_PIN U16 [get_ports {num_data[24]}]
set_property PACKAGE_PIN U14 [get_ports {num_data[25]}]
set_property PACKAGE_PIN V14 [get_ports {num_data[26]}]
set_property PACKAGE_PIN V16 [get_ports {num_data[27]}]
set_property PACKAGE_PIN V17 [get_ports {num_data[28]}]
set_property PACKAGE_PIN U17 [get_ports {num_data[29]}]
set_property PACKAGE_PIN R7 [get_ports {num_data[30]}]
set_property PACKAGE_PIN R6 [get_ports {num_data[31]}]

#switch
set_property PACKAGE_PIN AC21 [get_ports {switch[7]}]
set_property PACKAGE_PIN AD24 [get_ports {switch[6]}]
set_property PACKAGE_PIN AC22 [get_ports {switch[5]}]
set_property PACKAGE_PIN AC23 [get_ports {switch[4]}]
set_property PACKAGE_PIN AB6 [get_ports {switch[3]}]
set_property PACKAGE_PIN W6 [get_ports {switch[2]}]
set_property PACKAGE_PIN AA7 [get_ports {switch[1]}]
set_property PACKAGE_PIN Y6 [get_ports {switch[0]}]

#btn_key
set_property PACKAGE_PIN V8 [get_ports {btn_key_col[0]}]
set_property PACKAGE_PIN V9 [get_ports {btn_key_col[1]}]
set_property PACKAGE_PIN Y8 [get_ports {btn_key_col[2]}]
set_property PACKAGE_PIN V7 [get_ports {btn_key_col[3]}]
set_property PACKAGE_PIN U7 [get_ports {btn_key_row[0]}]
set_property PACKAGE_PIN W8 [get_ports {btn_key_row[1]}]
set_property PACKAGE_PIN Y7 [get_ports {btn_key_row[2]}]
set_property PACKAGE_PIN AA8 [get_ports {btn_key_row[3]}]

#btn_step
set_property PACKAGE_PIN Y5 [get_ports {btn_step[0]}]
set_property PACKAGE_PIN V6 [get_ports {btn_step[1]}]

set_property IOSTANDARD LVCMOS33 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports resetn]
set_property IOSTANDARD LVCMOS33 [get_ports {led[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_rg0[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_rg1[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {num_a_g[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {num_csn[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {switch[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {btn_key_col[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {btn_key_row[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {btn_step[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {num_data[*]}]


set_false_path -from [get_clocks -of_objects [get_pins pll.clk_pll/inst/plle2_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins pll.clk_pll/inst/plle2_adv_inst/CLKOUT0]]
set_false_path -from [get_clocks -of_objects [get_pins pll.clk_pll/inst/plle2_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins pll.clk_pll/inst/plle2_adv_inst/CLKOUT1]]

create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 1024 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list pll.clk_pll/inst/cpu_clk]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 32 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {u_cpu/my_core/data_sram_wdata[0]} {u_cpu/my_core/data_sram_wdata[1]} {u_cpu/my_core/data_sram_wdata[2]} {u_cpu/my_core/data_sram_wdata[3]} {u_cpu/my_core/data_sram_wdata[4]} {u_cpu/my_core/data_sram_wdata[5]} {u_cpu/my_core/data_sram_wdata[6]} {u_cpu/my_core/data_sram_wdata[7]} {u_cpu/my_core/data_sram_wdata[8]} {u_cpu/my_core/data_sram_wdata[9]} {u_cpu/my_core/data_sram_wdata[10]} {u_cpu/my_core/data_sram_wdata[11]} {u_cpu/my_core/data_sram_wdata[12]} {u_cpu/my_core/data_sram_wdata[13]} {u_cpu/my_core/data_sram_wdata[14]} {u_cpu/my_core/data_sram_wdata[15]} {u_cpu/my_core/data_sram_wdata[16]} {u_cpu/my_core/data_sram_wdata[17]} {u_cpu/my_core/data_sram_wdata[18]} {u_cpu/my_core/data_sram_wdata[19]} {u_cpu/my_core/data_sram_wdata[20]} {u_cpu/my_core/data_sram_wdata[21]} {u_cpu/my_core/data_sram_wdata[22]} {u_cpu/my_core/data_sram_wdata[23]} {u_cpu/my_core/data_sram_wdata[24]} {u_cpu/my_core/data_sram_wdata[25]} {u_cpu/my_core/data_sram_wdata[26]} {u_cpu/my_core/data_sram_wdata[27]} {u_cpu/my_core/data_sram_wdata[28]} {u_cpu/my_core/data_sram_wdata[29]} {u_cpu/my_core/data_sram_wdata[30]} {u_cpu/my_core/data_sram_wdata[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 4 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {u_cpu/my_core/inst_sram_wstrb[0]} {u_cpu/my_core/inst_sram_wstrb[1]} {u_cpu/my_core/inst_sram_wstrb[2]} {u_cpu/my_core/inst_sram_wstrb[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 32 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {u_cpu/my_core/inst_sram_rdata[0]} {u_cpu/my_core/inst_sram_rdata[1]} {u_cpu/my_core/inst_sram_rdata[2]} {u_cpu/my_core/inst_sram_rdata[3]} {u_cpu/my_core/inst_sram_rdata[4]} {u_cpu/my_core/inst_sram_rdata[5]} {u_cpu/my_core/inst_sram_rdata[6]} {u_cpu/my_core/inst_sram_rdata[7]} {u_cpu/my_core/inst_sram_rdata[8]} {u_cpu/my_core/inst_sram_rdata[9]} {u_cpu/my_core/inst_sram_rdata[10]} {u_cpu/my_core/inst_sram_rdata[11]} {u_cpu/my_core/inst_sram_rdata[12]} {u_cpu/my_core/inst_sram_rdata[13]} {u_cpu/my_core/inst_sram_rdata[14]} {u_cpu/my_core/inst_sram_rdata[15]} {u_cpu/my_core/inst_sram_rdata[16]} {u_cpu/my_core/inst_sram_rdata[17]} {u_cpu/my_core/inst_sram_rdata[18]} {u_cpu/my_core/inst_sram_rdata[19]} {u_cpu/my_core/inst_sram_rdata[20]} {u_cpu/my_core/inst_sram_rdata[21]} {u_cpu/my_core/inst_sram_rdata[22]} {u_cpu/my_core/inst_sram_rdata[23]} {u_cpu/my_core/inst_sram_rdata[24]} {u_cpu/my_core/inst_sram_rdata[25]} {u_cpu/my_core/inst_sram_rdata[26]} {u_cpu/my_core/inst_sram_rdata[27]} {u_cpu/my_core/inst_sram_rdata[28]} {u_cpu/my_core/inst_sram_rdata[29]} {u_cpu/my_core/inst_sram_rdata[30]} {u_cpu/my_core/inst_sram_rdata[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 32 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {u_cpu/my_core/data_sram_rdata[0]} {u_cpu/my_core/data_sram_rdata[1]} {u_cpu/my_core/data_sram_rdata[2]} {u_cpu/my_core/data_sram_rdata[3]} {u_cpu/my_core/data_sram_rdata[4]} {u_cpu/my_core/data_sram_rdata[5]} {u_cpu/my_core/data_sram_rdata[6]} {u_cpu/my_core/data_sram_rdata[7]} {u_cpu/my_core/data_sram_rdata[8]} {u_cpu/my_core/data_sram_rdata[9]} {u_cpu/my_core/data_sram_rdata[10]} {u_cpu/my_core/data_sram_rdata[11]} {u_cpu/my_core/data_sram_rdata[12]} {u_cpu/my_core/data_sram_rdata[13]} {u_cpu/my_core/data_sram_rdata[14]} {u_cpu/my_core/data_sram_rdata[15]} {u_cpu/my_core/data_sram_rdata[16]} {u_cpu/my_core/data_sram_rdata[17]} {u_cpu/my_core/data_sram_rdata[18]} {u_cpu/my_core/data_sram_rdata[19]} {u_cpu/my_core/data_sram_rdata[20]} {u_cpu/my_core/data_sram_rdata[21]} {u_cpu/my_core/data_sram_rdata[22]} {u_cpu/my_core/data_sram_rdata[23]} {u_cpu/my_core/data_sram_rdata[24]} {u_cpu/my_core/data_sram_rdata[25]} {u_cpu/my_core/data_sram_rdata[26]} {u_cpu/my_core/data_sram_rdata[27]} {u_cpu/my_core/data_sram_rdata[28]} {u_cpu/my_core/data_sram_rdata[29]} {u_cpu/my_core/data_sram_rdata[30]} {u_cpu/my_core/data_sram_rdata[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 32 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {u_cpu/my_core/inst_sram_addr[0]} {u_cpu/my_core/inst_sram_addr[1]} {u_cpu/my_core/inst_sram_addr[2]} {u_cpu/my_core/inst_sram_addr[3]} {u_cpu/my_core/inst_sram_addr[4]} {u_cpu/my_core/inst_sram_addr[5]} {u_cpu/my_core/inst_sram_addr[6]} {u_cpu/my_core/inst_sram_addr[7]} {u_cpu/my_core/inst_sram_addr[8]} {u_cpu/my_core/inst_sram_addr[9]} {u_cpu/my_core/inst_sram_addr[10]} {u_cpu/my_core/inst_sram_addr[11]} {u_cpu/my_core/inst_sram_addr[12]} {u_cpu/my_core/inst_sram_addr[13]} {u_cpu/my_core/inst_sram_addr[14]} {u_cpu/my_core/inst_sram_addr[15]} {u_cpu/my_core/inst_sram_addr[16]} {u_cpu/my_core/inst_sram_addr[17]} {u_cpu/my_core/inst_sram_addr[18]} {u_cpu/my_core/inst_sram_addr[19]} {u_cpu/my_core/inst_sram_addr[20]} {u_cpu/my_core/inst_sram_addr[21]} {u_cpu/my_core/inst_sram_addr[22]} {u_cpu/my_core/inst_sram_addr[23]} {u_cpu/my_core/inst_sram_addr[24]} {u_cpu/my_core/inst_sram_addr[25]} {u_cpu/my_core/inst_sram_addr[26]} {u_cpu/my_core/inst_sram_addr[27]} {u_cpu/my_core/inst_sram_addr[28]} {u_cpu/my_core/inst_sram_addr[29]} {u_cpu/my_core/inst_sram_addr[30]} {u_cpu/my_core/inst_sram_addr[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 32 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {u_cpu/my_core/inst_sram_wdata[0]} {u_cpu/my_core/inst_sram_wdata[1]} {u_cpu/my_core/inst_sram_wdata[2]} {u_cpu/my_core/inst_sram_wdata[3]} {u_cpu/my_core/inst_sram_wdata[4]} {u_cpu/my_core/inst_sram_wdata[5]} {u_cpu/my_core/inst_sram_wdata[6]} {u_cpu/my_core/inst_sram_wdata[7]} {u_cpu/my_core/inst_sram_wdata[8]} {u_cpu/my_core/inst_sram_wdata[9]} {u_cpu/my_core/inst_sram_wdata[10]} {u_cpu/my_core/inst_sram_wdata[11]} {u_cpu/my_core/inst_sram_wdata[12]} {u_cpu/my_core/inst_sram_wdata[13]} {u_cpu/my_core/inst_sram_wdata[14]} {u_cpu/my_core/inst_sram_wdata[15]} {u_cpu/my_core/inst_sram_wdata[16]} {u_cpu/my_core/inst_sram_wdata[17]} {u_cpu/my_core/inst_sram_wdata[18]} {u_cpu/my_core/inst_sram_wdata[19]} {u_cpu/my_core/inst_sram_wdata[20]} {u_cpu/my_core/inst_sram_wdata[21]} {u_cpu/my_core/inst_sram_wdata[22]} {u_cpu/my_core/inst_sram_wdata[23]} {u_cpu/my_core/inst_sram_wdata[24]} {u_cpu/my_core/inst_sram_wdata[25]} {u_cpu/my_core/inst_sram_wdata[26]} {u_cpu/my_core/inst_sram_wdata[27]} {u_cpu/my_core/inst_sram_wdata[28]} {u_cpu/my_core/inst_sram_wdata[29]} {u_cpu/my_core/inst_sram_wdata[30]} {u_cpu/my_core/inst_sram_wdata[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 32 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list {u_cpu/my_core/data_sram_addr[0]} {u_cpu/my_core/data_sram_addr[1]} {u_cpu/my_core/data_sram_addr[2]} {u_cpu/my_core/data_sram_addr[3]} {u_cpu/my_core/data_sram_addr[4]} {u_cpu/my_core/data_sram_addr[5]} {u_cpu/my_core/data_sram_addr[6]} {u_cpu/my_core/data_sram_addr[7]} {u_cpu/my_core/data_sram_addr[8]} {u_cpu/my_core/data_sram_addr[9]} {u_cpu/my_core/data_sram_addr[10]} {u_cpu/my_core/data_sram_addr[11]} {u_cpu/my_core/data_sram_addr[12]} {u_cpu/my_core/data_sram_addr[13]} {u_cpu/my_core/data_sram_addr[14]} {u_cpu/my_core/data_sram_addr[15]} {u_cpu/my_core/data_sram_addr[16]} {u_cpu/my_core/data_sram_addr[17]} {u_cpu/my_core/data_sram_addr[18]} {u_cpu/my_core/data_sram_addr[19]} {u_cpu/my_core/data_sram_addr[20]} {u_cpu/my_core/data_sram_addr[21]} {u_cpu/my_core/data_sram_addr[22]} {u_cpu/my_core/data_sram_addr[23]} {u_cpu/my_core/data_sram_addr[24]} {u_cpu/my_core/data_sram_addr[25]} {u_cpu/my_core/data_sram_addr[26]} {u_cpu/my_core/data_sram_addr[27]} {u_cpu/my_core/data_sram_addr[28]} {u_cpu/my_core/data_sram_addr[29]} {u_cpu/my_core/data_sram_addr[30]} {u_cpu/my_core/data_sram_addr[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 2 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list {u_cpu/my_core/data_sram_size[0]} {u_cpu/my_core/data_sram_size[1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 2 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list {u_cpu/my_core/inst_sram_size[0]} {u_cpu/my_core/inst_sram_size[1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 32 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list {u_cpu/my_core/inst_ID[0]} {u_cpu/my_core/inst_ID[1]} {u_cpu/my_core/inst_ID[2]} {u_cpu/my_core/inst_ID[3]} {u_cpu/my_core/inst_ID[4]} {u_cpu/my_core/inst_ID[5]} {u_cpu/my_core/inst_ID[6]} {u_cpu/my_core/inst_ID[7]} {u_cpu/my_core/inst_ID[8]} {u_cpu/my_core/inst_ID[9]} {u_cpu/my_core/inst_ID[10]} {u_cpu/my_core/inst_ID[11]} {u_cpu/my_core/inst_ID[12]} {u_cpu/my_core/inst_ID[13]} {u_cpu/my_core/inst_ID[14]} {u_cpu/my_core/inst_ID[15]} {u_cpu/my_core/inst_ID[16]} {u_cpu/my_core/inst_ID[17]} {u_cpu/my_core/inst_ID[18]} {u_cpu/my_core/inst_ID[19]} {u_cpu/my_core/inst_ID[20]} {u_cpu/my_core/inst_ID[21]} {u_cpu/my_core/inst_ID[22]} {u_cpu/my_core/inst_ID[23]} {u_cpu/my_core/inst_ID[24]} {u_cpu/my_core/inst_ID[25]} {u_cpu/my_core/inst_ID[26]} {u_cpu/my_core/inst_ID[27]} {u_cpu/my_core/inst_ID[28]} {u_cpu/my_core/inst_ID[29]} {u_cpu/my_core/inst_ID[30]} {u_cpu/my_core/inst_ID[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 32 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list {u_cpu/my_core/inst_IF[0]} {u_cpu/my_core/inst_IF[1]} {u_cpu/my_core/inst_IF[2]} {u_cpu/my_core/inst_IF[3]} {u_cpu/my_core/inst_IF[4]} {u_cpu/my_core/inst_IF[5]} {u_cpu/my_core/inst_IF[6]} {u_cpu/my_core/inst_IF[7]} {u_cpu/my_core/inst_IF[8]} {u_cpu/my_core/inst_IF[9]} {u_cpu/my_core/inst_IF[10]} {u_cpu/my_core/inst_IF[11]} {u_cpu/my_core/inst_IF[12]} {u_cpu/my_core/inst_IF[13]} {u_cpu/my_core/inst_IF[14]} {u_cpu/my_core/inst_IF[15]} {u_cpu/my_core/inst_IF[16]} {u_cpu/my_core/inst_IF[17]} {u_cpu/my_core/inst_IF[18]} {u_cpu/my_core/inst_IF[19]} {u_cpu/my_core/inst_IF[20]} {u_cpu/my_core/inst_IF[21]} {u_cpu/my_core/inst_IF[22]} {u_cpu/my_core/inst_IF[23]} {u_cpu/my_core/inst_IF[24]} {u_cpu/my_core/inst_IF[25]} {u_cpu/my_core/inst_IF[26]} {u_cpu/my_core/inst_IF[27]} {u_cpu/my_core/inst_IF[28]} {u_cpu/my_core/inst_IF[29]} {u_cpu/my_core/inst_IF[30]} {u_cpu/my_core/inst_IF[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe11]
set_property port_width 32 [get_debug_ports u_ila_0/probe11]
connect_debug_port u_ila_0/probe11 [get_nets [list {u_cpu/my_core/inst_EX[0]} {u_cpu/my_core/inst_EX[1]} {u_cpu/my_core/inst_EX[2]} {u_cpu/my_core/inst_EX[3]} {u_cpu/my_core/inst_EX[4]} {u_cpu/my_core/inst_EX[5]} {u_cpu/my_core/inst_EX[6]} {u_cpu/my_core/inst_EX[7]} {u_cpu/my_core/inst_EX[8]} {u_cpu/my_core/inst_EX[9]} {u_cpu/my_core/inst_EX[10]} {u_cpu/my_core/inst_EX[11]} {u_cpu/my_core/inst_EX[12]} {u_cpu/my_core/inst_EX[13]} {u_cpu/my_core/inst_EX[14]} {u_cpu/my_core/inst_EX[15]} {u_cpu/my_core/inst_EX[16]} {u_cpu/my_core/inst_EX[17]} {u_cpu/my_core/inst_EX[18]} {u_cpu/my_core/inst_EX[19]} {u_cpu/my_core/inst_EX[20]} {u_cpu/my_core/inst_EX[21]} {u_cpu/my_core/inst_EX[22]} {u_cpu/my_core/inst_EX[23]} {u_cpu/my_core/inst_EX[24]} {u_cpu/my_core/inst_EX[25]} {u_cpu/my_core/inst_EX[26]} {u_cpu/my_core/inst_EX[27]} {u_cpu/my_core/inst_EX[28]} {u_cpu/my_core/inst_EX[29]} {u_cpu/my_core/inst_EX[30]} {u_cpu/my_core/inst_EX[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe12]
set_property port_width 4 [get_debug_ports u_ila_0/probe12]
connect_debug_port u_ila_0/probe12 [get_nets [list {u_cpu/my_core/data_sram_wstrb[0]} {u_cpu/my_core/data_sram_wstrb[1]} {u_cpu/my_core/data_sram_wstrb[2]} {u_cpu/my_core/data_sram_wstrb[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe13]
set_property port_width 32 [get_debug_ports u_ila_0/probe13]
connect_debug_port u_ila_0/probe13 [get_nets [list {u_cpu/my_core/pc_EX[0]} {u_cpu/my_core/pc_EX[1]} {u_cpu/my_core/pc_EX[2]} {u_cpu/my_core/pc_EX[3]} {u_cpu/my_core/pc_EX[4]} {u_cpu/my_core/pc_EX[5]} {u_cpu/my_core/pc_EX[6]} {u_cpu/my_core/pc_EX[7]} {u_cpu/my_core/pc_EX[8]} {u_cpu/my_core/pc_EX[9]} {u_cpu/my_core/pc_EX[10]} {u_cpu/my_core/pc_EX[11]} {u_cpu/my_core/pc_EX[12]} {u_cpu/my_core/pc_EX[13]} {u_cpu/my_core/pc_EX[14]} {u_cpu/my_core/pc_EX[15]} {u_cpu/my_core/pc_EX[16]} {u_cpu/my_core/pc_EX[17]} {u_cpu/my_core/pc_EX[18]} {u_cpu/my_core/pc_EX[19]} {u_cpu/my_core/pc_EX[20]} {u_cpu/my_core/pc_EX[21]} {u_cpu/my_core/pc_EX[22]} {u_cpu/my_core/pc_EX[23]} {u_cpu/my_core/pc_EX[24]} {u_cpu/my_core/pc_EX[25]} {u_cpu/my_core/pc_EX[26]} {u_cpu/my_core/pc_EX[27]} {u_cpu/my_core/pc_EX[28]} {u_cpu/my_core/pc_EX[29]} {u_cpu/my_core/pc_EX[30]} {u_cpu/my_core/pc_EX[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe14]
set_property port_width 32 [get_debug_ports u_ila_0/probe14]
connect_debug_port u_ila_0/probe14 [get_nets [list {u_cpu/my_core/pc[0]} {u_cpu/my_core/pc[1]} {u_cpu/my_core/pc[2]} {u_cpu/my_core/pc[3]} {u_cpu/my_core/pc[4]} {u_cpu/my_core/pc[5]} {u_cpu/my_core/pc[6]} {u_cpu/my_core/pc[7]} {u_cpu/my_core/pc[8]} {u_cpu/my_core/pc[9]} {u_cpu/my_core/pc[10]} {u_cpu/my_core/pc[11]} {u_cpu/my_core/pc[12]} {u_cpu/my_core/pc[13]} {u_cpu/my_core/pc[14]} {u_cpu/my_core/pc[15]} {u_cpu/my_core/pc[16]} {u_cpu/my_core/pc[17]} {u_cpu/my_core/pc[18]} {u_cpu/my_core/pc[19]} {u_cpu/my_core/pc[20]} {u_cpu/my_core/pc[21]} {u_cpu/my_core/pc[22]} {u_cpu/my_core/pc[23]} {u_cpu/my_core/pc[24]} {u_cpu/my_core/pc[25]} {u_cpu/my_core/pc[26]} {u_cpu/my_core/pc[27]} {u_cpu/my_core/pc[28]} {u_cpu/my_core/pc[29]} {u_cpu/my_core/pc[30]} {u_cpu/my_core/pc[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe15]
set_property port_width 32 [get_debug_ports u_ila_0/probe15]
connect_debug_port u_ila_0/probe15 [get_nets [list {u_cpu/my_core/pc_ID[0]} {u_cpu/my_core/pc_ID[1]} {u_cpu/my_core/pc_ID[2]} {u_cpu/my_core/pc_ID[3]} {u_cpu/my_core/pc_ID[4]} {u_cpu/my_core/pc_ID[5]} {u_cpu/my_core/pc_ID[6]} {u_cpu/my_core/pc_ID[7]} {u_cpu/my_core/pc_ID[8]} {u_cpu/my_core/pc_ID[9]} {u_cpu/my_core/pc_ID[10]} {u_cpu/my_core/pc_ID[11]} {u_cpu/my_core/pc_ID[12]} {u_cpu/my_core/pc_ID[13]} {u_cpu/my_core/pc_ID[14]} {u_cpu/my_core/pc_ID[15]} {u_cpu/my_core/pc_ID[16]} {u_cpu/my_core/pc_ID[17]} {u_cpu/my_core/pc_ID[18]} {u_cpu/my_core/pc_ID[19]} {u_cpu/my_core/pc_ID[20]} {u_cpu/my_core/pc_ID[21]} {u_cpu/my_core/pc_ID[22]} {u_cpu/my_core/pc_ID[23]} {u_cpu/my_core/pc_ID[24]} {u_cpu/my_core/pc_ID[25]} {u_cpu/my_core/pc_ID[26]} {u_cpu/my_core/pc_ID[27]} {u_cpu/my_core/pc_ID[28]} {u_cpu/my_core/pc_ID[29]} {u_cpu/my_core/pc_ID[30]} {u_cpu/my_core/pc_ID[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe16]
set_property port_width 32 [get_debug_ports u_ila_0/probe16]
connect_debug_port u_ila_0/probe16 [get_nets [list {u_cpu/my_core/pc_IF[0]} {u_cpu/my_core/pc_IF[1]} {u_cpu/my_core/pc_IF[2]} {u_cpu/my_core/pc_IF[3]} {u_cpu/my_core/pc_IF[4]} {u_cpu/my_core/pc_IF[5]} {u_cpu/my_core/pc_IF[6]} {u_cpu/my_core/pc_IF[7]} {u_cpu/my_core/pc_IF[8]} {u_cpu/my_core/pc_IF[9]} {u_cpu/my_core/pc_IF[10]} {u_cpu/my_core/pc_IF[11]} {u_cpu/my_core/pc_IF[12]} {u_cpu/my_core/pc_IF[13]} {u_cpu/my_core/pc_IF[14]} {u_cpu/my_core/pc_IF[15]} {u_cpu/my_core/pc_IF[16]} {u_cpu/my_core/pc_IF[17]} {u_cpu/my_core/pc_IF[18]} {u_cpu/my_core/pc_IF[19]} {u_cpu/my_core/pc_IF[20]} {u_cpu/my_core/pc_IF[21]} {u_cpu/my_core/pc_IF[22]} {u_cpu/my_core/pc_IF[23]} {u_cpu/my_core/pc_IF[24]} {u_cpu/my_core/pc_IF[25]} {u_cpu/my_core/pc_IF[26]} {u_cpu/my_core/pc_IF[27]} {u_cpu/my_core/pc_IF[28]} {u_cpu/my_core/pc_IF[29]} {u_cpu/my_core/pc_IF[30]} {u_cpu/my_core/pc_IF[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe17]
set_property port_width 32 [get_debug_ports u_ila_0/probe17]
connect_debug_port u_ila_0/probe17 [get_nets [list {u_cpu/my_core/pc_MEM[0]} {u_cpu/my_core/pc_MEM[1]} {u_cpu/my_core/pc_MEM[2]} {u_cpu/my_core/pc_MEM[3]} {u_cpu/my_core/pc_MEM[4]} {u_cpu/my_core/pc_MEM[5]} {u_cpu/my_core/pc_MEM[6]} {u_cpu/my_core/pc_MEM[7]} {u_cpu/my_core/pc_MEM[8]} {u_cpu/my_core/pc_MEM[9]} {u_cpu/my_core/pc_MEM[10]} {u_cpu/my_core/pc_MEM[11]} {u_cpu/my_core/pc_MEM[12]} {u_cpu/my_core/pc_MEM[13]} {u_cpu/my_core/pc_MEM[14]} {u_cpu/my_core/pc_MEM[15]} {u_cpu/my_core/pc_MEM[16]} {u_cpu/my_core/pc_MEM[17]} {u_cpu/my_core/pc_MEM[18]} {u_cpu/my_core/pc_MEM[19]} {u_cpu/my_core/pc_MEM[20]} {u_cpu/my_core/pc_MEM[21]} {u_cpu/my_core/pc_MEM[22]} {u_cpu/my_core/pc_MEM[23]} {u_cpu/my_core/pc_MEM[24]} {u_cpu/my_core/pc_MEM[25]} {u_cpu/my_core/pc_MEM[26]} {u_cpu/my_core/pc_MEM[27]} {u_cpu/my_core/pc_MEM[28]} {u_cpu/my_core/pc_MEM[29]} {u_cpu/my_core/pc_MEM[30]} {u_cpu/my_core/pc_MEM[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe18]
set_property port_width 32 [get_debug_ports u_ila_0/probe18]
connect_debug_port u_ila_0/probe18 [get_nets [list {u_cpu/my_core/pc_WB[0]} {u_cpu/my_core/pc_WB[1]} {u_cpu/my_core/pc_WB[2]} {u_cpu/my_core/pc_WB[3]} {u_cpu/my_core/pc_WB[4]} {u_cpu/my_core/pc_WB[5]} {u_cpu/my_core/pc_WB[6]} {u_cpu/my_core/pc_WB[7]} {u_cpu/my_core/pc_WB[8]} {u_cpu/my_core/pc_WB[9]} {u_cpu/my_core/pc_WB[10]} {u_cpu/my_core/pc_WB[11]} {u_cpu/my_core/pc_WB[12]} {u_cpu/my_core/pc_WB[13]} {u_cpu/my_core/pc_WB[14]} {u_cpu/my_core/pc_WB[15]} {u_cpu/my_core/pc_WB[16]} {u_cpu/my_core/pc_WB[17]} {u_cpu/my_core/pc_WB[18]} {u_cpu/my_core/pc_WB[19]} {u_cpu/my_core/pc_WB[20]} {u_cpu/my_core/pc_WB[21]} {u_cpu/my_core/pc_WB[22]} {u_cpu/my_core/pc_WB[23]} {u_cpu/my_core/pc_WB[24]} {u_cpu/my_core/pc_WB[25]} {u_cpu/my_core/pc_WB[26]} {u_cpu/my_core/pc_WB[27]} {u_cpu/my_core/pc_WB[28]} {u_cpu/my_core/pc_WB[29]} {u_cpu/my_core/pc_WB[30]} {u_cpu/my_core/pc_WB[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe19]
set_property port_width 32 [get_debug_ports u_ila_0/probe19]
connect_debug_port u_ila_0/probe19 [get_nets [list {u_cpu/my_core/virpc[0]} {u_cpu/my_core/virpc[1]} {u_cpu/my_core/virpc[2]} {u_cpu/my_core/virpc[3]} {u_cpu/my_core/virpc[4]} {u_cpu/my_core/virpc[5]} {u_cpu/my_core/virpc[6]} {u_cpu/my_core/virpc[7]} {u_cpu/my_core/virpc[8]} {u_cpu/my_core/virpc[9]} {u_cpu/my_core/virpc[10]} {u_cpu/my_core/virpc[11]} {u_cpu/my_core/virpc[12]} {u_cpu/my_core/virpc[13]} {u_cpu/my_core/virpc[14]} {u_cpu/my_core/virpc[15]} {u_cpu/my_core/virpc[16]} {u_cpu/my_core/virpc[17]} {u_cpu/my_core/virpc[18]} {u_cpu/my_core/virpc[19]} {u_cpu/my_core/virpc[20]} {u_cpu/my_core/virpc[21]} {u_cpu/my_core/virpc[22]} {u_cpu/my_core/virpc[23]} {u_cpu/my_core/virpc[24]} {u_cpu/my_core/virpc[25]} {u_cpu/my_core/virpc[26]} {u_cpu/my_core/virpc[27]} {u_cpu/my_core/virpc[28]} {u_cpu/my_core/virpc[29]} {u_cpu/my_core/virpc[30]} {u_cpu/my_core/virpc[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe20]
set_property port_width 32 [get_debug_ports u_ila_0/probe20]
connect_debug_port u_ila_0/probe20 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_0[0]} {u_cpu/my_core/u_regfile/debug_rf_0[1]} {u_cpu/my_core/u_regfile/debug_rf_0[2]} {u_cpu/my_core/u_regfile/debug_rf_0[3]} {u_cpu/my_core/u_regfile/debug_rf_0[4]} {u_cpu/my_core/u_regfile/debug_rf_0[5]} {u_cpu/my_core/u_regfile/debug_rf_0[6]} {u_cpu/my_core/u_regfile/debug_rf_0[7]} {u_cpu/my_core/u_regfile/debug_rf_0[8]} {u_cpu/my_core/u_regfile/debug_rf_0[9]} {u_cpu/my_core/u_regfile/debug_rf_0[10]} {u_cpu/my_core/u_regfile/debug_rf_0[11]} {u_cpu/my_core/u_regfile/debug_rf_0[12]} {u_cpu/my_core/u_regfile/debug_rf_0[13]} {u_cpu/my_core/u_regfile/debug_rf_0[14]} {u_cpu/my_core/u_regfile/debug_rf_0[15]} {u_cpu/my_core/u_regfile/debug_rf_0[16]} {u_cpu/my_core/u_regfile/debug_rf_0[17]} {u_cpu/my_core/u_regfile/debug_rf_0[18]} {u_cpu/my_core/u_regfile/debug_rf_0[19]} {u_cpu/my_core/u_regfile/debug_rf_0[20]} {u_cpu/my_core/u_regfile/debug_rf_0[21]} {u_cpu/my_core/u_regfile/debug_rf_0[22]} {u_cpu/my_core/u_regfile/debug_rf_0[23]} {u_cpu/my_core/u_regfile/debug_rf_0[24]} {u_cpu/my_core/u_regfile/debug_rf_0[25]} {u_cpu/my_core/u_regfile/debug_rf_0[26]} {u_cpu/my_core/u_regfile/debug_rf_0[27]} {u_cpu/my_core/u_regfile/debug_rf_0[28]} {u_cpu/my_core/u_regfile/debug_rf_0[29]} {u_cpu/my_core/u_regfile/debug_rf_0[30]} {u_cpu/my_core/u_regfile/debug_rf_0[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe21]
set_property port_width 32 [get_debug_ports u_ila_0/probe21]
connect_debug_port u_ila_0/probe21 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_12[0]} {u_cpu/my_core/u_regfile/debug_rf_12[1]} {u_cpu/my_core/u_regfile/debug_rf_12[2]} {u_cpu/my_core/u_regfile/debug_rf_12[3]} {u_cpu/my_core/u_regfile/debug_rf_12[4]} {u_cpu/my_core/u_regfile/debug_rf_12[5]} {u_cpu/my_core/u_regfile/debug_rf_12[6]} {u_cpu/my_core/u_regfile/debug_rf_12[7]} {u_cpu/my_core/u_regfile/debug_rf_12[8]} {u_cpu/my_core/u_regfile/debug_rf_12[9]} {u_cpu/my_core/u_regfile/debug_rf_12[10]} {u_cpu/my_core/u_regfile/debug_rf_12[11]} {u_cpu/my_core/u_regfile/debug_rf_12[12]} {u_cpu/my_core/u_regfile/debug_rf_12[13]} {u_cpu/my_core/u_regfile/debug_rf_12[14]} {u_cpu/my_core/u_regfile/debug_rf_12[15]} {u_cpu/my_core/u_regfile/debug_rf_12[16]} {u_cpu/my_core/u_regfile/debug_rf_12[17]} {u_cpu/my_core/u_regfile/debug_rf_12[18]} {u_cpu/my_core/u_regfile/debug_rf_12[19]} {u_cpu/my_core/u_regfile/debug_rf_12[20]} {u_cpu/my_core/u_regfile/debug_rf_12[21]} {u_cpu/my_core/u_regfile/debug_rf_12[22]} {u_cpu/my_core/u_regfile/debug_rf_12[23]} {u_cpu/my_core/u_regfile/debug_rf_12[24]} {u_cpu/my_core/u_regfile/debug_rf_12[25]} {u_cpu/my_core/u_regfile/debug_rf_12[26]} {u_cpu/my_core/u_regfile/debug_rf_12[27]} {u_cpu/my_core/u_regfile/debug_rf_12[28]} {u_cpu/my_core/u_regfile/debug_rf_12[29]} {u_cpu/my_core/u_regfile/debug_rf_12[30]} {u_cpu/my_core/u_regfile/debug_rf_12[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe22]
set_property port_width 32 [get_debug_ports u_ila_0/probe22]
connect_debug_port u_ila_0/probe22 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_13[0]} {u_cpu/my_core/u_regfile/debug_rf_13[1]} {u_cpu/my_core/u_regfile/debug_rf_13[2]} {u_cpu/my_core/u_regfile/debug_rf_13[3]} {u_cpu/my_core/u_regfile/debug_rf_13[4]} {u_cpu/my_core/u_regfile/debug_rf_13[5]} {u_cpu/my_core/u_regfile/debug_rf_13[6]} {u_cpu/my_core/u_regfile/debug_rf_13[7]} {u_cpu/my_core/u_regfile/debug_rf_13[8]} {u_cpu/my_core/u_regfile/debug_rf_13[9]} {u_cpu/my_core/u_regfile/debug_rf_13[10]} {u_cpu/my_core/u_regfile/debug_rf_13[11]} {u_cpu/my_core/u_regfile/debug_rf_13[12]} {u_cpu/my_core/u_regfile/debug_rf_13[13]} {u_cpu/my_core/u_regfile/debug_rf_13[14]} {u_cpu/my_core/u_regfile/debug_rf_13[15]} {u_cpu/my_core/u_regfile/debug_rf_13[16]} {u_cpu/my_core/u_regfile/debug_rf_13[17]} {u_cpu/my_core/u_regfile/debug_rf_13[18]} {u_cpu/my_core/u_regfile/debug_rf_13[19]} {u_cpu/my_core/u_regfile/debug_rf_13[20]} {u_cpu/my_core/u_regfile/debug_rf_13[21]} {u_cpu/my_core/u_regfile/debug_rf_13[22]} {u_cpu/my_core/u_regfile/debug_rf_13[23]} {u_cpu/my_core/u_regfile/debug_rf_13[24]} {u_cpu/my_core/u_regfile/debug_rf_13[25]} {u_cpu/my_core/u_regfile/debug_rf_13[26]} {u_cpu/my_core/u_regfile/debug_rf_13[27]} {u_cpu/my_core/u_regfile/debug_rf_13[28]} {u_cpu/my_core/u_regfile/debug_rf_13[29]} {u_cpu/my_core/u_regfile/debug_rf_13[30]} {u_cpu/my_core/u_regfile/debug_rf_13[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe23]
set_property port_width 32 [get_debug_ports u_ila_0/probe23]
connect_debug_port u_ila_0/probe23 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_14[0]} {u_cpu/my_core/u_regfile/debug_rf_14[1]} {u_cpu/my_core/u_regfile/debug_rf_14[2]} {u_cpu/my_core/u_regfile/debug_rf_14[3]} {u_cpu/my_core/u_regfile/debug_rf_14[4]} {u_cpu/my_core/u_regfile/debug_rf_14[5]} {u_cpu/my_core/u_regfile/debug_rf_14[6]} {u_cpu/my_core/u_regfile/debug_rf_14[7]} {u_cpu/my_core/u_regfile/debug_rf_14[8]} {u_cpu/my_core/u_regfile/debug_rf_14[9]} {u_cpu/my_core/u_regfile/debug_rf_14[10]} {u_cpu/my_core/u_regfile/debug_rf_14[11]} {u_cpu/my_core/u_regfile/debug_rf_14[12]} {u_cpu/my_core/u_regfile/debug_rf_14[13]} {u_cpu/my_core/u_regfile/debug_rf_14[14]} {u_cpu/my_core/u_regfile/debug_rf_14[15]} {u_cpu/my_core/u_regfile/debug_rf_14[16]} {u_cpu/my_core/u_regfile/debug_rf_14[17]} {u_cpu/my_core/u_regfile/debug_rf_14[18]} {u_cpu/my_core/u_regfile/debug_rf_14[19]} {u_cpu/my_core/u_regfile/debug_rf_14[20]} {u_cpu/my_core/u_regfile/debug_rf_14[21]} {u_cpu/my_core/u_regfile/debug_rf_14[22]} {u_cpu/my_core/u_regfile/debug_rf_14[23]} {u_cpu/my_core/u_regfile/debug_rf_14[24]} {u_cpu/my_core/u_regfile/debug_rf_14[25]} {u_cpu/my_core/u_regfile/debug_rf_14[26]} {u_cpu/my_core/u_regfile/debug_rf_14[27]} {u_cpu/my_core/u_regfile/debug_rf_14[28]} {u_cpu/my_core/u_regfile/debug_rf_14[29]} {u_cpu/my_core/u_regfile/debug_rf_14[30]} {u_cpu/my_core/u_regfile/debug_rf_14[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe24]
set_property port_width 32 [get_debug_ports u_ila_0/probe24]
connect_debug_port u_ila_0/probe24 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_1[0]} {u_cpu/my_core/u_regfile/debug_rf_1[1]} {u_cpu/my_core/u_regfile/debug_rf_1[2]} {u_cpu/my_core/u_regfile/debug_rf_1[3]} {u_cpu/my_core/u_regfile/debug_rf_1[4]} {u_cpu/my_core/u_regfile/debug_rf_1[5]} {u_cpu/my_core/u_regfile/debug_rf_1[6]} {u_cpu/my_core/u_regfile/debug_rf_1[7]} {u_cpu/my_core/u_regfile/debug_rf_1[8]} {u_cpu/my_core/u_regfile/debug_rf_1[9]} {u_cpu/my_core/u_regfile/debug_rf_1[10]} {u_cpu/my_core/u_regfile/debug_rf_1[11]} {u_cpu/my_core/u_regfile/debug_rf_1[12]} {u_cpu/my_core/u_regfile/debug_rf_1[13]} {u_cpu/my_core/u_regfile/debug_rf_1[14]} {u_cpu/my_core/u_regfile/debug_rf_1[15]} {u_cpu/my_core/u_regfile/debug_rf_1[16]} {u_cpu/my_core/u_regfile/debug_rf_1[17]} {u_cpu/my_core/u_regfile/debug_rf_1[18]} {u_cpu/my_core/u_regfile/debug_rf_1[19]} {u_cpu/my_core/u_regfile/debug_rf_1[20]} {u_cpu/my_core/u_regfile/debug_rf_1[21]} {u_cpu/my_core/u_regfile/debug_rf_1[22]} {u_cpu/my_core/u_regfile/debug_rf_1[23]} {u_cpu/my_core/u_regfile/debug_rf_1[24]} {u_cpu/my_core/u_regfile/debug_rf_1[25]} {u_cpu/my_core/u_regfile/debug_rf_1[26]} {u_cpu/my_core/u_regfile/debug_rf_1[27]} {u_cpu/my_core/u_regfile/debug_rf_1[28]} {u_cpu/my_core/u_regfile/debug_rf_1[29]} {u_cpu/my_core/u_regfile/debug_rf_1[30]} {u_cpu/my_core/u_regfile/debug_rf_1[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe25]
set_property port_width 32 [get_debug_ports u_ila_0/probe25]
connect_debug_port u_ila_0/probe25 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_19[0]} {u_cpu/my_core/u_regfile/debug_rf_19[1]} {u_cpu/my_core/u_regfile/debug_rf_19[2]} {u_cpu/my_core/u_regfile/debug_rf_19[3]} {u_cpu/my_core/u_regfile/debug_rf_19[4]} {u_cpu/my_core/u_regfile/debug_rf_19[5]} {u_cpu/my_core/u_regfile/debug_rf_19[6]} {u_cpu/my_core/u_regfile/debug_rf_19[7]} {u_cpu/my_core/u_regfile/debug_rf_19[8]} {u_cpu/my_core/u_regfile/debug_rf_19[9]} {u_cpu/my_core/u_regfile/debug_rf_19[10]} {u_cpu/my_core/u_regfile/debug_rf_19[11]} {u_cpu/my_core/u_regfile/debug_rf_19[12]} {u_cpu/my_core/u_regfile/debug_rf_19[13]} {u_cpu/my_core/u_regfile/debug_rf_19[14]} {u_cpu/my_core/u_regfile/debug_rf_19[15]} {u_cpu/my_core/u_regfile/debug_rf_19[16]} {u_cpu/my_core/u_regfile/debug_rf_19[17]} {u_cpu/my_core/u_regfile/debug_rf_19[18]} {u_cpu/my_core/u_regfile/debug_rf_19[19]} {u_cpu/my_core/u_regfile/debug_rf_19[20]} {u_cpu/my_core/u_regfile/debug_rf_19[21]} {u_cpu/my_core/u_regfile/debug_rf_19[22]} {u_cpu/my_core/u_regfile/debug_rf_19[23]} {u_cpu/my_core/u_regfile/debug_rf_19[24]} {u_cpu/my_core/u_regfile/debug_rf_19[25]} {u_cpu/my_core/u_regfile/debug_rf_19[26]} {u_cpu/my_core/u_regfile/debug_rf_19[27]} {u_cpu/my_core/u_regfile/debug_rf_19[28]} {u_cpu/my_core/u_regfile/debug_rf_19[29]} {u_cpu/my_core/u_regfile/debug_rf_19[30]} {u_cpu/my_core/u_regfile/debug_rf_19[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe26]
set_property port_width 32 [get_debug_ports u_ila_0/probe26]
connect_debug_port u_ila_0/probe26 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_15[0]} {u_cpu/my_core/u_regfile/debug_rf_15[1]} {u_cpu/my_core/u_regfile/debug_rf_15[2]} {u_cpu/my_core/u_regfile/debug_rf_15[3]} {u_cpu/my_core/u_regfile/debug_rf_15[4]} {u_cpu/my_core/u_regfile/debug_rf_15[5]} {u_cpu/my_core/u_regfile/debug_rf_15[6]} {u_cpu/my_core/u_regfile/debug_rf_15[7]} {u_cpu/my_core/u_regfile/debug_rf_15[8]} {u_cpu/my_core/u_regfile/debug_rf_15[9]} {u_cpu/my_core/u_regfile/debug_rf_15[10]} {u_cpu/my_core/u_regfile/debug_rf_15[11]} {u_cpu/my_core/u_regfile/debug_rf_15[12]} {u_cpu/my_core/u_regfile/debug_rf_15[13]} {u_cpu/my_core/u_regfile/debug_rf_15[14]} {u_cpu/my_core/u_regfile/debug_rf_15[15]} {u_cpu/my_core/u_regfile/debug_rf_15[16]} {u_cpu/my_core/u_regfile/debug_rf_15[17]} {u_cpu/my_core/u_regfile/debug_rf_15[18]} {u_cpu/my_core/u_regfile/debug_rf_15[19]} {u_cpu/my_core/u_regfile/debug_rf_15[20]} {u_cpu/my_core/u_regfile/debug_rf_15[21]} {u_cpu/my_core/u_regfile/debug_rf_15[22]} {u_cpu/my_core/u_regfile/debug_rf_15[23]} {u_cpu/my_core/u_regfile/debug_rf_15[24]} {u_cpu/my_core/u_regfile/debug_rf_15[25]} {u_cpu/my_core/u_regfile/debug_rf_15[26]} {u_cpu/my_core/u_regfile/debug_rf_15[27]} {u_cpu/my_core/u_regfile/debug_rf_15[28]} {u_cpu/my_core/u_regfile/debug_rf_15[29]} {u_cpu/my_core/u_regfile/debug_rf_15[30]} {u_cpu/my_core/u_regfile/debug_rf_15[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe27]
set_property port_width 32 [get_debug_ports u_ila_0/probe27]
connect_debug_port u_ila_0/probe27 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_17[0]} {u_cpu/my_core/u_regfile/debug_rf_17[1]} {u_cpu/my_core/u_regfile/debug_rf_17[2]} {u_cpu/my_core/u_regfile/debug_rf_17[3]} {u_cpu/my_core/u_regfile/debug_rf_17[4]} {u_cpu/my_core/u_regfile/debug_rf_17[5]} {u_cpu/my_core/u_regfile/debug_rf_17[6]} {u_cpu/my_core/u_regfile/debug_rf_17[7]} {u_cpu/my_core/u_regfile/debug_rf_17[8]} {u_cpu/my_core/u_regfile/debug_rf_17[9]} {u_cpu/my_core/u_regfile/debug_rf_17[10]} {u_cpu/my_core/u_regfile/debug_rf_17[11]} {u_cpu/my_core/u_regfile/debug_rf_17[12]} {u_cpu/my_core/u_regfile/debug_rf_17[13]} {u_cpu/my_core/u_regfile/debug_rf_17[14]} {u_cpu/my_core/u_regfile/debug_rf_17[15]} {u_cpu/my_core/u_regfile/debug_rf_17[16]} {u_cpu/my_core/u_regfile/debug_rf_17[17]} {u_cpu/my_core/u_regfile/debug_rf_17[18]} {u_cpu/my_core/u_regfile/debug_rf_17[19]} {u_cpu/my_core/u_regfile/debug_rf_17[20]} {u_cpu/my_core/u_regfile/debug_rf_17[21]} {u_cpu/my_core/u_regfile/debug_rf_17[22]} {u_cpu/my_core/u_regfile/debug_rf_17[23]} {u_cpu/my_core/u_regfile/debug_rf_17[24]} {u_cpu/my_core/u_regfile/debug_rf_17[25]} {u_cpu/my_core/u_regfile/debug_rf_17[26]} {u_cpu/my_core/u_regfile/debug_rf_17[27]} {u_cpu/my_core/u_regfile/debug_rf_17[28]} {u_cpu/my_core/u_regfile/debug_rf_17[29]} {u_cpu/my_core/u_regfile/debug_rf_17[30]} {u_cpu/my_core/u_regfile/debug_rf_17[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe28]
set_property port_width 32 [get_debug_ports u_ila_0/probe28]
connect_debug_port u_ila_0/probe28 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_7[0]} {u_cpu/my_core/u_regfile/debug_rf_7[1]} {u_cpu/my_core/u_regfile/debug_rf_7[2]} {u_cpu/my_core/u_regfile/debug_rf_7[3]} {u_cpu/my_core/u_regfile/debug_rf_7[4]} {u_cpu/my_core/u_regfile/debug_rf_7[5]} {u_cpu/my_core/u_regfile/debug_rf_7[6]} {u_cpu/my_core/u_regfile/debug_rf_7[7]} {u_cpu/my_core/u_regfile/debug_rf_7[8]} {u_cpu/my_core/u_regfile/debug_rf_7[9]} {u_cpu/my_core/u_regfile/debug_rf_7[10]} {u_cpu/my_core/u_regfile/debug_rf_7[11]} {u_cpu/my_core/u_regfile/debug_rf_7[12]} {u_cpu/my_core/u_regfile/debug_rf_7[13]} {u_cpu/my_core/u_regfile/debug_rf_7[14]} {u_cpu/my_core/u_regfile/debug_rf_7[15]} {u_cpu/my_core/u_regfile/debug_rf_7[16]} {u_cpu/my_core/u_regfile/debug_rf_7[17]} {u_cpu/my_core/u_regfile/debug_rf_7[18]} {u_cpu/my_core/u_regfile/debug_rf_7[19]} {u_cpu/my_core/u_regfile/debug_rf_7[20]} {u_cpu/my_core/u_regfile/debug_rf_7[21]} {u_cpu/my_core/u_regfile/debug_rf_7[22]} {u_cpu/my_core/u_regfile/debug_rf_7[23]} {u_cpu/my_core/u_regfile/debug_rf_7[24]} {u_cpu/my_core/u_regfile/debug_rf_7[25]} {u_cpu/my_core/u_regfile/debug_rf_7[26]} {u_cpu/my_core/u_regfile/debug_rf_7[27]} {u_cpu/my_core/u_regfile/debug_rf_7[28]} {u_cpu/my_core/u_regfile/debug_rf_7[29]} {u_cpu/my_core/u_regfile/debug_rf_7[30]} {u_cpu/my_core/u_regfile/debug_rf_7[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe29]
set_property port_width 32 [get_debug_ports u_ila_0/probe29]
connect_debug_port u_ila_0/probe29 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_26[0]} {u_cpu/my_core/u_regfile/debug_rf_26[1]} {u_cpu/my_core/u_regfile/debug_rf_26[2]} {u_cpu/my_core/u_regfile/debug_rf_26[3]} {u_cpu/my_core/u_regfile/debug_rf_26[4]} {u_cpu/my_core/u_regfile/debug_rf_26[5]} {u_cpu/my_core/u_regfile/debug_rf_26[6]} {u_cpu/my_core/u_regfile/debug_rf_26[7]} {u_cpu/my_core/u_regfile/debug_rf_26[8]} {u_cpu/my_core/u_regfile/debug_rf_26[9]} {u_cpu/my_core/u_regfile/debug_rf_26[10]} {u_cpu/my_core/u_regfile/debug_rf_26[11]} {u_cpu/my_core/u_regfile/debug_rf_26[12]} {u_cpu/my_core/u_regfile/debug_rf_26[13]} {u_cpu/my_core/u_regfile/debug_rf_26[14]} {u_cpu/my_core/u_regfile/debug_rf_26[15]} {u_cpu/my_core/u_regfile/debug_rf_26[16]} {u_cpu/my_core/u_regfile/debug_rf_26[17]} {u_cpu/my_core/u_regfile/debug_rf_26[18]} {u_cpu/my_core/u_regfile/debug_rf_26[19]} {u_cpu/my_core/u_regfile/debug_rf_26[20]} {u_cpu/my_core/u_regfile/debug_rf_26[21]} {u_cpu/my_core/u_regfile/debug_rf_26[22]} {u_cpu/my_core/u_regfile/debug_rf_26[23]} {u_cpu/my_core/u_regfile/debug_rf_26[24]} {u_cpu/my_core/u_regfile/debug_rf_26[25]} {u_cpu/my_core/u_regfile/debug_rf_26[26]} {u_cpu/my_core/u_regfile/debug_rf_26[27]} {u_cpu/my_core/u_regfile/debug_rf_26[28]} {u_cpu/my_core/u_regfile/debug_rf_26[29]} {u_cpu/my_core/u_regfile/debug_rf_26[30]} {u_cpu/my_core/u_regfile/debug_rf_26[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe30]
set_property port_width 32 [get_debug_ports u_ila_0/probe30]
connect_debug_port u_ila_0/probe30 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_25[0]} {u_cpu/my_core/u_regfile/debug_rf_25[1]} {u_cpu/my_core/u_regfile/debug_rf_25[2]} {u_cpu/my_core/u_regfile/debug_rf_25[3]} {u_cpu/my_core/u_regfile/debug_rf_25[4]} {u_cpu/my_core/u_regfile/debug_rf_25[5]} {u_cpu/my_core/u_regfile/debug_rf_25[6]} {u_cpu/my_core/u_regfile/debug_rf_25[7]} {u_cpu/my_core/u_regfile/debug_rf_25[8]} {u_cpu/my_core/u_regfile/debug_rf_25[9]} {u_cpu/my_core/u_regfile/debug_rf_25[10]} {u_cpu/my_core/u_regfile/debug_rf_25[11]} {u_cpu/my_core/u_regfile/debug_rf_25[12]} {u_cpu/my_core/u_regfile/debug_rf_25[13]} {u_cpu/my_core/u_regfile/debug_rf_25[14]} {u_cpu/my_core/u_regfile/debug_rf_25[15]} {u_cpu/my_core/u_regfile/debug_rf_25[16]} {u_cpu/my_core/u_regfile/debug_rf_25[17]} {u_cpu/my_core/u_regfile/debug_rf_25[18]} {u_cpu/my_core/u_regfile/debug_rf_25[19]} {u_cpu/my_core/u_regfile/debug_rf_25[20]} {u_cpu/my_core/u_regfile/debug_rf_25[21]} {u_cpu/my_core/u_regfile/debug_rf_25[22]} {u_cpu/my_core/u_regfile/debug_rf_25[23]} {u_cpu/my_core/u_regfile/debug_rf_25[24]} {u_cpu/my_core/u_regfile/debug_rf_25[25]} {u_cpu/my_core/u_regfile/debug_rf_25[26]} {u_cpu/my_core/u_regfile/debug_rf_25[27]} {u_cpu/my_core/u_regfile/debug_rf_25[28]} {u_cpu/my_core/u_regfile/debug_rf_25[29]} {u_cpu/my_core/u_regfile/debug_rf_25[30]} {u_cpu/my_core/u_regfile/debug_rf_25[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe31]
set_property port_width 32 [get_debug_ports u_ila_0/probe31]
connect_debug_port u_ila_0/probe31 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_27[0]} {u_cpu/my_core/u_regfile/debug_rf_27[1]} {u_cpu/my_core/u_regfile/debug_rf_27[2]} {u_cpu/my_core/u_regfile/debug_rf_27[3]} {u_cpu/my_core/u_regfile/debug_rf_27[4]} {u_cpu/my_core/u_regfile/debug_rf_27[5]} {u_cpu/my_core/u_regfile/debug_rf_27[6]} {u_cpu/my_core/u_regfile/debug_rf_27[7]} {u_cpu/my_core/u_regfile/debug_rf_27[8]} {u_cpu/my_core/u_regfile/debug_rf_27[9]} {u_cpu/my_core/u_regfile/debug_rf_27[10]} {u_cpu/my_core/u_regfile/debug_rf_27[11]} {u_cpu/my_core/u_regfile/debug_rf_27[12]} {u_cpu/my_core/u_regfile/debug_rf_27[13]} {u_cpu/my_core/u_regfile/debug_rf_27[14]} {u_cpu/my_core/u_regfile/debug_rf_27[15]} {u_cpu/my_core/u_regfile/debug_rf_27[16]} {u_cpu/my_core/u_regfile/debug_rf_27[17]} {u_cpu/my_core/u_regfile/debug_rf_27[18]} {u_cpu/my_core/u_regfile/debug_rf_27[19]} {u_cpu/my_core/u_regfile/debug_rf_27[20]} {u_cpu/my_core/u_regfile/debug_rf_27[21]} {u_cpu/my_core/u_regfile/debug_rf_27[22]} {u_cpu/my_core/u_regfile/debug_rf_27[23]} {u_cpu/my_core/u_regfile/debug_rf_27[24]} {u_cpu/my_core/u_regfile/debug_rf_27[25]} {u_cpu/my_core/u_regfile/debug_rf_27[26]} {u_cpu/my_core/u_regfile/debug_rf_27[27]} {u_cpu/my_core/u_regfile/debug_rf_27[28]} {u_cpu/my_core/u_regfile/debug_rf_27[29]} {u_cpu/my_core/u_regfile/debug_rf_27[30]} {u_cpu/my_core/u_regfile/debug_rf_27[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe32]
set_property port_width 32 [get_debug_ports u_ila_0/probe32]
connect_debug_port u_ila_0/probe32 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_30[0]} {u_cpu/my_core/u_regfile/debug_rf_30[1]} {u_cpu/my_core/u_regfile/debug_rf_30[2]} {u_cpu/my_core/u_regfile/debug_rf_30[3]} {u_cpu/my_core/u_regfile/debug_rf_30[4]} {u_cpu/my_core/u_regfile/debug_rf_30[5]} {u_cpu/my_core/u_regfile/debug_rf_30[6]} {u_cpu/my_core/u_regfile/debug_rf_30[7]} {u_cpu/my_core/u_regfile/debug_rf_30[8]} {u_cpu/my_core/u_regfile/debug_rf_30[9]} {u_cpu/my_core/u_regfile/debug_rf_30[10]} {u_cpu/my_core/u_regfile/debug_rf_30[11]} {u_cpu/my_core/u_regfile/debug_rf_30[12]} {u_cpu/my_core/u_regfile/debug_rf_30[13]} {u_cpu/my_core/u_regfile/debug_rf_30[14]} {u_cpu/my_core/u_regfile/debug_rf_30[15]} {u_cpu/my_core/u_regfile/debug_rf_30[16]} {u_cpu/my_core/u_regfile/debug_rf_30[17]} {u_cpu/my_core/u_regfile/debug_rf_30[18]} {u_cpu/my_core/u_regfile/debug_rf_30[19]} {u_cpu/my_core/u_regfile/debug_rf_30[20]} {u_cpu/my_core/u_regfile/debug_rf_30[21]} {u_cpu/my_core/u_regfile/debug_rf_30[22]} {u_cpu/my_core/u_regfile/debug_rf_30[23]} {u_cpu/my_core/u_regfile/debug_rf_30[24]} {u_cpu/my_core/u_regfile/debug_rf_30[25]} {u_cpu/my_core/u_regfile/debug_rf_30[26]} {u_cpu/my_core/u_regfile/debug_rf_30[27]} {u_cpu/my_core/u_regfile/debug_rf_30[28]} {u_cpu/my_core/u_regfile/debug_rf_30[29]} {u_cpu/my_core/u_regfile/debug_rf_30[30]} {u_cpu/my_core/u_regfile/debug_rf_30[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe33]
set_property port_width 32 [get_debug_ports u_ila_0/probe33]
connect_debug_port u_ila_0/probe33 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_4[0]} {u_cpu/my_core/u_regfile/debug_rf_4[1]} {u_cpu/my_core/u_regfile/debug_rf_4[2]} {u_cpu/my_core/u_regfile/debug_rf_4[3]} {u_cpu/my_core/u_regfile/debug_rf_4[4]} {u_cpu/my_core/u_regfile/debug_rf_4[5]} {u_cpu/my_core/u_regfile/debug_rf_4[6]} {u_cpu/my_core/u_regfile/debug_rf_4[7]} {u_cpu/my_core/u_regfile/debug_rf_4[8]} {u_cpu/my_core/u_regfile/debug_rf_4[9]} {u_cpu/my_core/u_regfile/debug_rf_4[10]} {u_cpu/my_core/u_regfile/debug_rf_4[11]} {u_cpu/my_core/u_regfile/debug_rf_4[12]} {u_cpu/my_core/u_regfile/debug_rf_4[13]} {u_cpu/my_core/u_regfile/debug_rf_4[14]} {u_cpu/my_core/u_regfile/debug_rf_4[15]} {u_cpu/my_core/u_regfile/debug_rf_4[16]} {u_cpu/my_core/u_regfile/debug_rf_4[17]} {u_cpu/my_core/u_regfile/debug_rf_4[18]} {u_cpu/my_core/u_regfile/debug_rf_4[19]} {u_cpu/my_core/u_regfile/debug_rf_4[20]} {u_cpu/my_core/u_regfile/debug_rf_4[21]} {u_cpu/my_core/u_regfile/debug_rf_4[22]} {u_cpu/my_core/u_regfile/debug_rf_4[23]} {u_cpu/my_core/u_regfile/debug_rf_4[24]} {u_cpu/my_core/u_regfile/debug_rf_4[25]} {u_cpu/my_core/u_regfile/debug_rf_4[26]} {u_cpu/my_core/u_regfile/debug_rf_4[27]} {u_cpu/my_core/u_regfile/debug_rf_4[28]} {u_cpu/my_core/u_regfile/debug_rf_4[29]} {u_cpu/my_core/u_regfile/debug_rf_4[30]} {u_cpu/my_core/u_regfile/debug_rf_4[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe34]
set_property port_width 32 [get_debug_ports u_ila_0/probe34]
connect_debug_port u_ila_0/probe34 [get_nets [list {u_cpu/my_core/u_regfile/debug_rf_5[0]} {u_cpu/my_core/u_regfile/debug_rf_5[1]} {u_cpu/my_core/u_regfile/debug_rf_5[2]} {u_cpu/my_core/u_regfile/debug_rf_5[3]} {u_cpu/my_core/u_regfile/debug_rf_5[4]} {u_cpu/my_core/u_regfile/debug_rf_5[5]} {u_cpu/my_core/u_regfile/debug_rf_5[6]} {u_cpu/my_core/u_regfile/debug_rf_5[7]} {u_cpu/my_core/u_regfile/debug_rf_5[8]} {u_cpu/my_core/u_regfile/debug_rf_5[9]} {u_cpu/my_core/u_regfile/debug_rf_5[10]} {u_cpu/my_core/u_regfile/debug_rf_5[11]} {u_cpu/my_core/u_regfile/debug_rf_5[12]} {u_cpu/my_core/u_regfile/debug_rf_5[13]} {u_cpu/my_core/u_regfile/debug_rf_5[14]} {u_cpu/my_core/u_regfile/debug_rf_5[15]} {u_cpu/my_core/u_regfile/debug_rf_5[16]} {u_cpu/my_core/u_regfile/debug_rf_5[17]} {u_cpu/my_core/u_regfile/debug_rf_5[18]} {u_cpu/my_core/u_regfile/debug_rf_5[19]} {u_cpu/my_core/u_regfile/debug_rf_5[20]} {u_cpu/my_core/u_regfile/debug_rf_5[21]} {u_cpu/my_core/u_regfile/debug_rf_5[22]} {u_cpu/my_core/u_regfile/debug_rf_5[23]} {u_cpu/my_core/u_regfile/debug_rf_5[24]} {u_cpu/my_core/u_regfile/debug_rf_5[25]} {u_cpu/my_core/u_regfile/debug_rf_5[26]} {u_cpu/my_core/u_regfile/debug_rf_5[27]} {u_cpu/my_core/u_regfile/debug_rf_5[28]} {u_cpu/my_core/u_regfile/debug_rf_5[29]} {u_cpu/my_core/u_regfile/debug_rf_5[30]} {u_cpu/my_core/u_regfile/debug_rf_5[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe35]
set_property port_width 1 [get_debug_ports u_ila_0/probe35]
connect_debug_port u_ila_0/probe35 [get_nets [list u_cpu/my_core/data_sram_addr_ok]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe36]
set_property port_width 1 [get_debug_ports u_ila_0/probe36]
connect_debug_port u_ila_0/probe36 [get_nets [list u_cpu/my_core/data_sram_data_ok]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe37]
set_property port_width 1 [get_debug_ports u_ila_0/probe37]
connect_debug_port u_ila_0/probe37 [get_nets [list u_cpu/my_core/data_sram_req]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe38]
set_property port_width 1 [get_debug_ports u_ila_0/probe38]
connect_debug_port u_ila_0/probe38 [get_nets [list u_cpu/my_core/data_sram_wr]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe39]
set_property port_width 1 [get_debug_ports u_ila_0/probe39]
connect_debug_port u_ila_0/probe39 [get_nets [list u_cpu/my_core/inst_sram_addr_ok]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe40]
set_property port_width 1 [get_debug_ports u_ila_0/probe40]
connect_debug_port u_ila_0/probe40 [get_nets [list u_cpu/my_core/inst_sram_data_ok]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe41]
set_property port_width 1 [get_debug_ports u_ila_0/probe41]
connect_debug_port u_ila_0/probe41 [get_nets [list u_cpu/my_core/inst_sram_req]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe42]
set_property port_width 1 [get_debug_ports u_ila_0/probe42]
connect_debug_port u_ila_0/probe42 [get_nets [list u_cpu/my_core/inst_sram_wr]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe43]
set_property port_width 1 [get_debug_ports u_ila_0/probe43]
connect_debug_port u_ila_0/probe43 [get_nets [list u_cpu/my_core/resetn]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets cpu_clk]
