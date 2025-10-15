set_load 1.000 [all_outputs]
set_switching_activity -default_toggle_rate 0.500
set_switching_activity -default_static_probability 0.100
create_clock -period 10.000 -name clk -waveform {0.000 5.000} -add

set_load 1.500 [all_outputs]

set_load 1.000 [all_outputs]
set_property LOAD 1 [get_ports {Sum[0]}]
set_property LOAD 1 [get_ports {Sum[10]}]
set_property LOAD 1 [get_ports {Sum[1]}]
set_property LOAD 1 [get_ports {Sum[2]}]
set_property LOAD 1 [get_ports {Sum[3]}]
set_property LOAD 1 [get_ports {Sum[4]}]
set_property LOAD 1 [get_ports {Sum[5]}]
set_property LOAD 1 [get_ports {Sum[6]}]
set_property LOAD 1 [get_ports {Sum[7]}]
set_property LOAD 1 [get_ports {Sum[8]}]
set_property LOAD 1 [get_ports {Sum[9]}]
