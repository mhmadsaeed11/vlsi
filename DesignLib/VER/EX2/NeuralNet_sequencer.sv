class NeuralNet_transaction extends uvm_sequence_item;
	
	logic [71:0] InputImage;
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
		NeuralNet_transaction ml_pkt_odd;
        integer i;
        i = 0;
		`uvm_info("", "Randomize Try0", UVM_MEDIUM)
		ml_pkt_odd = NeuralNet_transaction::type_id::create(.name("ml_pkt_odd"), .contxt(get_full_name()));
		repeat(32) begin
		start_item(ml_pkt_odd);
          ml_pkt_odd.InputImage = i+1;
          i = i + 2 ;
          $display ("ml_pkt_odd.sequencer.InputImage =%h", ml_pkt_odd.InputImage);
		finish_item(ml_pkt_odd);
		end
	endtask: body 
endclass: NeuralNet_sequence

typedef uvm_sequencer#(NeuralNet_transaction) NeuralNet_sequencer;
