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


connect_debug_port u_ila_0/probe1 [get_nets [list {cpu/debug_wb_rf_wnum[0]} {cpu/debug_wb_rf_wnum[1]} {cpu/debug_wb_rf_wnum[2]} {cpu/debug_wb_rf_wnum[3]} {cpu/debug_wb_rf_wnum[4]}]]
connect_debug_port u_ila_0/probe2 [get_nets [list {cpu/inst_ID[0]} {cpu/inst_ID[1]} {cpu/inst_ID[2]} {cpu/inst_ID[3]} {cpu/inst_ID[4]} {cpu/inst_ID[5]} {cpu/inst_ID[6]} {cpu/inst_ID[7]} {cpu/inst_ID[8]} {cpu/inst_ID[9]} {cpu/inst_ID[10]} {cpu/inst_ID[11]} {cpu/inst_ID[12]} {cpu/inst_ID[13]} {cpu/inst_ID[14]} {cpu/inst_ID[15]} {cpu/inst_ID[16]} {cpu/inst_ID[17]} {cpu/inst_ID[18]} {cpu/inst_ID[19]} {cpu/inst_ID[20]} {cpu/inst_ID[21]} {cpu/inst_ID[22]} {cpu/inst_ID[23]} {cpu/inst_ID[24]} {cpu/inst_ID[25]} {cpu/inst_ID[26]} {cpu/inst_ID[27]} {cpu/inst_ID[28]} {cpu/inst_ID[29]} {cpu/inst_ID[30]} {cpu/inst_ID[31]}]]
connect_debug_port u_ila_0/probe4 [get_nets [list {cpu/debug_wb_rf_we[0]} {cpu/debug_wb_rf_we[1]} {cpu/debug_wb_rf_we[2]} {cpu/debug_wb_rf_we[3]}]]
connect_debug_port u_ila_0/probe6 [get_nets [list {cpu/inst_EX[0]} {cpu/inst_EX[1]} {cpu/inst_EX[2]} {cpu/inst_EX[3]} {cpu/inst_EX[4]} {cpu/inst_EX[5]} {cpu/inst_EX[6]} {cpu/inst_EX[7]} {cpu/inst_EX[8]} {cpu/inst_EX[9]} {cpu/inst_EX[10]} {cpu/inst_EX[11]} {cpu/inst_EX[12]} {cpu/inst_EX[13]} {cpu/inst_EX[14]} {cpu/inst_EX[15]} {cpu/inst_EX[16]} {cpu/inst_EX[17]} {cpu/inst_EX[18]} {cpu/inst_EX[19]} {cpu/inst_EX[20]} {cpu/inst_EX[21]} {cpu/inst_EX[22]} {cpu/inst_EX[23]} {cpu/inst_EX[24]} {cpu/inst_EX[25]} {cpu/inst_EX[26]} {cpu/inst_EX[27]} {cpu/inst_EX[28]} {cpu/inst_EX[29]} {cpu/inst_EX[30]} {cpu/inst_EX[31]}]]
connect_debug_port u_ila_0/probe9 [get_nets [list {cpu/debug_wb_rf_wdata[0]} {cpu/debug_wb_rf_wdata[1]} {cpu/debug_wb_rf_wdata[2]} {cpu/debug_wb_rf_wdata[3]} {cpu/debug_wb_rf_wdata[4]} {cpu/debug_wb_rf_wdata[5]} {cpu/debug_wb_rf_wdata[6]} {cpu/debug_wb_rf_wdata[7]} {cpu/debug_wb_rf_wdata[8]} {cpu/debug_wb_rf_wdata[9]} {cpu/debug_wb_rf_wdata[10]} {cpu/debug_wb_rf_wdata[11]} {cpu/debug_wb_rf_wdata[12]} {cpu/debug_wb_rf_wdata[13]} {cpu/debug_wb_rf_wdata[14]} {cpu/debug_wb_rf_wdata[15]} {cpu/debug_wb_rf_wdata[16]} {cpu/debug_wb_rf_wdata[17]} {cpu/debug_wb_rf_wdata[18]} {cpu/debug_wb_rf_wdata[19]} {cpu/debug_wb_rf_wdata[20]} {cpu/debug_wb_rf_wdata[21]} {cpu/debug_wb_rf_wdata[22]} {cpu/debug_wb_rf_wdata[23]} {cpu/debug_wb_rf_wdata[24]} {cpu/debug_wb_rf_wdata[25]} {cpu/debug_wb_rf_wdata[26]} {cpu/debug_wb_rf_wdata[27]} {cpu/debug_wb_rf_wdata[28]} {cpu/debug_wb_rf_wdata[29]} {cpu/debug_wb_rf_wdata[30]} {cpu/debug_wb_rf_wdata[31]}]]
connect_debug_port u_ila_0/probe10 [get_nets [list {cpu/debug_wb_pc[0]} {cpu/debug_wb_pc[1]} {cpu/debug_wb_pc[2]} {cpu/debug_wb_pc[3]} {cpu/debug_wb_pc[4]} {cpu/debug_wb_pc[5]} {cpu/debug_wb_pc[6]} {cpu/debug_wb_pc[7]} {cpu/debug_wb_pc[8]} {cpu/debug_wb_pc[9]} {cpu/debug_wb_pc[10]} {cpu/debug_wb_pc[11]} {cpu/debug_wb_pc[12]} {cpu/debug_wb_pc[13]} {cpu/debug_wb_pc[14]} {cpu/debug_wb_pc[15]} {cpu/debug_wb_pc[16]} {cpu/debug_wb_pc[17]} {cpu/debug_wb_pc[18]} {cpu/debug_wb_pc[19]} {cpu/debug_wb_pc[20]} {cpu/debug_wb_pc[21]} {cpu/debug_wb_pc[22]} {cpu/debug_wb_pc[23]} {cpu/debug_wb_pc[24]} {cpu/debug_wb_pc[25]} {cpu/debug_wb_pc[26]} {cpu/debug_wb_pc[27]} {cpu/debug_wb_pc[28]} {cpu/debug_wb_pc[29]} {cpu/debug_wb_pc[30]} {cpu/debug_wb_pc[31]}]]
connect_debug_port u_ila_0/probe18 [get_nets [list {cpu/pc[0]} {cpu/pc[1]} {cpu/pc[2]} {cpu/pc[3]} {cpu/pc[4]} {cpu/pc[5]} {cpu/pc[6]} {cpu/pc[7]} {cpu/pc[8]} {cpu/pc[9]} {cpu/pc[10]} {cpu/pc[11]} {cpu/pc[12]} {cpu/pc[13]} {cpu/pc[14]} {cpu/pc[15]} {cpu/pc[16]} {cpu/pc[17]} {cpu/pc[18]} {cpu/pc[19]} {cpu/pc[20]} {cpu/pc[21]} {cpu/pc[22]} {cpu/pc[23]} {cpu/pc[24]} {cpu/pc[25]} {cpu/pc[26]} {cpu/pc[27]} {cpu/pc[28]} {cpu/pc[29]} {cpu/pc[30]} {cpu/pc[31]}]]
connect_debug_port u_ila_0/probe19 [get_nets [list {cpu/pc_MEM[0]} {cpu/pc_MEM[1]} {cpu/pc_MEM[2]} {cpu/pc_MEM[3]} {cpu/pc_MEM[4]} {cpu/pc_MEM[5]} {cpu/pc_MEM[6]} {cpu/pc_MEM[7]} {cpu/pc_MEM[8]} {cpu/pc_MEM[9]} {cpu/pc_MEM[10]} {cpu/pc_MEM[11]} {cpu/pc_MEM[12]} {cpu/pc_MEM[13]} {cpu/pc_MEM[14]} {cpu/pc_MEM[15]} {cpu/pc_MEM[16]} {cpu/pc_MEM[17]} {cpu/pc_MEM[18]} {cpu/pc_MEM[19]} {cpu/pc_MEM[20]} {cpu/pc_MEM[21]} {cpu/pc_MEM[22]} {cpu/pc_MEM[23]} {cpu/pc_MEM[24]} {cpu/pc_MEM[25]} {cpu/pc_MEM[26]} {cpu/pc_MEM[27]} {cpu/pc_MEM[28]} {cpu/pc_MEM[29]} {cpu/pc_MEM[30]} {cpu/pc_MEM[31]}]]
connect_debug_port u_ila_0/probe20 [get_nets [list {cpu/pc_EX[0]} {cpu/pc_EX[1]} {cpu/pc_EX[2]} {cpu/pc_EX[3]} {cpu/pc_EX[4]} {cpu/pc_EX[5]} {cpu/pc_EX[6]} {cpu/pc_EX[7]} {cpu/pc_EX[8]} {cpu/pc_EX[9]} {cpu/pc_EX[10]} {cpu/pc_EX[11]} {cpu/pc_EX[12]} {cpu/pc_EX[13]} {cpu/pc_EX[14]} {cpu/pc_EX[15]} {cpu/pc_EX[16]} {cpu/pc_EX[17]} {cpu/pc_EX[18]} {cpu/pc_EX[19]} {cpu/pc_EX[20]} {cpu/pc_EX[21]} {cpu/pc_EX[22]} {cpu/pc_EX[23]} {cpu/pc_EX[24]} {cpu/pc_EX[25]} {cpu/pc_EX[26]} {cpu/pc_EX[27]} {cpu/pc_EX[28]} {cpu/pc_EX[29]} {cpu/pc_EX[30]} {cpu/pc_EX[31]}]]
connect_debug_port u_ila_0/probe22 [get_nets [list {cpu/pc_ID[0]} {cpu/pc_ID[1]} {cpu/pc_ID[2]} {cpu/pc_ID[3]} {cpu/pc_ID[4]} {cpu/pc_ID[5]} {cpu/pc_ID[6]} {cpu/pc_ID[7]} {cpu/pc_ID[8]} {cpu/pc_ID[9]} {cpu/pc_ID[10]} {cpu/pc_ID[11]} {cpu/pc_ID[12]} {cpu/pc_ID[13]} {cpu/pc_ID[14]} {cpu/pc_ID[15]} {cpu/pc_ID[16]} {cpu/pc_ID[17]} {cpu/pc_ID[18]} {cpu/pc_ID[19]} {cpu/pc_ID[20]} {cpu/pc_ID[21]} {cpu/pc_ID[22]} {cpu/pc_ID[23]} {cpu/pc_ID[24]} {cpu/pc_ID[25]} {cpu/pc_ID[26]} {cpu/pc_ID[27]} {cpu/pc_ID[28]} {cpu/pc_ID[29]} {cpu/pc_ID[30]} {cpu/pc_ID[31]}]]
connect_debug_port u_ila_0/probe23 [get_nets [list {cpu/pc_WB[0]} {cpu/pc_WB[1]} {cpu/pc_WB[2]} {cpu/pc_WB[3]} {cpu/pc_WB[4]} {cpu/pc_WB[5]} {cpu/pc_WB[6]} {cpu/pc_WB[7]} {cpu/pc_WB[8]} {cpu/pc_WB[9]} {cpu/pc_WB[10]} {cpu/pc_WB[11]} {cpu/pc_WB[12]} {cpu/pc_WB[13]} {cpu/pc_WB[14]} {cpu/pc_WB[15]} {cpu/pc_WB[16]} {cpu/pc_WB[17]} {cpu/pc_WB[18]} {cpu/pc_WB[19]} {cpu/pc_WB[20]} {cpu/pc_WB[21]} {cpu/pc_WB[22]} {cpu/pc_WB[23]} {cpu/pc_WB[24]} {cpu/pc_WB[25]} {cpu/pc_WB[26]} {cpu/pc_WB[27]} {cpu/pc_WB[28]} {cpu/pc_WB[29]} {cpu/pc_WB[30]} {cpu/pc_WB[31]}]]



