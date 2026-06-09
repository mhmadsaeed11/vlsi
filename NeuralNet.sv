module NeuralNet (
    input  logic        clk,
    input  logic        rst,
    input  logic        Learn,
    input  logic        Classify,
    input  logic [31:0] InData,
    output logic [7:0]  result
);

    logic [7:0]  ConvResult0, ConvResult1;
    logic [3:0][7:0] PooledPixelsA, PooledPixelsB;
    logic [31:0] H0, H1, WA, WB;
    logic En, LoadWeights, RotateWeights;

   
    NeuralNetCont NNC_U1(.*);

    // יחידת המשקלים
    Weights WTS (
        .clk(clk),
        .rst(rst),
        .LoadWeights(LoadWeights),
        .RotateWeights(RotateWeights),
        .InData(InData),
        .H1(H1),
        .H0(H0),
        .WA(WA),
        .WB(WB)
    );

   
    CNeuron CN0 (
        .clk(clk),
        .LoadWeights(LoadWeights),
        .H(H0),
        .InData(InData),
        .ConvResult(ConvResult0)
    );

    CNeuron CN1 (
        .clk(clk),
        .LoadWeights(LoadWeights),
        .H(H1),
        .InData(InData),
        .ConvResult(ConvResult1)
    );

    // שתי יחידות Pooling
    Pooling P0 (
        .clk(clk),
        .En(En),
        .ConvResult(ConvResult0),
        .PooledPixels(PooledPixelsA)
    );

    Pooling P1 (
        .clk(clk),
        .En(En),
        .ConvResult(ConvResult1),
        .PooledPixels(PooledPixelsB)
    );

    // נוירון Fully Connected
    FCNeuron FCN (
        .clk(clk),
        .PooledPixelsA(PooledPixelsA),
        .PooledPixelsB(PooledPixelsB),
        .WA(WA),
        .WB(WB),
        .result(result)
    );

endmodule
