
######################################## WAllace tree ####################
create_clock -name clk -period 7.69 [get_ports PAD_CLK]

#input delay

set_input_delay -max 0.5 -clock clk [get_ports PAD_RST]
set_input_delay -min 0.1 -clock clk [get_ports PAD_RST]
set_input_delay -max 0.5 -clock clk [get_ports PAD_SERIAL_IN]
set_input_delay -min 0.1 -clock clk [get_ports PAD_SERIAL_IN]

set_input_delay -max 0.5 -clock clk [get_ports PAD_START_DONE]
set_input_delay -min 0.1 -clock clk [get_ports PAD_START_DONE]

set_output_delay -max 0.5 -clock clk [get_ports PAD_SERIAL_OUT]
set_output_delay -min 0.1 -clock clk [get_ports PAD_SERIAL_OUT]



