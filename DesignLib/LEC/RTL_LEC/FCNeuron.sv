module FCNeuron ( input clk, rst,
    input [31:0] PooledPixelsA, 
    input [31:0] PooledPixelsB,
    input [31:0] WA,WB,
	output logic [7:0] result);
 
    logic [7:0] sum;
    integer i;

    always_comb 
     begin
       sum = PooledPixelsA[31:24] * WA[31:24] + PooledPixelsA[23:16] * WA[23:16] + PooledPixelsA[15:8] * WA[15:8] + PooledPixelsA[7:0] * WA[7:0] + PooledPixelsB[31:24] * WB[31:24] + PooledPixelsB[23:16] * WB[23:16] + PooledPixelsB[15:8] * WB[15:8] + PooledPixelsB[7:0] * WB[7:0] ;
     end
	
	//always_ff @(posedge clk)
    always_ff @(posedge clk or posedge rst)
    begin
      if (rst == 1'b1)
        begin
             result   <= 8'b0 ;
        end
      else
		begin
			result <= sum;
		end
     end
endmodule
