read_file -format sverilog {../SIM/RTL/CNeuron.sv ../SIM/RTL/FCNeuron.sv ../SIM/RTL/NeuralNetCont.sv ../SIM/RTL/Pooling.sv ../SIM/RTL/Weights.sv ../SIM/RTL/NeuralNet.sv}
current_design NeuralNet
change_selection [get_ports clk]
create_clock -name "clk" -period 5 -waveform { 0 2.5  }  { clk  }
set compile_seqmap_propagate_constants  false
set compile_seqmap_propa-gate_high_effort false
compile -exact_map
write -hierarchy -format verilog -output NeuralNet_syn.v

