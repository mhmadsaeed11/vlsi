//`include "/users/goel/synopsys78/uvm/Expt/Ver_MLExpt/src/NeuralNet_pkg.sv"
//module NeuralNet_tb_uvm;
module NeuralNet_tb_top;
	import uvm_pkg::*;
	logic [71:0] InputImage; //For Ref
	//Interface declaration
	NeuralNet_if vif();
	NeuralNet_Ref_if vrefif();

	//Connects the Interface to the DUT
	//NeuralNet dut(vif.clk, vif.rst, vif.Learn, vif.Classify, vif.InData, vif.result);
	NeuralNet dut(.clk(vif.clk), .rst(vif.rst), .Learn(vif.Learn), .Classify(vif.Classify), .InData(vif.InData), .result(vif.result));
	
	//NeuralNet_Ref Ref(vrefif.clk,vrefif.rst,vrefif.InputImage,vrefif.result);
	NeuralNet_Ref Ref(.clk(vrefif.clk),.rst(vrefif.rst),.InputImage(vrefif.InputImage),.result(vrefif.result));

	initial begin
		//Registers the Interface in the configuration block so that other blocks can use it
		uvm_resource_db#(virtual NeuralNet_if)::set (.scope("ifs"), .name("NeuralNet_if"), .val(vif));
		uvm_resource_db#(virtual NeuralNet_Ref_if)::set (.scope("ifs"), .name("NeuralNet_Ref_if"), .val(vrefif));
		//Executes the test
		run_test("NeuralNet_test");
	end
	
 /*initial
        begin
          vif.rst = 1'b1;
          vif.Classify = 1'b0;
          vif.Learn = 1'b0;
          repeat(2) @(negedge vif.clk);
          vif.Learn = 1'b1;
          vif.rst = 1'b0;
          repeat(10) @(negedge vif.clk);
          vif.Classify = 1'b1;
          vif.Learn = 1'b0;
        end*/

    initial
        begin
        repeat(2) @(negedge vif.clk);
        vif.InData = 32'hff0101ff ; //WB of X
        @(negedge vif.clk);
        vif.InData = 32'h01ffff01 ; //WB of 0
        @(negedge vif.clk);
        vif.InData = 32'hff0101ff ; //WB of /
        @(negedge vif.clk);
        vif.InData = 32'hffffffff ; //WB of \ @(negedge vif.clk);
        @(negedge vif.clk);
        vif.InData = 32'h01ffff01 ; //WA of X
        @(negedge vif.clk);
        vif.InData = 32'hff0101ff ; //WA of 0
        @(negedge vif.clk);
        vif.InData = 32'hffffffff ; //WA of /
        @(negedge vif.clk);
        vif.InData = 32'h01ffff01 ; //WA of \
        @(negedge vif.clk);
        vif.InData = 32'h01ffff01 ; //right filter looks for \
        @(negedge vif.clk);
        vif.InData = 32'hff0101ff ;  //left filter looks for /
		#1500 $finish;
    end

	
	//Variable initialization
	initial
		vif.clk <= 1'b0;
	//Clock generation
	always
		#5 vif.clk = ~vif.clk;
	initial
		vrefif.clk <= 1'b0;
	//Clock generation
	always
		#5 vrefif.clk = ~vrefif.clk;
endmodule
