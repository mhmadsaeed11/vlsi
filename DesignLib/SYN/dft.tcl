
current_design NeuralNet
set_dft_signal -view existing_dft -type ScanClock -port clk -timing [list 45 55]
create_test_protocol -infer_asynch
insert_dft


