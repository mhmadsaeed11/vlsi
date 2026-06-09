module Weights ( 
    input clk, rst, LoadWeights, RotateWeights,
    input [31:0]  InData, 
    output [31:0] H1,H0,
	output [31:0] WA,WB);
 
    integer i;
    logic [1:0] [31:0] H;
    logic [7:0] [31:0] W;

	always_ff @(posedge clk or posedge rst)
	begin
      if (rst == 1'b1)
        begin 
           for (i=0; i<8; i=i+1)
              W[i] <= 32'b0000;
              H[1] <= 32'b0000;
              H[0] <= 32'b0000;
        end
        else
        begin
         if (LoadWeights == 1'b1)
          begin
            H[1] <= InData; 
            H[0] <= H[1];
          end
		  if ((LoadWeights == 1'b1) || (RotateWeights == 1'b1))
           if (RotateWeights == 1'b0)
            begin
              W[7] <= H[0];
              for (i=1; i<8; i=i+1)
                W[i-1] <= W[i];
            end
         else if (RotateWeights == 1'b1) 
          begin
               W[7] <= W[4];
               W[6] <= W[7];
               W[5] <= W[6];
               W[4] <= W[5];
               W[3] <= W[0];
               W[2] <= W[3];
               W[1] <= W[2];
               W[0] <= W[1];
          end
         end
	end
     
    assign H1 = H[1];
    assign H0 = H[0];
    assign WA = W[4];
    assign WB = W[0];
endmodule
