/*------------------------------------------------------------------------------
 * File          : NeuralNet_Ref.sv
 * Project       : Ver_MLExpt
 * Author        : goel
 * Creation date : Feb 14, 2019
 * Description   :
 *------------------------------------------------------------------------------*/

module NeuralNet_Ref (
	input               clk,
	                    rst,
	input        [71:0] InputImage,
	output logic [7:0]  result
);
logic [3:0] state;
logic [7:0] counter;
logic [71:0] InputImage_Cur;
logic [71:0] InputImage_Cur_1;
logic [71:0] InputImage_Cur_2;

always_ff @(posedge clk or posedge rst)
begin
	if (rst == 1) begin
		state <= 4'h1;
		counter <= 4'h1;
	end
	else
	
	begin
		result <= 8'h00;

// InputImage as required by the design. It must be captured when available.
// However the design performs convolution and pooling while the ref only
// produced a result. This means that the InputImage must wait more cycles in
// the ref before we can evaluate the result. In the meantime, more InputImage
// enter the system, so we must save them all. For this we need a buffer of
// size 2 : InputImage_Cur and InputImage_Cur_1.
// InputImage_Cur_1 captures the input (InputImage) at counter = e, 12, 16 (Hexa) - new f 13 17
// InputImage_Cur captures InputImage_Cur_1 at counter = 10, 14, 18 (hexa)
      if (counter > 8'b0001011)
        casex(counter)
            8'bxxxxxx10:
                 InputImage_Cur_2 <= InputImage;
            8'bxxxxxx11:
                 InputImage_Cur_1 <= InputImage_Cur_2;
            8'bxxxxxx00:
                 InputImage_Cur <= InputImage_Cur_1;
        endcase
            
		
		case(state)
			
			4'h1:    //rst
			begin
				state <= state + 1;
				counter <= counter + 1;
			end
			
			4'h2:    //learn 10 cycles
			begin
				state <= state + 1;
				counter <= counter + 1;
                if (counter < 4'hb) 
                    state <= 4'h2;
                else
                    state <= 4'h3;
			end
			
			4'h3:    // convolution 4 cycles
			begin
				state <= state + 1;
				counter <= counter + 1;
                if (counter < 4'hf)
                    state <= 4'h3;
                else
                    state <= 4'h4;
			end

			4'h4:    //pooling
			begin
				state <= state + 1;
				counter <= counter + 1;
			end

			4'h5:
			begin
				state <= state + 1;
                counter <= counter + 1;
				case(InputImage_Cur)
					72'h01ff01ff01ff01ff01:result <= 8'h08;
					72'hff01ff01ff01ff01ff:result <= 8'hf8;
					72'hffff01ff01ff01ffff:result <= 8'h04;
					72'h01ffffff01ffffff01:result <= 8'h04;
				endcase
			end
			
			4'h6:
			begin
				state <= state + 1;
                counter <= counter + 1;
				case(InputImage_Cur)
					72'h01ff01ff01ff01ff01:result <= 8'hf8;
					72'hff01ff01ff01ff01ff:result <= 8'h08;
					72'hffff01ff01ff01ffff:result <= 8'hfc;
					72'h01ffffff01ffffff01:result <= 8'hfc;
				endcase
			end
			
			4'h7:
			begin
				state <= state + 1;
                counter <= counter + 1;
				case(InputImage_Cur)
					72'h01ff01ff01ff01ff01:result <= 8'h04;
					72'hff01ff01ff01ff01ff:result <= 8'hfc;
					72'hffff01ff01ff01ffff:result <= 8'h08;
					72'h01ffffff01ffffff01:result <= 8'h00;
				endcase
			end
			
			4'h8:
			begin
				state <= 4'h5;
                counter <= counter + 1;
				case(InputImage_Cur)
					72'h01ff01ff01ff01ff01:result <= 8'h04;
					72'hff01ff01ff01ff01ff:result <= 8'hfc;
					72'hffff01ff01ff01ffff:result <= 8'h00;
					72'h01ffffff01ffffff01:result <= 8'h08;
				endcase
			end
		endcase
	end
end
endmodule : NeuralNet_Ref
