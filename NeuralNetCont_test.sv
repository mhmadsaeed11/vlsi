module NeuralNetCont_test;
    logic clk;
    logic rst, Learn, Classify;
    logic En, LoadWeights, RotateWeights;

    NeuralNetCont NNC_U1(.*);

    
    initial begin
        // initial values
        rst      = 1'b1;
        Learn    = 1'b0;
        Classify = 1'b0;
        clk      = 1'b0;

        #10;
        rst      = 1'b0;
        Classify = 1'b0;
        Learn    = 1'b1;

        #100;
        rst      = 1'b0;
        Learn    = 1'b0;
        Classify = 1'b1;

        #200 $finish;
    end

   
    always begin
        #5 clk = ~clk;
    end

endmodule
