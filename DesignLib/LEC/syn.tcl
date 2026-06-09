read_file -format sverilog {./RTL_LEC/CNeuron.sv ./RTL_LEC/FCNeuron.sv ./RTL_LEC/NeuralNetCont.sv ./RTL_LEC/Pooling.sv ./RTL_LEC/Weights.sv ./RTL_LEC/NeuralNet.sv}
current_design NeuralNet
change_selection [get_ports clk]
create_clock -name "clk" -period 10 -waveform { 0 5  }  { clk  }
set compile_seqmap_propagate_constants  false
set compile_seqmap_propa-gate_high_effort false
set_vsdc compile.vsdc
#set_clock_gating_style -sequential_cell latch -minimum_bitwidth 3
insert_clock_gating
compile_ultra
write -hierarchy -format verilog -output ./NeuralNet_syn_lec.v


