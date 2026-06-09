module Pooling_test;

logic clk,En;
logic [7:0] ConvResult;
logic [3:0][7:0] PooledPixels;

Pooling I_Pooling(.*);

initial begin
clk = 1'b0 ;
end


initial begin 
//Code that sets ConvResult
ConvResult = 8'h31;
@(negedge clk);
ConvResult = 8'h84;
// Add code for next 6 values of ConvResult
@(negedge clk);
ConvResult = 8'h62;
@(negedge clk);
ConvResult = 8'h90;
@(negedge clk);
ConvResult = 8'h73;
@(negedge clk);
ConvResult = 8'h07;
@(negedge clk);
ConvResult = 8'h38;
#80 $finish; 
end

initial begin
//Enable
En = 1'b0;
repeat(4) @(negedge clk);
En = 1'b1;
@(negedge clk);
En = 1'b0;
// Add code that makes En=1 every 4 clock cycles and the returns
// to 0 as above.
// Do this for the next 8 clock cycles
repeat(3) @(negedge clk);
En = 1'b1;
//0-4 clk
@(negedge clk);
En = 1'b0;
repeat(3) @(negedge clk);
En = 1'b1;
//4-8 clk
@(negedge clk);
En = 1'b0;
//end with 0

end

always begin 
#5 clk = ~clk; 
end


endmodule
