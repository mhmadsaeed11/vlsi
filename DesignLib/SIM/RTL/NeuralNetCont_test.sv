module NeuralNetCont_test;

logic clk;
logic rst, Learn, Classify;
logic En, LoadWeights, RotateWeights;


NeuralNetCont NNC_U1(.*);

initial begin
clk = 1'b0;
rst=1'b1;
Classify=1'b0;
Learn=1'b0;
@(negedge clk);
rst=1'b0;
Learn=1'b1;
repeat (10) @(negedge clk);
Learn=1'b0;
Classify=1'b1;
#200 $finish;
end

always begin
 #5 clk = ~clk;
end


endmodule
