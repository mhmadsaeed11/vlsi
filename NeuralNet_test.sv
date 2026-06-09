module NeuralNet_test;
    logic clk;
    logic rst, Learn, Classify;
    logic [31:0] InData;
    logic [2:0][7:0] InputImage[2:0];
    logic [7:0] result;

    NeuralNet NN_U1(.*);

    
    initial begin
        rst      = 1'b1;
        Learn    = 1'b0;
        Classify = 1'b0;
        clk      = 1'b0;

        #10;
        rst   = 1'b0;
        Learn = 1'b1;

        #100;
        Learn    = 1'b0;
        Classify = 1'b1;

        #220 $finish;
    end

    // Input the filter values in the correct order
    initial begin
        repeat (1) @(negedge clk);
        InData = 32'hff0101ff;   // WB of X
        @(negedge clk);
        InData = 32'h01ffff01;   // WB of 0
        @(negedge clk);
        InData = 32'hff0101ff;   // WB of /
        @(negedge clk);
        InData = 32'hffffffff;   // WB of "\"
        @(negedge clk);
        InData = 32'h01ffff01;   // WA of X
        @(negedge clk);
        InData = 32'hff0101ff;   // WA of 0
        @(negedge clk);
        InData = 32'hffffffff;   // WA of /
        @(negedge clk);
        InData = 32'h01ffff01;   // WA of "\"

        // Add 2 more WB weights and 4 more WA weight values
        @(negedge clk);
        InData = 32'h01ffff01;   // right filter that looks for "\"
        @(negedge clk);
        InData = 32'hff0101ff;   // left filter that looks for /
    end

    // Drive the input images
    initial begin
        repeat (11) @(negedge clk);

        // Image 1
        InputImage[2] = {8'h01, 8'hff, 8'h01};
        InputImage[1] = {8'hff, 8'h01, 8'hff};
        InputImage[0] = {8'h01, 8'hff, 8'h01};

        InData = {InputImage[2][2], InputImage[2][1], InputImage[1][2], InputImage[1][1]};
        @(negedge clk);
        InData = {InputImage[2][1], InputImage[2][0], InputImage[1][1], InputImage[1][0]};
        @(negedge clk);
        InData = {InputImage[1][2], InputImage[1][1], InputImage[0][2], InputImage[0][1]};
        @(negedge clk);
        InData = {InputImage[1][1], InputImage[1][0], InputImage[0][1], InputImage[0][0]};
        @(negedge clk);

        // Image 2
        InputImage[2] = {8'hff, 8'h01, 8'hff};
        InputImage[1] = {8'h01, 8'hff, 8'h01};
        InputImage[0] = {8'hff, 8'h01, 8'hff};

        InData = {InputImage[2][2], InputImage[2][1], InputImage[1][2], InputImage[1][1]};
        @(negedge clk);
        InData = {InputImage[2][1], InputImage[2][0], InputImage[1][1], InputImage[1][0]};
        @(negedge clk);
        InData = {InputImage[1][2], InputImage[1][1], InputImage[0][2], InputImage[0][1]};
        @(negedge clk);
        InData = {InputImage[1][1], InputImage[1][0], InputImage[0][1], InputImage[0][0]};
        @(negedge clk);

        // Image 3
        InputImage[2] = {8'h01, 8'hff, 8'hff};
        InputImage[1] = {8'hff, 8'h01, 8'hff};
        InputImage[0] = {8'hff, 8'hff, 8'h01};

        InData = {InputImage[2][2], InputImage[2][1], InputImage[1][2], InputImage[1][1]};
        @(negedge clk);
        InData = {InputImage[2][1], InputImage[2][0], InputImage[1][1], InputImage[1][0]};
        @(negedge clk);
        InData = {InputImage[1][2], InputImage[1][1], InputImage[0][2], InputImage[0][1]};
        @(negedge clk);
        InData = {InputImage[1][1], InputImage[1][0], InputImage[0][1], InputImage[0][0]};
        @(negedge clk);

        // Image 4
        InputImage[2] = {8'hff, 8'hff, 8'h01};
        InputImage[1] = {8'hff, 8'h01, 8'hff};
        InputImage[0] = {8'h01, 8'hff, 8'hff};

        InData = {InputImage[2][2], InputImage[2][1], InputImage[1][2], InputImage[1][1]};
        @(negedge clk);
        InData = {InputImage[2][1], InputImage[2][0], InputImage[1][1], InputImage[1][0]};
        @(negedge clk);
        InData = {InputImage[1][2], InputImage[1][1], InputImage[0][2], InputImage[0][1]};
        @(negedge clk);
        InData = {InputImage[1][1], InputImage[1][0], InputImage[0][1], InputImage[0][0]};
        @(negedge clk);

        repeat (12) @(negedge clk);
        $finish;
    end

    // Clock generator
    always begin
        #5 clk = ~clk;
    end

endmodule
