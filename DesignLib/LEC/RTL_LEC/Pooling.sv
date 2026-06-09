module Pooling ( input clk, rst, En,
    input [7:0]  ConvResult, 
	output logic [3:0][7:0] PooledPixels);
 
    integer i;
    logic [3:0] [7:0] convolution;
    //logic [3:0] [7:0] PooledReg;
    logic PooledReg [3:0];

	//always_ff @(posedge clk)
    always_ff @(posedge clk or posedge rst)
    begin
      if (rst == 1'b1)
        begin
             convolution[0]   <= 8'b0 ;
             convolution[1]   <= 8'b0 ;
             convolution[2]   <= 8'b0 ;
             convolution[3]   <= 8'b0 ;
        end
      else
		begin
               convolution[0]   <= ConvResult ;
			   convolution[1]   <= convolution[0] ;
               convolution[2]   <= convolution[1] ;
               convolution[3]   <= convolution[2] ;
        end
     end

//	always_ff @(posedge clk)
    always_ff @(posedge clk or posedge rst)
    begin
      if (rst == 1'b1)
        begin
             PooledReg[0]   <= 1'b0 ;
             PooledReg[1]   <= 1'b0 ;
             PooledReg[2]   <= 1'b0 ;
             PooledReg[3]   <= 1'b0 ;
        end
      else

		begin
          if (En == 1'b1)
          begin
            for (i=0; i<4; i=i+1)
              begin
			    PooledReg[i]   <= ($signed(convolution[i]) > 2) ? 1'b1 : 1'b0;
              end
          end
		end
     end

       always_comb
        begin
          begin
            for (i=0; i<4; i=i+1)
              begin
                            PooledPixels[i]   = (PooledReg[i] == 1'b1) ? 8'b1 : 8'hff ;
              end
          end
        end

endmodule
