module Pooling (
    input  logic        clk,
    input  logic        En,
    input  logic [7:0]  ConvResult,
    output logic [3:0][7:0] PooledPixels
);

    integer i, j;
    logic [3:0][7:0] convolution;
    logic [3:0][7:0] PooledReg;

    // Shift-register for the last 4 convolution results
    always_ff @(posedge clk) begin
        convolution[0] <= ConvResult;
        for (i = 1; i <= 3; i = i + 1) begin
            convolution[i] <= convolution[i-1];
        end
    end

    // Thresholding: >= 2 -> +1 (0x01), otherwise -1 (0xFF)
    always_ff @(posedge clk) begin
        if (En == 1'b1) begin
            if ($signed(convolution[0]) > 2)
                PooledReg[0] <= 8'h01;
            else
                PooledReg[0] <= 8'hff;

            if ($signed(convolution[1]) > 2)
                PooledReg[1] <= 8'h01;
            else
                PooledReg[1] <= 8'hff;

            if ($signed(convolution[2]) > 2)
                PooledReg[2] <= 8'h01;
            else
                PooledReg[2] <= 8'hff;

            if ($signed(convolution[3]) > 2)
                PooledReg[3] <= 8'h01;
            else
                PooledReg[3] <= 8'hff;
        end
    end

    assign PooledPixels = PooledReg;

endmodule
