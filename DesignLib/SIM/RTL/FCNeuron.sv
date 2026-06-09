module FCNeuron ( input clk,
    input [31:0] PooledPixelsA, 
    input [31:0] PooledPixelsB,
    input [31:0] WA,WB,
    output logic [7:0] result);
 
    logic [7:0] sum;
    integer i;

    always_comb 
     begin
     // Add code to compute the sum
	 sum= PooledPixelsA[7:0]   * WA[7:0] +
		  PooledPixelsA[15:8]  * WA[15:8] +
		  PooledPixelsA[23:16] * WA[23:16] +
		  PooledPixelsA[31:24] * WA[31:24] +
		  PooledPixelsB[7:0]   * WB[7:0] +
		  PooledPixelsB[15:8]  * WB[15:8]+
		  PooledPixelsB[23:16] * WB[23:16]+
		  PooledPixelsB[31:24] * WB[31:24];
     end
	
    always_ff @(posedge clk)
     begin
       result <= sum;
     end
endmodule
