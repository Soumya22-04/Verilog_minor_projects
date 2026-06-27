module FIR_filter_od_7#(
    parameter ORDER = 7,
    parameter BITSIZE = 8 //Fixed point signed
)(
    input [BITSIZE-1:0]signal,
    input clk,

    output [BITSIZE-1:0]processed_signal,
    output [BITSIZE-1:0]delayed_signal
);

reg signed [BITSIZE-1:0] Delay_stage[0:ORDER-1];
reg signed [BITSIZE-1:0] Weights[0:ORDER-1];
wire signed [2*BITSIZE + $clog2(ORDER)-1:0] Product[0:ORDER-1];
wire signed [2*BITSIZE + $clog2(ORDER)-1:0] Par_sum[0:ORDER];

initial begin
    $readmemh("weights.txt", Weights);
end

assign Par_sum[0] = '0; //ChatGPT te erokom lagate bollo
always @(posedge clk)begin
    integer i;
    Delay_stage[0] <= signal;
    for(i=1;i<ORDER;i=i+1)begin: time_delay
        Delay_stage[i] <= Delay_stage[i-1];
    end
end

genvar j;
generate
    for(j=0;j<ORDER;j=j+1)begin: weight_product
        multiplier m(.A(Delay_stage[j]),.B(Weights[j]),.M(Product[j]));
        adder a(.A(Product[j]),.B(Par_sum[j]),.S(Par_sum[j+1]));
    end
    assign delayed_signal = Delay_stage[ORDER-1];
    assign processed_signal = (Par_sum[ORDER]>>(BITSIZE + $clog2(ORDER)));
endgenerate

endmodule

