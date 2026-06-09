module Weights_test;
    logic        clk, rst, LoadWeights, RotateWeights;
    logic [31:0] InData;
    logic [31:0] H1, H0;
    logic [31:0] WA, WB;

    Weights I_Weights(.*);

    always begin
        #5 clk = ~clk;
    end

    initial begin
        clk = 1'b0;
        // Set the rst value
        rst = 1'b1;

        @(negedge clk);
        // Set values of : rst, LoadWeights, RotateWeights
        rst          = 1'b0;
        LoadWeights  = 1'b1;
        RotateWeights = 1'b0;

        repeat (10) @(negedge clk);

        // Set new values of: LoadWeights, RotateWeights
        rst          = 1'b0;
        LoadWeights  = 1'b0;
        RotateWeights = 1'b0;

        #100 $finish;
    end

    initial begin
        @(negedge clk);
        InData = 32'h00000001;
        @(negedge clk);
        InData = 32'h00000002;
        @(negedge clk);
        InData = 32'h00000003;
        @(negedge clk);
        InData = 32'h00000004;
        @(negedge clk);
        InData = 32'h00000005;
        @(negedge clk);
        InData = 32'h00000006;
        @(negedge clk);
        InData = 32'h00000007;
        @(negedge clk);
        InData = 32'h00000008;
        @(negedge clk);
        InData = 32'h00000009;
        @(negedge clk);
        InData = 32'h0000000A;  // Hexa for 10
        // Set 9 additional values of InData, each at a new negedge
    end

endmodule
