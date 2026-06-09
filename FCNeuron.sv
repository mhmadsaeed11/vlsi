module FCNeuron (
    input  logic        clk,
    input  logic [31:0] PooledPixelsA,
    input  logic [31:0] PooledPixelsB,
    input  logic [31:0] WA,
    input  logic [31:0] WB,
    output logic [7:0]  result
);

    logic   [7:0] sum;
    integer       i;

    always_comb begin
        sum = 0;
        for (i = 0; i <= 3; i = i + 1) begin
            
            sum += PooledPixelsA[(i+1)*8-1 -: 8] * WA[(i+1)*8-1 -: 8];
            
            sum += PooledPixelsB[(i+1)*8-1 -: 8] * WB[(i+1)*8-1 -: 8];
        end
    end

    always_ff @(posedge clk) begin
        result <= sum;
    end

endmodule
