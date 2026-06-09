class NeuralNet_transaction extends uvm_sequence_item;
	
	rand logic [71:0] InputImage;
	logic [7:0] result;
	
	function new(string name = "");
		super.new(name);
	endfunction: new

	`uvm_object_utils_begin(NeuralNet_transaction)
		`uvm_field_int(InputImage, UVM_ALL_ON)
	`uvm_object_utils_end
endclass: NeuralNet_transaction

class NeuralNet_sequence extends uvm_sequence#(NeuralNet_transaction);

	function new(string name = "");
		super.new(name);
	endfunction: new

	`uvm_object_utils(NeuralNet_sequence)

	task body();
		NeuralNet_transaction ml_pkt;
		`uvm_info("", "Randomize Try0", UVM_MEDIUM)
		ml_pkt = NeuralNet_transaction::type_id::create(.name("ml_pkt"), .contxt(get_full_name()));
		repeat(6) begin
	    //`uvm_info("ml_pkt_sequence", ml_pkt.sprint(), UVM_LOW);
		start_item(ml_pkt);
		   if (!ml_pkt.randomize() with { ml_pkt.InputImage inside {72'h01ff01ff01ff01ff01,72'hff01ff01ff01ff01ff,72'h01ffffff01ffffff01,72'hffff01ff01ff01ffff} ; }) `uvm_error("USER_DEFINED_FLAG", "This is a randomize error")
        $display ("ml_pkt.driver.InputImage =%h", ml_pkt.InputImage);
		finish_item(ml_pkt);
		end
	endtask: body 
endclass: NeuralNet_sequence

typedef uvm_sequencer#(NeuralNet_transaction) NeuralNet_sequencer;