connect_debug_port u_ila_0/probe13 [get_nets [list {cpu/u_regfile/debug_rf_16[0]} {cpu/u_regfile/debug_rf_16[1]} {cpu/u_regfile/debug_rf_16[2]} {cpu/u_regfile/debug_rf_16[3]} {cpu/u_regfile/debug_rf_16[4]} {cpu/u_regfile/debug_rf_16[5]} {cpu/u_regfile/debug_rf_16[6]} {cpu/u_regfile/debug_rf_16[7]} {cpu/u_regfile/debug_rf_16[8]} {cpu/u_regfile/debug_rf_16[9]} {cpu/u_regfile/debug_rf_16[10]} {cpu/u_regfile/debug_rf_16[11]} {cpu/u_regfile/debug_rf_16[12]} {cpu/u_regfile/debug_rf_16[13]} {cpu/u_regfile/debug_rf_16[14]} {cpu/u_regfile/debug_rf_16[15]} {cpu/u_regfile/debug_rf_16[16]} {cpu/u_regfile/debug_rf_16[17]} {cpu/u_regfile/debug_rf_16[18]} {cpu/u_regfile/debug_rf_16[19]} {cpu/u_regfile/debug_rf_16[20]} {cpu/u_regfile/debug_rf_16[21]} {cpu/u_regfile/debug_rf_16[22]} {cpu/u_regfile/debug_rf_16[23]} {cpu/u_regfile/debug_rf_16[24]} {cpu/u_regfile/debug_rf_16[25]} {cpu/u_regfile/debug_rf_16[26]} {cpu/u_regfile/debug_rf_16[27]} {cpu/u_regfile/debug_rf_16[28]} {cpu/u_regfile/debug_rf_16[29]} {cpu/u_regfile/debug_rf_16[30]} {cpu/u_regfile/debug_rf_16[31]}]]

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
connect_debug_port u_ila_0/probe0 [get_nets [list {cpu/u_regfile/debug_rf_19[0]} {cpu/u_regfile/debug_rf_19[1]} {cpu/u_regfile/debug_rf_19[2]} {cpu/u_regfile/debug_rf_19[3]} {cpu/u_regfile/debug_rf_19[4]} {cpu/u_regfile/debug_rf_19[5]} {cpu/u_regfile/debug_rf_19[6]} {cpu/u_regfile/debug_rf_19[7]} {cpu/u_regfile/debug_rf_19[8]} {cpu/u_regfile/debug_rf_19[9]} {cpu/u_regfile/debug_rf_19[10]} {cpu/u_regfile/debug_rf_19[11]} {cpu/u_regfile/debug_rf_19[12]} {cpu/u_regfile/debug_rf_19[13]} {cpu/u_regfile/debug_rf_19[14]} {cpu/u_regfile/debug_rf_19[15]} {cpu/u_regfile/debug_rf_19[16]} {cpu/u_regfile/debug_rf_19[17]} {cpu/u_regfile/debug_rf_19[18]} {cpu/u_regfile/debug_rf_19[19]} {cpu/u_regfile/debug_rf_19[20]} {cpu/u_regfile/debug_rf_19[21]} {cpu/u_regfile/debug_rf_19[22]} {cpu/u_regfile/debug_rf_19[23]} {cpu/u_regfile/debug_rf_19[24]} {cpu/u_regfile/debug_rf_19[25]} {cpu/u_regfile/debug_rf_19[26]} {cpu/u_regfile/debug_rf_19[27]} {cpu/u_regfile/debug_rf_19[28]} {cpu/u_regfile/debug_rf_19[29]} {cpu/u_regfile/debug_rf_19[30]} {cpu/u_regfile/debug_rf_19[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 32 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {cpu/u_regfile/debug_rf_27[0]} {cpu/u_regfile/debug_rf_27[1]} {cpu/u_regfile/debug_rf_27[2]} {cpu/u_regfile/debug_rf_27[3]} {cpu/u_regfile/debug_rf_27[4]} {cpu/u_regfile/debug_rf_27[5]} {cpu/u_regfile/debug_rf_27[6]} {cpu/u_regfile/debug_rf_27[7]} {cpu/u_regfile/debug_rf_27[8]} {cpu/u_regfile/debug_rf_27[9]} {cpu/u_regfile/debug_rf_27[10]} {cpu/u_regfile/debug_rf_27[11]} {cpu/u_regfile/debug_rf_27[12]} {cpu/u_regfile/debug_rf_27[13]} {cpu/u_regfile/debug_rf_27[14]} {cpu/u_regfile/debug_rf_27[15]} {cpu/u_regfile/debug_rf_27[16]} {cpu/u_regfile/debug_rf_27[17]} {cpu/u_regfile/debug_rf_27[18]} {cpu/u_regfile/debug_rf_27[19]} {cpu/u_regfile/debug_rf_27[20]} {cpu/u_regfile/debug_rf_27[21]} {cpu/u_regfile/debug_rf_27[22]} {cpu/u_regfile/debug_rf_27[23]} {cpu/u_regfile/debug_rf_27[24]} {cpu/u_regfile/debug_rf_27[25]} {cpu/u_regfile/debug_rf_27[26]} {cpu/u_regfile/debug_rf_27[27]} {cpu/u_regfile/debug_rf_27[28]} {cpu/u_regfile/debug_rf_27[29]} {cpu/u_regfile/debug_rf_27[30]} {cpu/u_regfile/debug_rf_27[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 32 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {cpu/u_regfile/debug_rf_14[0]} {cpu/u_regfile/debug_rf_14[1]} {cpu/u_regfile/debug_rf_14[2]} {cpu/u_regfile/debug_rf_14[3]} {cpu/u_regfile/debug_rf_14[4]} {cpu/u_regfile/debug_rf_14[5]} {cpu/u_regfile/debug_rf_14[6]} {cpu/u_regfile/debug_rf_14[7]} {cpu/u_regfile/debug_rf_14[8]} {cpu/u_regfile/debug_rf_14[9]} {cpu/u_regfile/debug_rf_14[10]} {cpu/u_regfile/debug_rf_14[11]} {cpu/u_regfile/debug_rf_14[12]} {cpu/u_regfile/debug_rf_14[13]} {cpu/u_regfile/debug_rf_14[14]} {cpu/u_regfile/debug_rf_14[15]} {cpu/u_regfile/debug_rf_14[16]} {cpu/u_regfile/debug_rf_14[17]} {cpu/u_regfile/debug_rf_14[18]} {cpu/u_regfile/debug_rf_14[19]} {cpu/u_regfile/debug_rf_14[20]} {cpu/u_regfile/debug_rf_14[21]} {cpu/u_regfile/debug_rf_14[22]} {cpu/u_regfile/debug_rf_14[23]} {cpu/u_regfile/debug_rf_14[24]} {cpu/u_regfile/debug_rf_14[25]} {cpu/u_regfile/debug_rf_14[26]} {cpu/u_regfile/debug_rf_14[27]} {cpu/u_regfile/debug_rf_14[28]} {cpu/u_regfile/debug_rf_14[29]} {cpu/u_regfile/debug_rf_14[30]} {cpu/u_regfile/debug_rf_14[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 32 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {cpu/u_regfile/debug_rf_5[0]} {cpu/u_regfile/debug_rf_5[1]} {cpu/u_regfile/debug_rf_5[2]} {cpu/u_regfile/debug_rf_5[3]} {cpu/u_regfile/debug_rf_5[4]} {cpu/u_regfile/debug_rf_5[5]} {cpu/u_regfile/debug_rf_5[6]} {cpu/u_regfile/debug_rf_5[7]} {cpu/u_regfile/debug_rf_5[8]} {cpu/u_regfile/debug_rf_5[9]} {cpu/u_regfile/debug_rf_5[10]} {cpu/u_regfile/debug_rf_5[11]} {cpu/u_regfile/debug_rf_5[12]} {cpu/u_regfile/debug_rf_5[13]} {cpu/u_regfile/debug_rf_5[14]} {cpu/u_regfile/debug_rf_5[15]} {cpu/u_regfile/debug_rf_5[16]} {cpu/u_regfile/debug_rf_5[17]} {cpu/u_regfile/debug_rf_5[18]} {cpu/u_regfile/debug_rf_5[19]} {cpu/u_regfile/debug_rf_5[20]} {cpu/u_regfile/debug_rf_5[21]} {cpu/u_regfile/debug_rf_5[22]} {cpu/u_regfile/debug_rf_5[23]} {cpu/u_regfile/debug_rf_5[24]} {cpu/u_regfile/debug_rf_5[25]} {cpu/u_regfile/debug_rf_5[26]} {cpu/u_regfile/debug_rf_5[27]} {cpu/u_regfile/debug_rf_5[28]} {cpu/u_regfile/debug_rf_5[29]} {cpu/u_regfile/debug_rf_5[30]} {cpu/u_regfile/debug_rf_5[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 32 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {cpu/u_regfile/debug_rf_25[0]} {cpu/u_regfile/debug_rf_25[1]} {cpu/u_regfile/debug_rf_25[2]} {cpu/u_regfile/debug_rf_25[3]} {cpu/u_regfile/debug_rf_25[4]} {cpu/u_regfile/debug_rf_25[5]} {cpu/u_regfile/debug_rf_25[6]} {cpu/u_regfile/debug_rf_25[7]} {cpu/u_regfile/debug_rf_25[8]} {cpu/u_regfile/debug_rf_25[9]} {cpu/u_regfile/debug_rf_25[10]} {cpu/u_regfile/debug_rf_25[11]} {cpu/u_regfile/debug_rf_25[12]} {cpu/u_regfile/debug_rf_25[13]} {cpu/u_regfile/debug_rf_25[14]} {cpu/u_regfile/debug_rf_25[15]} {cpu/u_regfile/debug_rf_25[16]} {cpu/u_regfile/debug_rf_25[17]} {cpu/u_regfile/debug_rf_25[18]} {cpu/u_regfile/debug_rf_25[19]} {cpu/u_regfile/debug_rf_25[20]} {cpu/u_regfile/debug_rf_25[21]} {cpu/u_regfile/debug_rf_25[22]} {cpu/u_regfile/debug_rf_25[23]} {cpu/u_regfile/debug_rf_25[24]} {cpu/u_regfile/debug_rf_25[25]} {cpu/u_regfile/debug_rf_25[26]} {cpu/u_regfile/debug_rf_25[27]} {cpu/u_regfile/debug_rf_25[28]} {cpu/u_regfile/debug_rf_25[29]} {cpu/u_regfile/debug_rf_25[30]} {cpu/u_regfile/debug_rf_25[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 32 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {cpu/u_regfile/debug_rf_4[0]} {cpu/u_regfile/debug_rf_4[1]} {cpu/u_regfile/debug_rf_4[2]} {cpu/u_regfile/debug_rf_4[3]} {cpu/u_regfile/debug_rf_4[4]} {cpu/u_regfile/debug_rf_4[5]} {cpu/u_regfile/debug_rf_4[6]} {cpu/u_regfile/debug_rf_4[7]} {cpu/u_regfile/debug_rf_4[8]} {cpu/u_regfile/debug_rf_4[9]} {cpu/u_regfile/debug_rf_4[10]} {cpu/u_regfile/debug_rf_4[11]} {cpu/u_regfile/debug_rf_4[12]} {cpu/u_regfile/debug_rf_4[13]} {cpu/u_regfile/debug_rf_4[14]} {cpu/u_regfile/debug_rf_4[15]} {cpu/u_regfile/debug_rf_4[16]} {cpu/u_regfile/debug_rf_4[17]} {cpu/u_regfile/debug_rf_4[18]} {cpu/u_regfile/debug_rf_4[19]} {cpu/u_regfile/debug_rf_4[20]} {cpu/u_regfile/debug_rf_4[21]} {cpu/u_regfile/debug_rf_4[22]} {cpu/u_regfile/debug_rf_4[23]} {cpu/u_regfile/debug_rf_4[24]} {cpu/u_regfile/debug_rf_4[25]} {cpu/u_regfile/debug_rf_4[26]} {cpu/u_regfile/debug_rf_4[27]} {cpu/u_regfile/debug_rf_4[28]} {cpu/u_regfile/debug_rf_4[29]} {cpu/u_regfile/debug_rf_4[30]} {cpu/u_regfile/debug_rf_4[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 32 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list {cpu/u_regfile/debug_rf_13[0]} {cpu/u_regfile/debug_rf_13[1]} {cpu/u_regfile/debug_rf_13[2]} {cpu/u_regfile/debug_rf_13[3]} {cpu/u_regfile/debug_rf_13[4]} {cpu/u_regfile/debug_rf_13[5]} {cpu/u_regfile/debug_rf_13[6]} {cpu/u_regfile/debug_rf_13[7]} {cpu/u_regfile/debug_rf_13[8]} {cpu/u_regfile/debug_rf_13[9]} {cpu/u_regfile/debug_rf_13[10]} {cpu/u_regfile/debug_rf_13[11]} {cpu/u_regfile/debug_rf_13[12]} {cpu/u_regfile/debug_rf_13[13]} {cpu/u_regfile/debug_rf_13[14]} {cpu/u_regfile/debug_rf_13[15]} {cpu/u_regfile/debug_rf_13[16]} {cpu/u_regfile/debug_rf_13[17]} {cpu/u_regfile/debug_rf_13[18]} {cpu/u_regfile/debug_rf_13[19]} {cpu/u_regfile/debug_rf_13[20]} {cpu/u_regfile/debug_rf_13[21]} {cpu/u_regfile/debug_rf_13[22]} {cpu/u_regfile/debug_rf_13[23]} {cpu/u_regfile/debug_rf_13[24]} {cpu/u_regfile/debug_rf_13[25]} {cpu/u_regfile/debug_rf_13[26]} {cpu/u_regfile/debug_rf_13[27]} {cpu/u_regfile/debug_rf_13[28]} {cpu/u_regfile/debug_rf_13[29]} {cpu/u_regfile/debug_rf_13[30]} {cpu/u_regfile/debug_rf_13[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 32 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list {cpu/u_regfile/debug_rf_26[0]} {cpu/u_regfile/debug_rf_26[1]} {cpu/u_regfile/debug_rf_26[2]} {cpu/u_regfile/debug_rf_26[3]} {cpu/u_regfile/debug_rf_26[4]} {cpu/u_regfile/debug_rf_26[5]} {cpu/u_regfile/debug_rf_26[6]} {cpu/u_regfile/debug_rf_26[7]} {cpu/u_regfile/debug_rf_26[8]} {cpu/u_regfile/debug_rf_26[9]} {cpu/u_regfile/debug_rf_26[10]} {cpu/u_regfile/debug_rf_26[11]} {cpu/u_regfile/debug_rf_26[12]} {cpu/u_regfile/debug_rf_26[13]} {cpu/u_regfile/debug_rf_26[14]} {cpu/u_regfile/debug_rf_26[15]} {cpu/u_regfile/debug_rf_26[16]} {cpu/u_regfile/debug_rf_26[17]} {cpu/u_regfile/debug_rf_26[18]} {cpu/u_regfile/debug_rf_26[19]} {cpu/u_regfile/debug_rf_26[20]} {cpu/u_regfile/debug_rf_26[21]} {cpu/u_regfile/debug_rf_26[22]} {cpu/u_regfile/debug_rf_26[23]} {cpu/u_regfile/debug_rf_26[24]} {cpu/u_regfile/debug_rf_26[25]} {cpu/u_regfile/debug_rf_26[26]} {cpu/u_regfile/debug_rf_26[27]} {cpu/u_regfile/debug_rf_26[28]} {cpu/u_regfile/debug_rf_26[29]} {cpu/u_regfile/debug_rf_26[30]} {cpu/u_regfile/debug_rf_26[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 32 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list {cpu/u_regfile/debug_rf_7[0]} {cpu/u_regfile/debug_rf_7[1]} {cpu/u_regfile/debug_rf_7[2]} {cpu/u_regfile/debug_rf_7[3]} {cpu/u_regfile/debug_rf_7[4]} {cpu/u_regfile/debug_rf_7[5]} {cpu/u_regfile/debug_rf_7[6]} {cpu/u_regfile/debug_rf_7[7]} {cpu/u_regfile/debug_rf_7[8]} {cpu/u_regfile/debug_rf_7[9]} {cpu/u_regfile/debug_rf_7[10]} {cpu/u_regfile/debug_rf_7[11]} {cpu/u_regfile/debug_rf_7[12]} {cpu/u_regfile/debug_rf_7[13]} {cpu/u_regfile/debug_rf_7[14]} {cpu/u_regfile/debug_rf_7[15]} {cpu/u_regfile/debug_rf_7[16]} {cpu/u_regfile/debug_rf_7[17]} {cpu/u_regfile/debug_rf_7[18]} {cpu/u_regfile/debug_rf_7[19]} {cpu/u_regfile/debug_rf_7[20]} {cpu/u_regfile/debug_rf_7[21]} {cpu/u_regfile/debug_rf_7[22]} {cpu/u_regfile/debug_rf_7[23]} {cpu/u_regfile/debug_rf_7[24]} {cpu/u_regfile/debug_rf_7[25]} {cpu/u_regfile/debug_rf_7[26]} {cpu/u_regfile/debug_rf_7[27]} {cpu/u_regfile/debug_rf_7[28]} {cpu/u_regfile/debug_rf_7[29]} {cpu/u_regfile/debug_rf_7[30]} {cpu/u_regfile/debug_rf_7[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 32 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list {cpu/u_regfile/debug_rf_12[0]} {cpu/u_regfile/debug_rf_12[1]} {cpu/u_regfile/debug_rf_12[2]} {cpu/u_regfile/debug_rf_12[3]} {cpu/u_regfile/debug_rf_12[4]} {cpu/u_regfile/debug_rf_12[5]} {cpu/u_regfile/debug_rf_12[6]} {cpu/u_regfile/debug_rf_12[7]} {cpu/u_regfile/debug_rf_12[8]} {cpu/u_regfile/debug_rf_12[9]} {cpu/u_regfile/debug_rf_12[10]} {cpu/u_regfile/debug_rf_12[11]} {cpu/u_regfile/debug_rf_12[12]} {cpu/u_regfile/debug_rf_12[13]} {cpu/u_regfile/debug_rf_12[14]} {cpu/u_regfile/debug_rf_12[15]} {cpu/u_regfile/debug_rf_12[16]} {cpu/u_regfile/debug_rf_12[17]} {cpu/u_regfile/debug_rf_12[18]} {cpu/u_regfile/debug_rf_12[19]} {cpu/u_regfile/debug_rf_12[20]} {cpu/u_regfile/debug_rf_12[21]} {cpu/u_regfile/debug_rf_12[22]} {cpu/u_regfile/debug_rf_12[23]} {cpu/u_regfile/debug_rf_12[24]} {cpu/u_regfile/debug_rf_12[25]} {cpu/u_regfile/debug_rf_12[26]} {cpu/u_regfile/debug_rf_12[27]} {cpu/u_regfile/debug_rf_12[28]} {cpu/u_regfile/debug_rf_12[29]} {cpu/u_regfile/debug_rf_12[30]} {cpu/u_regfile/debug_rf_12[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 32 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list {cpu/u_regfile/debug_rf_17[0]} {cpu/u_regfile/debug_rf_17[1]} {cpu/u_regfile/debug_rf_17[2]} {cpu/u_regfile/debug_rf_17[3]} {cpu/u_regfile/debug_rf_17[4]} {cpu/u_regfile/debug_rf_17[5]} {cpu/u_regfile/debug_rf_17[6]} {cpu/u_regfile/debug_rf_17[7]} {cpu/u_regfile/debug_rf_17[8]} {cpu/u_regfile/debug_rf_17[9]} {cpu/u_regfile/debug_rf_17[10]} {cpu/u_regfile/debug_rf_17[11]} {cpu/u_regfile/debug_rf_17[12]} {cpu/u_regfile/debug_rf_17[13]} {cpu/u_regfile/debug_rf_17[14]} {cpu/u_regfile/debug_rf_17[15]} {cpu/u_regfile/debug_rf_17[16]} {cpu/u_regfile/debug_rf_17[17]} {cpu/u_regfile/debug_rf_17[18]} {cpu/u_regfile/debug_rf_17[19]} {cpu/u_regfile/debug_rf_17[20]} {cpu/u_regfile/debug_rf_17[21]} {cpu/u_regfile/debug_rf_17[22]} {cpu/u_regfile/debug_rf_17[23]} {cpu/u_regfile/debug_rf_17[24]} {cpu/u_regfile/debug_rf_17[25]} {cpu/u_regfile/debug_rf_17[26]} {cpu/u_regfile/debug_rf_17[27]} {cpu/u_regfile/debug_rf_17[28]} {cpu/u_regfile/debug_rf_17[29]} {cpu/u_regfile/debug_rf_17[30]} {cpu/u_regfile/debug_rf_17[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe11]
set_property port_width 32 [get_debug_ports u_ila_0/probe11]
connect_debug_port u_ila_0/probe11 [get_nets [list {cpu/u_regfile/debug_rf_15[0]} {cpu/u_regfile/debug_rf_15[1]} {cpu/u_regfile/debug_rf_15[2]} {cpu/u_regfile/debug_rf_15[3]} {cpu/u_regfile/debug_rf_15[4]} {cpu/u_regfile/debug_rf_15[5]} {cpu/u_regfile/debug_rf_15[6]} {cpu/u_regfile/debug_rf_15[7]} {cpu/u_regfile/debug_rf_15[8]} {cpu/u_regfile/debug_rf_15[9]} {cpu/u_regfile/debug_rf_15[10]} {cpu/u_regfile/debug_rf_15[11]} {cpu/u_regfile/debug_rf_15[12]} {cpu/u_regfile/debug_rf_15[13]} {cpu/u_regfile/debug_rf_15[14]} {cpu/u_regfile/debug_rf_15[15]} {cpu/u_regfile/debug_rf_15[16]} {cpu/u_regfile/debug_rf_15[17]} {cpu/u_regfile/debug_rf_15[18]} {cpu/u_regfile/debug_rf_15[19]} {cpu/u_regfile/debug_rf_15[20]} {cpu/u_regfile/debug_rf_15[21]} {cpu/u_regfile/debug_rf_15[22]} {cpu/u_regfile/debug_rf_15[23]} {cpu/u_regfile/debug_rf_15[24]} {cpu/u_regfile/debug_rf_15[25]} {cpu/u_regfile/debug_rf_15[26]} {cpu/u_regfile/debug_rf_15[27]} {cpu/u_regfile/debug_rf_15[28]} {cpu/u_regfile/debug_rf_15[29]} {cpu/u_regfile/debug_rf_15[30]} {cpu/u_regfile/debug_rf_15[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe12]
set_property port_width 32 [get_debug_ports u_ila_0/probe12]
connect_debug_port u_ila_0/probe12 [get_nets [list {cpu/u_regfile/debug_rf_0[0]} {cpu/u_regfile/debug_rf_0[1]} {cpu/u_regfile/debug_rf_0[2]} {cpu/u_regfile/debug_rf_0[3]} {cpu/u_regfile/debug_rf_0[4]} {cpu/u_regfile/debug_rf_0[5]} {cpu/u_regfile/debug_rf_0[6]} {cpu/u_regfile/debug_rf_0[7]} {cpu/u_regfile/debug_rf_0[8]} {cpu/u_regfile/debug_rf_0[9]} {cpu/u_regfile/debug_rf_0[10]} {cpu/u_regfile/debug_rf_0[11]} {cpu/u_regfile/debug_rf_0[12]} {cpu/u_regfile/debug_rf_0[13]} {cpu/u_regfile/debug_rf_0[14]} {cpu/u_regfile/debug_rf_0[15]} {cpu/u_regfile/debug_rf_0[16]} {cpu/u_regfile/debug_rf_0[17]} {cpu/u_regfile/debug_rf_0[18]} {cpu/u_regfile/debug_rf_0[19]} {cpu/u_regfile/debug_rf_0[20]} {cpu/u_regfile/debug_rf_0[21]} {cpu/u_regfile/debug_rf_0[22]} {cpu/u_regfile/debug_rf_0[23]} {cpu/u_regfile/debug_rf_0[24]} {cpu/u_regfile/debug_rf_0[25]} {cpu/u_regfile/debug_rf_0[26]} {cpu/u_regfile/debug_rf_0[27]} {cpu/u_regfile/debug_rf_0[28]} {cpu/u_regfile/debug_rf_0[29]} {cpu/u_regfile/debug_rf_0[30]} {cpu/u_regfile/debug_rf_0[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe13]
set_property port_width 32 [get_debug_ports u_ila_0/probe13]
connect_debug_port u_ila_0/probe13 [get_nets [list {cpu/u_regfile/debug_rf_30[0]} {cpu/u_regfile/debug_rf_30[1]} {cpu/u_regfile/debug_rf_30[2]} {cpu/u_regfile/debug_rf_30[3]} {cpu/u_regfile/debug_rf_30[4]} {cpu/u_regfile/debug_rf_30[5]} {cpu/u_regfile/debug_rf_30[6]} {cpu/u_regfile/debug_rf_30[7]} {cpu/u_regfile/debug_rf_30[8]} {cpu/u_regfile/debug_rf_30[9]} {cpu/u_regfile/debug_rf_30[10]} {cpu/u_regfile/debug_rf_30[11]} {cpu/u_regfile/debug_rf_30[12]} {cpu/u_regfile/debug_rf_30[13]} {cpu/u_regfile/debug_rf_30[14]} {cpu/u_regfile/debug_rf_30[15]} {cpu/u_regfile/debug_rf_30[16]} {cpu/u_regfile/debug_rf_30[17]} {cpu/u_regfile/debug_rf_30[18]} {cpu/u_regfile/debug_rf_30[19]} {cpu/u_regfile/debug_rf_30[20]} {cpu/u_regfile/debug_rf_30[21]} {cpu/u_regfile/debug_rf_30[22]} {cpu/u_regfile/debug_rf_30[23]} {cpu/u_regfile/debug_rf_30[24]} {cpu/u_regfile/debug_rf_30[25]} {cpu/u_regfile/debug_rf_30[26]} {cpu/u_regfile/debug_rf_30[27]} {cpu/u_regfile/debug_rf_30[28]} {cpu/u_regfile/debug_rf_30[29]} {cpu/u_regfile/debug_rf_30[30]} {cpu/u_regfile/debug_rf_30[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe14]
set_property port_width 32 [get_debug_ports u_ila_0/probe14]
connect_debug_port u_ila_0/probe14 [get_nets [list {cpu/inst_EX[0]} {cpu/inst_EX[1]} {cpu/inst_EX[2]} {cpu/inst_EX[3]} {cpu/inst_EX[4]} {cpu/inst_EX[5]} {cpu/inst_EX[6]} {cpu/inst_EX[7]} {cpu/inst_EX[8]} {cpu/inst_EX[9]} {cpu/inst_EX[10]} {cpu/inst_EX[11]} {cpu/inst_EX[12]} {cpu/inst_EX[13]} {cpu/inst_EX[14]} {cpu/inst_EX[15]} {cpu/inst_EX[16]} {cpu/inst_EX[17]} {cpu/inst_EX[18]} {cpu/inst_EX[19]} {cpu/inst_EX[20]} {cpu/inst_EX[21]} {cpu/inst_EX[22]} {cpu/inst_EX[23]} {cpu/inst_EX[24]} {cpu/inst_EX[25]} {cpu/inst_EX[26]} {cpu/inst_EX[27]} {cpu/inst_EX[28]} {cpu/inst_EX[29]} {cpu/inst_EX[30]} {cpu/inst_EX[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe15]
set_property port_width 4 [get_debug_ports u_ila_0/probe15]
connect_debug_port u_ila_0/probe15 [get_nets [list {cpu/data_sram_wstrb[0]} {cpu/data_sram_wstrb[1]} {cpu/data_sram_wstrb[2]} {cpu/data_sram_wstrb[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe16]
set_property port_width 32 [get_debug_ports u_ila_0/probe16]
connect_debug_port u_ila_0/probe16 [get_nets [list {cpu/data_sram_rdata[0]} {cpu/data_sram_rdata[1]} {cpu/data_sram_rdata[2]} {cpu/data_sram_rdata[3]} {cpu/data_sram_rdata[4]} {cpu/data_sram_rdata[5]} {cpu/data_sram_rdata[6]} {cpu/data_sram_rdata[7]} {cpu/data_sram_rdata[8]} {cpu/data_sram_rdata[9]} {cpu/data_sram_rdata[10]} {cpu/data_sram_rdata[11]} {cpu/data_sram_rdata[12]} {cpu/data_sram_rdata[13]} {cpu/data_sram_rdata[14]} {cpu/data_sram_rdata[15]} {cpu/data_sram_rdata[16]} {cpu/data_sram_rdata[17]} {cpu/data_sram_rdata[18]} {cpu/data_sram_rdata[19]} {cpu/data_sram_rdata[20]} {cpu/data_sram_rdata[21]} {cpu/data_sram_rdata[22]} {cpu/data_sram_rdata[23]} {cpu/data_sram_rdata[24]} {cpu/data_sram_rdata[25]} {cpu/data_sram_rdata[26]} {cpu/data_sram_rdata[27]} {cpu/data_sram_rdata[28]} {cpu/data_sram_rdata[29]} {cpu/data_sram_rdata[30]} {cpu/data_sram_rdata[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe17]
set_property port_width 2 [get_debug_ports u_ila_0/probe17]
connect_debug_port u_ila_0/probe17 [get_nets [list {cpu/IF_working[0]} {cpu/IF_working[1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe18]
set_property port_width 32 [get_debug_ports u_ila_0/probe18]
connect_debug_port u_ila_0/probe18 [get_nets [list {cpu/data_sram_addr[0]} {cpu/data_sram_addr[1]} {cpu/data_sram_addr[2]} {cpu/data_sram_addr[3]} {cpu/data_sram_addr[4]} {cpu/data_sram_addr[5]} {cpu/data_sram_addr[6]} {cpu/data_sram_addr[7]} {cpu/data_sram_addr[8]} {cpu/data_sram_addr[9]} {cpu/data_sram_addr[10]} {cpu/data_sram_addr[11]} {cpu/data_sram_addr[12]} {cpu/data_sram_addr[13]} {cpu/data_sram_addr[14]} {cpu/data_sram_addr[15]} {cpu/data_sram_addr[16]} {cpu/data_sram_addr[17]} {cpu/data_sram_addr[18]} {cpu/data_sram_addr[19]} {cpu/data_sram_addr[20]} {cpu/data_sram_addr[21]} {cpu/data_sram_addr[22]} {cpu/data_sram_addr[23]} {cpu/data_sram_addr[24]} {cpu/data_sram_addr[25]} {cpu/data_sram_addr[26]} {cpu/data_sram_addr[27]} {cpu/data_sram_addr[28]} {cpu/data_sram_addr[29]} {cpu/data_sram_addr[30]} {cpu/data_sram_addr[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe19]
set_property port_width 2 [get_debug_ports u_ila_0/probe19]
connect_debug_port u_ila_0/probe19 [get_nets [list {cpu/data_sram_size[0]} {cpu/data_sram_size[1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe20]
set_property port_width 32 [get_debug_ports u_ila_0/probe20]
connect_debug_port u_ila_0/probe20 [get_nets [list {cpu/data_sram_wdata[0]} {cpu/data_sram_wdata[1]} {cpu/data_sram_wdata[2]} {cpu/data_sram_wdata[3]} {cpu/data_sram_wdata[4]} {cpu/data_sram_wdata[5]} {cpu/data_sram_wdata[6]} {cpu/data_sram_wdata[7]} {cpu/data_sram_wdata[8]} {cpu/data_sram_wdata[9]} {cpu/data_sram_wdata[10]} {cpu/data_sram_wdata[11]} {cpu/data_sram_wdata[12]} {cpu/data_sram_wdata[13]} {cpu/data_sram_wdata[14]} {cpu/data_sram_wdata[15]} {cpu/data_sram_wdata[16]} {cpu/data_sram_wdata[17]} {cpu/data_sram_wdata[18]} {cpu/data_sram_wdata[19]} {cpu/data_sram_wdata[20]} {cpu/data_sram_wdata[21]} {cpu/data_sram_wdata[22]} {cpu/data_sram_wdata[23]} {cpu/data_sram_wdata[24]} {cpu/data_sram_wdata[25]} {cpu/data_sram_wdata[26]} {cpu/data_sram_wdata[27]} {cpu/data_sram_wdata[28]} {cpu/data_sram_wdata[29]} {cpu/data_sram_wdata[30]} {cpu/data_sram_wdata[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe21]
set_property port_width 32 [get_debug_ports u_ila_0/probe21]
connect_debug_port u_ila_0/probe21 [get_nets [list {cpu/inst_ID[0]} {cpu/inst_ID[1]} {cpu/inst_ID[2]} {cpu/inst_ID[3]} {cpu/inst_ID[4]} {cpu/inst_ID[5]} {cpu/inst_ID[6]} {cpu/inst_ID[7]} {cpu/inst_ID[8]} {cpu/inst_ID[9]} {cpu/inst_ID[10]} {cpu/inst_ID[11]} {cpu/inst_ID[12]} {cpu/inst_ID[13]} {cpu/inst_ID[14]} {cpu/inst_ID[15]} {cpu/inst_ID[16]} {cpu/inst_ID[17]} {cpu/inst_ID[18]} {cpu/inst_ID[19]} {cpu/inst_ID[20]} {cpu/inst_ID[21]} {cpu/inst_ID[22]} {cpu/inst_ID[23]} {cpu/inst_ID[24]} {cpu/inst_ID[25]} {cpu/inst_ID[26]} {cpu/inst_ID[27]} {cpu/inst_ID[28]} {cpu/inst_ID[29]} {cpu/inst_ID[30]} {cpu/inst_ID[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe22]
set_property port_width 32 [get_debug_ports u_ila_0/probe22]
connect_debug_port u_ila_0/probe22 [get_nets [list {cpu/pc[0]} {cpu/pc[1]} {cpu/pc[2]} {cpu/pc[3]} {cpu/pc[4]} {cpu/pc[5]} {cpu/pc[6]} {cpu/pc[7]} {cpu/pc[8]} {cpu/pc[9]} {cpu/pc[10]} {cpu/pc[11]} {cpu/pc[12]} {cpu/pc[13]} {cpu/pc[14]} {cpu/pc[15]} {cpu/pc[16]} {cpu/pc[17]} {cpu/pc[18]} {cpu/pc[19]} {cpu/pc[20]} {cpu/pc[21]} {cpu/pc[22]} {cpu/pc[23]} {cpu/pc[24]} {cpu/pc[25]} {cpu/pc[26]} {cpu/pc[27]} {cpu/pc[28]} {cpu/pc[29]} {cpu/pc[30]} {cpu/pc[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe23]
set_property port_width 2 [get_debug_ports u_ila_0/probe23]
connect_debug_port u_ila_0/probe23 [get_nets [list {cpu/inst_sram_size[0]} {cpu/inst_sram_size[1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe24]
set_property port_width 32 [get_debug_ports u_ila_0/probe24]
connect_debug_port u_ila_0/probe24 [get_nets [list {cpu/inst_IF[0]} {cpu/inst_IF[1]} {cpu/inst_IF[2]} {cpu/inst_IF[3]} {cpu/inst_IF[4]} {cpu/inst_IF[5]} {cpu/inst_IF[6]} {cpu/inst_IF[7]} {cpu/inst_IF[8]} {cpu/inst_IF[9]} {cpu/inst_IF[10]} {cpu/inst_IF[11]} {cpu/inst_IF[12]} {cpu/inst_IF[13]} {cpu/inst_IF[14]} {cpu/inst_IF[15]} {cpu/inst_IF[16]} {cpu/inst_IF[17]} {cpu/inst_IF[18]} {cpu/inst_IF[19]} {cpu/inst_IF[20]} {cpu/inst_IF[21]} {cpu/inst_IF[22]} {cpu/inst_IF[23]} {cpu/inst_IF[24]} {cpu/inst_IF[25]} {cpu/inst_IF[26]} {cpu/inst_IF[27]} {cpu/inst_IF[28]} {cpu/inst_IF[29]} {cpu/inst_IF[30]} {cpu/inst_IF[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe25]
set_property port_width 32 [get_debug_ports u_ila_0/probe25]
connect_debug_port u_ila_0/probe25 [get_nets [list {cpu/inst_sram_rdata[0]} {cpu/inst_sram_rdata[1]} {cpu/inst_sram_rdata[2]} {cpu/inst_sram_rdata[3]} {cpu/inst_sram_rdata[4]} {cpu/inst_sram_rdata[5]} {cpu/inst_sram_rdata[6]} {cpu/inst_sram_rdata[7]} {cpu/inst_sram_rdata[8]} {cpu/inst_sram_rdata[9]} {cpu/inst_sram_rdata[10]} {cpu/inst_sram_rdata[11]} {cpu/inst_sram_rdata[12]} {cpu/inst_sram_rdata[13]} {cpu/inst_sram_rdata[14]} {cpu/inst_sram_rdata[15]} {cpu/inst_sram_rdata[16]} {cpu/inst_sram_rdata[17]} {cpu/inst_sram_rdata[18]} {cpu/inst_sram_rdata[19]} {cpu/inst_sram_rdata[20]} {cpu/inst_sram_rdata[21]} {cpu/inst_sram_rdata[22]} {cpu/inst_sram_rdata[23]} {cpu/inst_sram_rdata[24]} {cpu/inst_sram_rdata[25]} {cpu/inst_sram_rdata[26]} {cpu/inst_sram_rdata[27]} {cpu/inst_sram_rdata[28]} {cpu/inst_sram_rdata[29]} {cpu/inst_sram_rdata[30]} {cpu/inst_sram_rdata[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe26]
set_property port_width 4 [get_debug_ports u_ila_0/probe26]
connect_debug_port u_ila_0/probe26 [get_nets [list {cpu/inst_sram_wstrb[0]} {cpu/inst_sram_wstrb[1]} {cpu/inst_sram_wstrb[2]} {cpu/inst_sram_wstrb[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe27]
set_property port_width 32 [get_debug_ports u_ila_0/probe27]
connect_debug_port u_ila_0/probe27 [get_nets [list {cpu/inst_sram_addr[0]} {cpu/inst_sram_addr[1]} {cpu/inst_sram_addr[2]} {cpu/inst_sram_addr[3]} {cpu/inst_sram_addr[4]} {cpu/inst_sram_addr[5]} {cpu/inst_sram_addr[6]} {cpu/inst_sram_addr[7]} {cpu/inst_sram_addr[8]} {cpu/inst_sram_addr[9]} {cpu/inst_sram_addr[10]} {cpu/inst_sram_addr[11]} {cpu/inst_sram_addr[12]} {cpu/inst_sram_addr[13]} {cpu/inst_sram_addr[14]} {cpu/inst_sram_addr[15]} {cpu/inst_sram_addr[16]} {cpu/inst_sram_addr[17]} {cpu/inst_sram_addr[18]} {cpu/inst_sram_addr[19]} {cpu/inst_sram_addr[20]} {cpu/inst_sram_addr[21]} {cpu/inst_sram_addr[22]} {cpu/inst_sram_addr[23]} {cpu/inst_sram_addr[24]} {cpu/inst_sram_addr[25]} {cpu/inst_sram_addr[26]} {cpu/inst_sram_addr[27]} {cpu/inst_sram_addr[28]} {cpu/inst_sram_addr[29]} {cpu/inst_sram_addr[30]} {cpu/inst_sram_addr[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe28]
set_property port_width 32 [get_debug_ports u_ila_0/probe28]
connect_debug_port u_ila_0/probe28 [get_nets [list {cpu/inst_sram_wdata[0]} {cpu/inst_sram_wdata[1]} {cpu/inst_sram_wdata[2]} {cpu/inst_sram_wdata[3]} {cpu/inst_sram_wdata[4]} {cpu/inst_sram_wdata[5]} {cpu/inst_sram_wdata[6]} {cpu/inst_sram_wdata[7]} {cpu/inst_sram_wdata[8]} {cpu/inst_sram_wdata[9]} {cpu/inst_sram_wdata[10]} {cpu/inst_sram_wdata[11]} {cpu/inst_sram_wdata[12]} {cpu/inst_sram_wdata[13]} {cpu/inst_sram_wdata[14]} {cpu/inst_sram_wdata[15]} {cpu/inst_sram_wdata[16]} {cpu/inst_sram_wdata[17]} {cpu/inst_sram_wdata[18]} {cpu/inst_sram_wdata[19]} {cpu/inst_sram_wdata[20]} {cpu/inst_sram_wdata[21]} {cpu/inst_sram_wdata[22]} {cpu/inst_sram_wdata[23]} {cpu/inst_sram_wdata[24]} {cpu/inst_sram_wdata[25]} {cpu/inst_sram_wdata[26]} {cpu/inst_sram_wdata[27]} {cpu/inst_sram_wdata[28]} {cpu/inst_sram_wdata[29]} {cpu/inst_sram_wdata[30]} {cpu/inst_sram_wdata[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe29]
set_property port_width 32 [get_debug_ports u_ila_0/probe29]
connect_debug_port u_ila_0/probe29 [get_nets [list {cpu/pc_EX[0]} {cpu/pc_EX[1]} {cpu/pc_EX[2]} {cpu/pc_EX[3]} {cpu/pc_EX[4]} {cpu/pc_EX[5]} {cpu/pc_EX[6]} {cpu/pc_EX[7]} {cpu/pc_EX[8]} {cpu/pc_EX[9]} {cpu/pc_EX[10]} {cpu/pc_EX[11]} {cpu/pc_EX[12]} {cpu/pc_EX[13]} {cpu/pc_EX[14]} {cpu/pc_EX[15]} {cpu/pc_EX[16]} {cpu/pc_EX[17]} {cpu/pc_EX[18]} {cpu/pc_EX[19]} {cpu/pc_EX[20]} {cpu/pc_EX[21]} {cpu/pc_EX[22]} {cpu/pc_EX[23]} {cpu/pc_EX[24]} {cpu/pc_EX[25]} {cpu/pc_EX[26]} {cpu/pc_EX[27]} {cpu/pc_EX[28]} {cpu/pc_EX[29]} {cpu/pc_EX[30]} {cpu/pc_EX[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe30]
set_property port_width 32 [get_debug_ports u_ila_0/probe30]
connect_debug_port u_ila_0/probe30 [get_nets [list {cpu/pc_ID[0]} {cpu/pc_ID[1]} {cpu/pc_ID[2]} {cpu/pc_ID[3]} {cpu/pc_ID[4]} {cpu/pc_ID[5]} {cpu/pc_ID[6]} {cpu/pc_ID[7]} {cpu/pc_ID[8]} {cpu/pc_ID[9]} {cpu/pc_ID[10]} {cpu/pc_ID[11]} {cpu/pc_ID[12]} {cpu/pc_ID[13]} {cpu/pc_ID[14]} {cpu/pc_ID[15]} {cpu/pc_ID[16]} {cpu/pc_ID[17]} {cpu/pc_ID[18]} {cpu/pc_ID[19]} {cpu/pc_ID[20]} {cpu/pc_ID[21]} {cpu/pc_ID[22]} {cpu/pc_ID[23]} {cpu/pc_ID[24]} {cpu/pc_ID[25]} {cpu/pc_ID[26]} {cpu/pc_ID[27]} {cpu/pc_ID[28]} {cpu/pc_ID[29]} {cpu/pc_ID[30]} {cpu/pc_ID[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe31]
set_property port_width 32 [get_debug_ports u_ila_0/probe31]
connect_debug_port u_ila_0/probe31 [get_nets [list {cpu/pc_MEM[0]} {cpu/pc_MEM[1]} {cpu/pc_MEM[2]} {cpu/pc_MEM[3]} {cpu/pc_MEM[4]} {cpu/pc_MEM[5]} {cpu/pc_MEM[6]} {cpu/pc_MEM[7]} {cpu/pc_MEM[8]} {cpu/pc_MEM[9]} {cpu/pc_MEM[10]} {cpu/pc_MEM[11]} {cpu/pc_MEM[12]} {cpu/pc_MEM[13]} {cpu/pc_MEM[14]} {cpu/pc_MEM[15]} {cpu/pc_MEM[16]} {cpu/pc_MEM[17]} {cpu/pc_MEM[18]} {cpu/pc_MEM[19]} {cpu/pc_MEM[20]} {cpu/pc_MEM[21]} {cpu/pc_MEM[22]} {cpu/pc_MEM[23]} {cpu/pc_MEM[24]} {cpu/pc_MEM[25]} {cpu/pc_MEM[26]} {cpu/pc_MEM[27]} {cpu/pc_MEM[28]} {cpu/pc_MEM[29]} {cpu/pc_MEM[30]} {cpu/pc_MEM[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe32]
set_property port_width 32 [get_debug_ports u_ila_0/probe32]
connect_debug_port u_ila_0/probe32 [get_nets [list {cpu/pc_WB[0]} {cpu/pc_WB[1]} {cpu/pc_WB[2]} {cpu/pc_WB[3]} {cpu/pc_WB[4]} {cpu/pc_WB[5]} {cpu/pc_WB[6]} {cpu/pc_WB[7]} {cpu/pc_WB[8]} {cpu/pc_WB[9]} {cpu/pc_WB[10]} {cpu/pc_WB[11]} {cpu/pc_WB[12]} {cpu/pc_WB[13]} {cpu/pc_WB[14]} {cpu/pc_WB[15]} {cpu/pc_WB[16]} {cpu/pc_WB[17]} {cpu/pc_WB[18]} {cpu/pc_WB[19]} {cpu/pc_WB[20]} {cpu/pc_WB[21]} {cpu/pc_WB[22]} {cpu/pc_WB[23]} {cpu/pc_WB[24]} {cpu/pc_WB[25]} {cpu/pc_WB[26]} {cpu/pc_WB[27]} {cpu/pc_WB[28]} {cpu/pc_WB[29]} {cpu/pc_WB[30]} {cpu/pc_WB[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe33]
set_property port_width 32 [get_debug_ports u_ila_0/probe33]
connect_debug_port u_ila_0/probe33 [get_nets [list {cpu/pc_IF[0]} {cpu/pc_IF[1]} {cpu/pc_IF[2]} {cpu/pc_IF[3]} {cpu/pc_IF[4]} {cpu/pc_IF[5]} {cpu/pc_IF[6]} {cpu/pc_IF[7]} {cpu/pc_IF[8]} {cpu/pc_IF[9]} {cpu/pc_IF[10]} {cpu/pc_IF[11]} {cpu/pc_IF[12]} {cpu/pc_IF[13]} {cpu/pc_IF[14]} {cpu/pc_IF[15]} {cpu/pc_IF[16]} {cpu/pc_IF[17]} {cpu/pc_IF[18]} {cpu/pc_IF[19]} {cpu/pc_IF[20]} {cpu/pc_IF[21]} {cpu/pc_IF[22]} {cpu/pc_IF[23]} {cpu/pc_IF[24]} {cpu/pc_IF[25]} {cpu/pc_IF[26]} {cpu/pc_IF[27]} {cpu/pc_IF[28]} {cpu/pc_IF[29]} {cpu/pc_IF[30]} {cpu/pc_IF[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe34]
set_property port_width 1 [get_debug_ports u_ila_0/probe34]
connect_debug_port u_ila_0/probe34 [get_nets [list cpu/data_sram_addr_ok]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe35]
set_property port_width 1 [get_debug_ports u_ila_0/probe35]
connect_debug_port u_ila_0/probe35 [get_nets [list cpu/data_sram_data_ok]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe36]
set_property port_width 1 [get_debug_ports u_ila_0/probe36]
connect_debug_port u_ila_0/probe36 [get_nets [list cpu/data_sram_req]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe37]
set_property port_width 1 [get_debug_ports u_ila_0/probe37]
connect_debug_port u_ila_0/probe37 [get_nets [list cpu/data_sram_wr]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe38]
set_property port_width 1 [get_debug_ports u_ila_0/probe38]
connect_debug_port u_ila_0/probe38 [get_nets [list cpu/div_ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe39]
set_property port_width 1 [get_debug_ports u_ila_0/probe39]
connect_debug_port u_ila_0/probe39 [get_nets [list cpu/div_start]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe40]
set_property port_width 1 [get_debug_ports u_ila_0/probe40]
connect_debug_port u_ila_0/probe40 [get_nets [list cpu/EX_ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe41]
set_property port_width 1 [get_debug_ports u_ila_0/probe41]
connect_debug_port u_ila_0/probe41 [get_nets [list cpu/EX_valid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe42]
set_property port_width 1 [get_debug_ports u_ila_0/probe42]
connect_debug_port u_ila_0/probe42 [get_nets [list cpu/EX_working]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe43]
set_property port_width 1 [get_debug_ports u_ila_0/probe43]
connect_debug_port u_ila_0/probe43 [get_nets [list cpu/hold]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe44]
set_property port_width 1 [get_debug_ports u_ila_0/probe44]
connect_debug_port u_ila_0/probe44 [get_nets [list cpu/ID_ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe45]
set_property port_width 1 [get_debug_ports u_ila_0/probe45]
connect_debug_port u_ila_0/probe45 [get_nets [list cpu/ID_valid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe46]
set_property port_width 1 [get_debug_ports u_ila_0/probe46]
connect_debug_port u_ila_0/probe46 [get_nets [list cpu/ID_working]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe47]
set_property port_width 1 [get_debug_ports u_ila_0/probe47]
connect_debug_port u_ila_0/probe47 [get_nets [list cpu/IF_ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe48]
set_property port_width 1 [get_debug_ports u_ila_0/probe48]
connect_debug_port u_ila_0/probe48 [get_nets [list cpu/IF_valid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe49]
set_property port_width 1 [get_debug_ports u_ila_0/probe49]
connect_debug_port u_ila_0/probe49 [get_nets [list cpu/inst_div_w]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe50]
set_property port_width 1 [get_debug_ports u_ila_0/probe50]
connect_debug_port u_ila_0/probe50 [get_nets [list cpu/inst_div_wu]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe51]
set_property port_width 1 [get_debug_ports u_ila_0/probe51]
connect_debug_port u_ila_0/probe51 [get_nets [list cpu/inst_mod_w]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe52]
set_property port_width 1 [get_debug_ports u_ila_0/probe52]
connect_debug_port u_ila_0/probe52 [get_nets [list cpu/inst_mod_wu]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe53]
set_property port_width 1 [get_debug_ports u_ila_0/probe53]
connect_debug_port u_ila_0/probe53 [get_nets [list cpu/inst_sram_addr_ok]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe54]
set_property port_width 1 [get_debug_ports u_ila_0/probe54]
connect_debug_port u_ila_0/probe54 [get_nets [list cpu/inst_sram_data_ok]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe55]
set_property port_width 1 [get_debug_ports u_ila_0/probe55]
connect_debug_port u_ila_0/probe55 [get_nets [list cpu/inst_sram_req]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe56]
set_property port_width 1 [get_debug_ports u_ila_0/probe56]
connect_debug_port u_ila_0/probe56 [get_nets [list cpu/inst_sram_wr]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe57]
set_property port_width 1 [get_debug_ports u_ila_0/probe57]
connect_debug_port u_ila_0/probe57 [get_nets [list cpu/MEM_ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe58]
set_property port_width 1 [get_debug_ports u_ila_0/probe58]
connect_debug_port u_ila_0/probe58 [get_nets [list cpu/MEM_valid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe59]
set_property port_width 1 [get_debug_ports u_ila_0/probe59]
connect_debug_port u_ila_0/probe59 [get_nets [list cpu/MEM_working]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe60]
set_property port_width 1 [get_debug_ports u_ila_0/probe60]
connect_debug_port u_ila_0/probe60 [get_nets [list cpu/resetn]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe61]
set_property port_width 1 [get_debug_ports u_ila_0/probe61]
connect_debug_port u_ila_0/probe61 [get_nets [list cpu/WB_ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe62]
set_property port_width 1 [get_debug_ports u_ila_0/probe62]
connect_debug_port u_ila_0/probe62 [get_nets [list cpu/WB_valid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe63]
set_property port_width 1 [get_debug_ports u_ila_0/probe63]
connect_debug_port u_ila_0/probe63 [get_nets [list cpu/WB_working]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets cpu_clk]
