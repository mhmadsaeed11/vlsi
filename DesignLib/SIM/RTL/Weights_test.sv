module Weights_test;

logic clk, rst, LoadWeights, RotateWeights;
logic  [31:0]  InData;
logic  [31:0] H1,H0;
logic  [31:0] WA,WB;

Weights I_Weights(.*);

always begin
 #5 clk = ~clk;
end

initial begin
clk = 1'b0 ;
rst = 1'b1 ;
@(negedge clk);
rst = 1'b0 ;
LoadWeights = 1'b1;
RotateWeights = 1'b0;
repeat(10) @(negedge clk);
LoadWeights = 1'b0;
RotateWeights = 1'b1;
#100 $finish;
end

initial
begin
@(negedge clk);
InData = 32'hff0101ff ;
@(negedge clk);
InData = 32'h01ffff01 ; 
@(negedge clk);
InData = 32'hff0101ff ; 
@(negedge clk);
InData = 32'hffffffff ; 
@(negedge clk);
InData = 32'h01ffff01 ; 
@(negedge clk);
InData = 32'hff0101ff ; 
@(negedge clk);
InData = 32'hffffffff ; 
@(negedge clk);
InData = 32'h01ffff01 ; 
@(negedge clk);
InData = 32'h01ffff01 ; 
@(negedge clk);
InData = 32'hff0101ff ; 
 
//Set 9 additional values of InData, each at a new negedge
end

endmodule
