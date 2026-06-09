module NeuralNet_test;

logic clk;
logic rst, Learn, Classify;
logic [31:0] InData;
logic [2:0] [7:0] InputImage[2:0];
logic [7:0] result;

NeuralNet NN_U1(.*);

always begin
 #5 clk = ~clk;
end

initial begin
// Add the code you use for NeuralNetCont_test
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
//#220 $finish;
end

initial
begin
repeat(1) @(negedge clk);
//Input the filter values in the correct order
InData = 32'hff0101ff ; //WB of X
@(negedge clk);
InData = 32'h01ffff01 ; //WB of 0
@(negedge clk);
// Add 2 more WB weights
InData = 32'hff0101ff ; // WB of "/"
@(negedge clk);
InData = 32'hffffffff ; // WB of "\"
@(negedge clk);
// and 4 more WA weight values
InData = 32'h01ffff01 ; // WA of X
@(negedge clk);
InData = 32'hff0101ff ; // WA of 0
@(negedge clk);
InData = 32'hffffffff ; // WA of "/"
@(negedge clk);
InData = 32'h01ffff01 ; // WA of "\"
//the rest of the code
@(negedge clk);
InData = 32'h01ffff01 ; //right filter looks for \ (H0) for conv
@(negedge clk);
InData = 32'hff0101ff ;  //left filter looks for / (H1) for conv
end

initial begin
// We need 11 cycles because the very first clk fall is not counted.
repeat(11) @(negedge clk); 
// X
InputImage[2] = {8'h01,8'hff,8'h01} ;
InputImage[1] = {8'hff,8'h01,8'hff} ;
InputImage[0] = {8'h01,8'hff,8'h01} ;
InData = {InputImage[2][2],InputImage[2][1],InputImage[1][2],InputImage[1][1]};
@(negedge clk);
InData = {InputImage[2][1],InputImage[2][0],InputImage[1][1],InputImage[1][0]};
@(negedge clk); 
InData = {InputImage[1][2],InputImage[1][1],InputImage[0][2],InputImage[0][1]};
@(negedge clk); 
InData = {InputImage[1][1],InputImage[1][0],InputImage[0][1],InputImage[0][0]};
@(negedge clk); 
// O
InputImage[2] = {8'hff,8'h01,8'hff} ;
InputImage[1] = {8'h01,8'hff,8'h01} ;
InputImage[0] = {8'hff,8'h01,8'hff} ;
InData = {InputImage[2][2],InputImage[2][1],InputImage[1][2],InputImage[1][1]};
@(negedge clk);
InData = {InputImage[2][1],InputImage[2][0],InputImage[1][1],InputImage[1][0]};
@(negedge clk);
InData = {InputImage[1][2],InputImage[1][1],InputImage[0][2],InputImage[0][1]};
@(negedge clk);
InData = {InputImage[1][1],InputImage[1][0],InputImage[0][1],InputImage[0][0]};
@(negedge clk);
// Complete for remaining two InputImage!
// "\"
InputImage[2] = {8'h01,8'hff,8'hff} ;
InputImage[1] = {8'hff,8'h01,8'hff} ;
InputImage[0] = {8'hff,8'hff,8'h01} ;
InData = {InputImage[2][2],InputImage[2][1],InputImage[1][2],InputImage[1][1]};
@(negedge clk);
InData = {InputImage[2][1],InputImage[2][0],InputImage[1][1],InputImage[1][0]};
@(negedge clk);
InData = {InputImage[1][2],InputImage[1][1],InputImage[0][2],InputImage[0][1]};
@(negedge clk);
InData = {InputImage[1][1],InputImage[1][0],InputImage[0][1],InputImage[0][0]};
@(negedge clk); 
// "/"
InputImage[2] = {8'hff,8'hff,8'h01} ;
InputImage[1] = {8'hff,8'h01,8'hff} ;
InputImage[0] = {8'h01,8'hff,8'hff} ;
InData = {InputImage[2][2],InputImage[2][1],InputImage[1][2],InputImage[1][1]};
@(negedge clk);
InData = {InputImage[2][1],InputImage[2][0],InputImage[1][1],InputImage[1][0]};
@(negedge clk);
InData = {InputImage[1][2],InputImage[1][1],InputImage[0][2],InputImage[0][1]};
@(negedge clk);
InData = {InputImage[1][1],InputImage[1][0],InputImage[0][1],InputImage[0][0]};
@(negedge clk);
repeat(12) @(negedge clk);
$finish;
end

endmodule
