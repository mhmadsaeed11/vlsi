module Weights (
    input  logic        clk,
    input  logic        rst,
    input  logic        LoadWeights,
    input  logic        RotateWeights,
    input  logic [31:0] InData,
    output logic [31:0] H1,
    output logic [31:0] H0,
    output logic [31:0] WA,
    output logic [31:0] WB
);

    integer i;

    logic [1:0][31:0] H;
    logic [7:0][31:0] W;

    always_ff @(posedge clk or posedge rst) begin
        if (rst == 1'b1) begin
            for (i = 0; i < 8; i += 1)
                W[i] <= 32'b0;
            H[1] <= 32'b0;
            H[0] <= 32'b0;
        end
        else begin
            // Load H registers
            if (LoadWeights == 1'b1) begin
                H[1] <= InData;
                H[0] <= H[1];
            end

            // Load/rotate W registers
            if ((LoadWeights == 1'b1) || (RotateWeights == 1'b1)) begin
                if (RotateWeights == 1'b0) begin
                    // During learning: shift in H[0] to W[7] and rotate the rest
                    W[7] <= H[0];
                    for (i = 7; i > 0; i -= 1)
                        W[i-1] <= W[i];
                end
                else if (RotateWeights == 1'b1) begin
                    // During classify: rotate pairs (W4..W7) and (W0..W3)
                    W[7] <= W[4];
                    for (i = 7; i > 4; i -= 1)
                        W[i-1] <= W[i];

                    W[3] <= W[0];
                    for (i = 3; i > 0; i -= 1)
                        W[i-1] <= W[i];
                end
            end
        end
    end

    assign H1 = H[1];
    assign H0 = H[0];
    assign WA = W[4];
    assign WB = W[0];

endmodule
