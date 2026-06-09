module CNeuron_test;
    logic        clk;
    logic        LoadWeights;
    logic [3:0][7:0] InData;
    logic [7:0]  ConvResult;
    logic [31:0] H;

    CNeuron I_CNeuron
    (
        .clk(clk),
        .LoadWeights(LoadWeights),
        .H(H),
        .InData(InData),
        .ConvResult(ConvResult)
    );

    always begin
        #5 clk = ~clk;
    end

    initial begin
        clk         = 1'b0;
        H           = 32'h05fbfb05;
        LoadWeights = 1'b0;

        InData = {8'h01, 8'hff, 8'hff, 8'h01};
        @(negedge clk); InData = {8'hff, 8'h01, 8'h01, 8'hff};
        @(negedge clk); InData = {8'h01, 8'h01, 8'h01, 8'h01};
        @(negedge clk); InData = {8'hff, 8'hff, 8'hff, 8'hff};

        @(negedge clk); H = 32'hfb0505fb;
        InData = {8'h01, 8'hff, 8'hff, 8'h01};
        @(negedge clk); InData = {8'hff, 8'h01, 8'h01, 8'hff};
        @(negedge clk); InData = {8'h01, 8'h01, 8'h01, 8'h01};
        @(negedge clk); InData = {8'hff, 8'hff, 8'hff, 8'hff};

        #20 $finish;
    end
endmodule
