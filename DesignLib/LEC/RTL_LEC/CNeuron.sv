module CNeuron ( input clk, LoadWeights,
    input [31:0] H0, H1,
    input [31:0] InData, 
	output logic [7:0] ConvResult0, ConvResult1);
 
    logic [3:0] [7:0] pixels;
    logic [7:0] sum0,sum1;
    integer i,j;
    
	always_ff @(posedge clk)
     begin
       if (LoadWeights  == 1'b0)
         for (i=0; i<4; i=i+1) begin
             pixels[i] <= InData[(i*8)+7 -: 8];
         end
     end
      
    always_comb 
     begin
       sum0 = pixels[0] * H0[7:0] ;
       for (j=1; j<4; j=j+1) begin
           sum0 = sum0 + pixels[j] * H0[(j*8)+7 -: 8];
       end
     end
      
    always_comb 
     begin
       sum1 = pixels[0] * H1[7:0] ;
       for (j=1; j<4; j=j+1) begin
           sum1 = sum1 + pixels[j] * H1[(j*8)+7 -: 8];
       end
     end

	 assign	ConvResult0 = sum0;
	 assign	ConvResult1 = sum1;
endmodule
