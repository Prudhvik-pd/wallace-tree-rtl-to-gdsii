# Wallace Tree - CIO150 - Run 5. Dimensions in microns.
# Die 707.28 x 748.16. Pad depth 250, width 65, pitch 80.
# Bottom and top start at x = 281.12. Left and right start at y = 261.58.
# Existing signal and clock instances are in the netlist.

# Corners
create_inst -base_cell pfrelr -name CORNER_BL -location {0 0} -orient r270 -place_status fixed
create_inst -base_cell pfrelr -name CORNER_BR -location {457.28 0} -orient r0 -place_status fixed
create_inst -base_cell pfrelr -name CORNER_TR -location {457.28 498.16} -orient r90 -place_status fixed
create_inst -base_cell pfrelr -name CORNER_TL -location {0 498.16} -orient r180 -place_status fixed

# Bottom - PAD_serial_in, PAD_start_done
create_inst -base_cell pfeed30000 -name FILL_B_1 -location {250 0} -orient r0 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_B_2 -location {280 0} -orient r0 -place_status fixed
create_inst -base_cell pfeed00120 -name FILL_B_3 -location {281 0} -orient r0 -place_status fixed

set_db [get_db insts PAD_serial_in] .orient r0
set_db [get_db insts PAD_serial_in] .location {281.12 0}
set_db [get_db insts PAD_serial_in] .place_status fixed

create_inst -base_cell pfeed10000 -name FILL_B_4 -location {346.12 0} -orient r0 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_B_5 -location {356.12 0} -orient r0 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_B_6 -location {358.12 0} -orient r0 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_B_7 -location {360.12 0} -orient r0 -place_status fixed

set_db [get_db insts PAD_start_done] .orient r0
set_db [get_db insts PAD_start_done] .location {361.12 0}
set_db [get_db insts PAD_start_done] .place_status fixed

create_inst -base_cell pfeed30000 -name FILL_B_8 -location {426.12 0} -orient r0 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_B_9 -location {456.12 0} -orient r0 -place_status fixed
create_inst -base_cell pfeed00120 -name FILL_B_10 -location {457.12 0} -orient r0 -place_status fixed
create_inst -base_cell pfeed00040 -name FILL_B_11 -location {457.24 0} -orient r0 -place_status fixed

# Right - PAD_VSS0, PAD_serial_out, PAD_VDD0
create_inst -base_cell pfeed10000 -name FILL_R_1 -location {457.28 250} -orient r90 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_R_2 -location {457.28 260} -orient r90 -place_status fixed
create_inst -base_cell pfeed00540 -name FILL_R_3 -location {457.28 261} -orient r90 -place_status fixed
create_inst -base_cell pfeed00040 -name FILL_R_4 -location {457.28 261.54} -orient r90 -place_status fixed

create_inst -base_cell pv0a -name PAD_VSS0 -location {457.28 261.58} -orient r90 -place_status fixed

create_inst -base_cell pfeed10000 -name FILL_R_5 -location {457.28 326.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_R_6 -location {457.28 336.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_R_7 -location {457.28 338.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_R_8 -location {457.28 340.58} -orient r90 -place_status fixed

set_db [get_db insts PAD_serial_out] .orient r90
set_db [get_db insts PAD_serial_out] .location {457.28 341.58}
set_db [get_db insts PAD_serial_out] .place_status fixed

create_inst -base_cell pfeed10000 -name FILL_R_9 -location {457.28 406.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_R_10 -location {457.28 416.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_R_11 -location {457.28 418.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_R_12 -location {457.28 420.58} -orient r90 -place_status fixed

create_inst -base_cell pvda -name PAD_VDD0 -location {457.28 421.58} -orient r90 -place_status fixed

create_inst -base_cell pfeed10000 -name FILL_R_13 -location {457.28 486.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_R_14 -location {457.28 496.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed00540 -name FILL_R_15 -location {457.28 497.58} -orient r90 -place_status fixed
create_inst -base_cell pfeed00040 -name FILL_R_16 -location {457.28 498.12} -orient r90 -place_status fixed

# Top - PAD_VDD, PAD_VSS
create_inst -base_cell pfeed30000 -name FILL_T_1 -location {250 498.16} -orient r180 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_T_2 -location {280 498.16} -orient r180 -place_status fixed
create_inst -base_cell pfeed00120 -name FILL_T_3 -location {281 498.16} -orient r180 -place_status fixed

create_inst -base_cell pvdi -name PAD_VDD -location {281.12 498.16} -orient r180 -place_status fixed

create_inst -base_cell pfeed10000 -name FILL_T_4 -location {346.12 498.16} -orient r180 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_T_5 -location {356.12 498.16} -orient r180 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_T_6 -location {358.12 498.16} -orient r180 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_T_7 -location {360.12 498.16} -orient r180 -place_status fixed

create_inst -base_cell pv0i -name PAD_VSS -location {361.12 498.16} -orient r180 -place_status fixed

create_inst -base_cell pfeed30000 -name FILL_T_8 -location {426.12 498.16} -orient r180 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_T_9 -location {456.12 498.16} -orient r180 -place_status fixed
create_inst -base_cell pfeed00120 -name FILL_T_10 -location {457.12 498.16} -orient r180 -place_status fixed
create_inst -base_cell pfeed00040 -name FILL_T_11 -location {457.24 498.16} -orient r180 -place_status fixed

# Left - PAD_clk, CLK_buf, PAD_rst
create_inst -base_cell pfeed10000 -name FILL_L_1 -location {0 250} -orient r270 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_L_2 -location {0 260} -orient r270 -place_status fixed
create_inst -base_cell pfeed00540 -name FILL_L_3 -location {0 261} -orient r270 -place_status fixed
create_inst -base_cell pfeed00040 -name FILL_L_4 -location {0 261.54} -orient r270 -place_status fixed

set_db [get_db insts PAD_clk] .orient r270
set_db [get_db insts PAD_clk] .location {0 261.58}
set_db [get_db insts PAD_clk] .place_status fixed

create_inst -base_cell pfeed10000 -name FILL_L_5 -location {0 326.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_L_6 -location {0 336.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_L_7 -location {0 338.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_L_8 -location {0 340.58} -orient r270 -place_status fixed

set_db [get_db insts CLK_buf] .orient r270
set_db [get_db insts CLK_buf] .location {0 341.58}
set_db [get_db insts CLK_buf] .place_status fixed

create_inst -base_cell pfeed10000 -name FILL_L_9 -location {0 406.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_L_10 -location {0 416.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed02000 -name FILL_L_11 -location {0 418.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_L_12 -location {0 420.58} -orient r270 -place_status fixed

set_db [get_db insts PAD_rst] .orient r270
set_db [get_db insts PAD_rst] .location {0 421.58}
set_db [get_db insts PAD_rst] .place_status fixed

create_inst -base_cell pfeed10000 -name FILL_L_13 -location {0 486.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed01000 -name FILL_L_14 -location {0 496.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed00540 -name FILL_L_15 -location {0 497.58} -orient r270 -place_status fixed
create_inst -base_cell pfeed00040 -name FILL_L_16 -location {0 498.12} -orient r270 -place_status fixed
