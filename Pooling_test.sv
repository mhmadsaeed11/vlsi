module Pooling_test;
    logic        clk, En;
    logic [7:0]  ConvResult;
    logic [3:0][7:0] PooledPixels;

    Pooling I_Pooling(.*);

    // clock init
    initial begin
        clk = 1'b0;
    end

    // drive ConvResult with example values
    initial begin
        // code that sets ConvResult. For example:
        ConvResult = 8'h31;
        @(negedge clk); ConvResult = 8'h42;
        @(negedge clk); ConvResult = 8'h32;
        @(negedge clk); ConvResult = 8'h07;
        @(negedge clk); ConvResult = 8'h73;
        @(negedge clk); ConvResult = 8'h90;
        @(negedge clk); ConvResult = 8'h62;
        @(negedge clk); ConvResult = 8'h84;

        #80 $finish;
    end

    // control En signal
    initial begin
        // Enable
        En = 1'b0;
        repeat (4) @(negedge clk);
        En = 1'b1;
        @(negedge clk);
        En = 1'b0;

        repeat (4) @(negedge clk);
        En = 1'b1;
        @(negedge clk);
        En = 1'b0;
    end

    // clock generator
    always begin
        #5 clk = ~clk;
    end

endmodule
