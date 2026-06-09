module NeuralNet ( input clk, 
			 input rst, Learn, Classify, 
			 input [31:0] InData, 
			 output logic [7:0] result); 
logic [7:0] ConvResult0; 
logic [7:0] ConvResult1; 
logic [3:0] [7:0] PooledPixelsA; 
logic [3:0] [7:0] PooledPixelsB; 
logic [31:0] H0;
logic [31:0] H1;
logic [31:0] WA;
logic [31:0] WB;
logic En,LoadWeights,RotateWeights;

//instantiation of NeuralNetCont
NeuralNetCont NNC_U1(.*);

Weights WTS(.clk(clk), .rst(rst), .LoadWeights(LoadWeights),.RotateWeights(RotateWeights), .InData(InData), .H0(H0), .H1(H1), .WA(WA), .WB(WB));

CNeuron CN(.clk(clk), .LoadWeights(LoadWeights), .H0(H0), .H1(H1), .InData(InData), .ConvResult0(ConvResult0), .ConvResult1(ConvResult1));

Pooling P0(.clk(clk), .rst(rst), .En(En), .ConvResult(ConvResult0), .PooledPixels(PooledPixelsA)); 
Pooling P1(.clk(clk), .rst(rst), .En(En), .ConvResult(ConvResult1), .PooledPixels(PooledPixelsB)); 

FCNeuron FCN (.clk(clk), .rst(rst), .PooledPixelsA(PooledPixelsA), .PooledPixelsB(PooledPixelsB), .WA(WA), .WB(WB), .result(result));

endmodule
