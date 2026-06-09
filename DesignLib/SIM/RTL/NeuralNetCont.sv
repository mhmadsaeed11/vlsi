module NeuralNetCont (     
	input clk, rst, Learn, Classify,     
	output logic En, LoadWeights, RotateWeights
); 

typedef enum bit[2:0] {IdleST = 3'b000, LearnST = 3'b001, ClassifyST = 'b010} STATE; 
STATE CUR_ST; 
STATE NEXT_ST; 
logic [2:0] CNT_IN, CNT_OUT;

always_ff @(posedge clk or posedge rst)   
begin    
	if (rst == 1) begin 
           CUR_ST <= IdleST;    
	   CNT_OUT <= 3'b000;    
           RotateWeights  <= 1'b0;
	end
	else begin        
	    CUR_ST <= NEXT_ST;   
	    CNT_OUT <= CNT_IN;    
            if (CNT_OUT == 3'b100)
               RotateWeights  <= 1'b1;
	end  
end  

always_comb   
begin     
//default values
    En  = 1'b0;
    LoadWeights  = 1'b0;
    CNT_IN = 3'b000;
    NEXT_ST = IdleST;


    case(CUR_ST)       	
	 IdleST:             
	 begin              
           if (Learn == 1'b1)
           begin
             NEXT_ST = LearnST;
             LoadWeights  = 1'b1;
           end
	 end     

	 LearnST:          
	 begin
//Complete the lines below
         LoadWeights  = 1'b1;
         NEXT_ST =IdleST; 
         if (Learn == 1'b1)
            NEXT_ST = LearnST;
         else
            if (Classify == 1'b1)
            begin
               NEXT_ST = ClassifyST;
               LoadWeights  = 1'b0;
            end
	 end

	 ClassifyST:
	 begin
          NEXT_ST = ClassifyST;
          CNT_IN = CNT_OUT + 3'b001;
          if (CNT_OUT[1:0] == 2'b00)
             En  = 1'b1;
	 end
	endcase
end

 
endmodule
