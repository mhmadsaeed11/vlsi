module FCNeuron_test;
    logic        clk;
    logic [31:0] PooledPixelsA;
    logic [31:0] PooledPixelsB;
    logic [31:0] WA, WB;
    logic [7:0]  result;

    FCNeuron I_FCNeuron
    (
        .clk(clk),
        .PooledPixelsA(PooledPixelsA),
        .PooledPixelsB(PooledPixelsB),
        .WA(WA),
        .WB(WB),
        .result(result)
    );

    // clock init
    initial begin
        clk = 1'b0;
    end

    // clock generator
    always begin
        #5 clk = ~clk;
    end

    // drive WA / WB (weights)
    always begin
        WA[31:0] = 32'h01ffff01;
        WB[31:0] = 32'hff0101ff;
        @(negedge clk);

        WA[31:0] = 32'hff0101ff;
        WB[31:0] = 32'h01ffff01;
        @(negedge clk);

        WA[31:0] = 32'hffffffff;
        WB[31:0] = 32'hff0101ff;
        @(negedge clk);

        WA[31:0] = 32'h01ffff01;
        WB[31:0] = 32'hffffffff;
        @(negedge clk);
    end

    initial begin
        // PooledPixelsA/B values for X
        PooledPixelsA = 32'h01ffff01;
        PooledPixelsB = 32'hff0101ff;
        repeat (4) @(negedge clk);

        PooledPixelsA = 32'hff0101ff;
        PooledPixelsB = 32'h01ffff01;
        repeat (4) @(negedge clk);

        // Add PooledPixelsA/B values for /
        PooledPixelsA = 32'hffffffff;
        PooledPixelsB = 32'hff0101ff;
        repeat (4) @(negedge clk);

        // Add PooledPixelsA/B values for \
        PooledPixelsA = 32'h01ffff01;
        PooledPixelsB = 32'hffffffff;
        repeat (4) @(negedge clk);

        #20 $finish;
    end

endmodule
