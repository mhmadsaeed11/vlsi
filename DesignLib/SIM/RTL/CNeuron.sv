module CNeuron (
    input  logic        clk,
    input  logic        LoadWeights,
    input  logic [31:0] H,
    input  logic [31:0] InData,
    output logic [7:0]  ConvResult
);

    
    logic [3:0][7:0] pixels;
    logic [7:0]      sum;
    integer          i, j;

    
    always_ff @(posedge clk) begin
        if (LoadWeights == 1'b0) begin
            for (i = 0; i < 4; i = i + 1) begin
                pixels[i] <= InData[(i*8)+7 -: 8];
            end
        end
    end

    
    always_comb begin
	

	sum = 0;
	for (j = 0; j < 4; j = j + 1) begin
                sum += pixels[j] * H[(j*8)+7 -: 8];
            end
     
    end

    assign ConvResult = sum;

endmodule
