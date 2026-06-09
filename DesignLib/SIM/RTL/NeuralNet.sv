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

CNeuron CN0(.clk(clk), .LoadWeights(LoadWeights), .H(H0), .InData(InData), .ConvResult(ConvResult0));
CNeuron CN1(.clk(clk), .LoadWeights(LoadWeights), .H(H1), .InData(InData), .ConvResult(ConvResult1));

Pooling P0(.clk(clk), .En(En), .ConvResult(ConvResult0), .PooledPixels(PooledPixelsA));
Pooling P1(.clk(clk), .En(En), .ConvResult(ConvResult1), .PooledPixels(PooledPixelsB));

FCNeuron FCN(.clk(clk), .PooledPixelsA(PooledPixelsA), .PooledPixelsB(PooledPixelsB), .WA(WA), .WB(WB), .result(result));

endmodule
