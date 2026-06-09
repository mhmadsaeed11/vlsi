read_file -format sverilog {../../SIM/RTL/CNeuron.sv ../../SIM/RTL/FCNeuron.sv ../../SIM/RTL/NeuralNetCont.sv ../../SIM/RTL/Pooling.sv ../../SIM/RTL/Weights.sv ../../SIM/RTL/NeuralNet.sv}
current_design NeuralNet
change_selection [get_ports clk]
create_clock -name "clk" -period 5 -waveform { 0 2.5  }  { clk  }
compile -exact_map
