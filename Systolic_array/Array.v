module Array;

parameter IP_BITSIZE = 8;
parameter OP_BITSIZE = 16;
parameter ROW_SIZE = 16;
parameter COL_SIZE = 16;

input memory;
output [OP_BITSIZE-1:0]result [0:ROW_SIZE-1][0:COL_SIZE-1];

// Cache
 
//Feeder

reg [5:0]sequence;
reg [5:0]ip_addr;

always @(posedge clk)begin
    sequence <= 6'b000000;
    ip_addr <= addr_tokenA;
    if (~operation)begin
        hold <= cache_output;
        







reg [7:0] FeederA[0:15][0:COL_SIZE-1];
reg [7:0] FeederB[0:ROW_SIZE-1][0:15];

always @(posedge clk) begin
    if (~loading)begin
        for(i=0;i<COL_SIZE;i = i+1)begin: Col_data_transfer
            FeederA[i] <= FeederA[i+1];
        end

        for(j=0;j<ROW_SIZE;j = j+1)begin: Row_data_transfer
            FeederB[j] <= FeederB[j+1];
        end
    end
end

wire [IP_BITSIZE-1:0] A_transfer[0:ROW_SIZE-1][0:COL_SIZE-1];
wire [IP_BITSIZE-1:0] B_transfer[0:ROW_SIZE-1][0:COL_SIZE-1];
wire [OP_BITSIZE-1:0] Accumulator_result[0:ROW_SIZE-1][0:COL_SIZE-1];

//Accumulator Reset & Enable


// MMU
genvar row, col, row0, col0;
generate
    for(row=1;row<COL_SIZE;row=row+1)begin: rows
        for(col=1;col<ROW_SIZE;col=col+1)begin: columns
            Processing_element PE(.A_in(A_transfer[row][col-1]),.B_in(B_transfer[row-1][col]),.clk(clk),.acc_reset(),.enable(),
                                  .A_out(A_transfer[row][col]),.B_out(B_transfer[row][col]),.Acc_out(Accumulator_result[row][col]));
        end
    end

    for(col0 = 1;col0<ROW_SIZE-1;col0=col0+1)begin: r0
        Processing_element PEr0(.A_in(A_transfer[0][col0-1]),.B_in(FeederB[col0]),.clk(clk),.acc_reset(),.enable(),
                                 .A_out(A_transfer[0][col0]),.B_out(B_transfer[0][col0]),.Acc_out(Accumulator_result[0][col0]));
    end

    for(row0 = 1;row0<COL_SIZE-1;row0=row0+1)begin: c0
        Processing_element PEc0(.B_in(A_transfer[row0-1][0]),.A_in(FeederA[row0]),.clk(clk),.acc_reset(),.enable(),
                                 .A_out(A_transfer[row0][0]),.B_out(B_transfer[row0][0]),.Acc_out(Accumulator_result[row0][0]));
    end

    Processing_element PE00(.A_in(FeederA[0]),.B_in(FeederB[0]),.clk(clk),.acc_reset(),.enable(),
                            .A_out(A_transfer[0][0]),B_out(B_transfer[0][0]),.Acc_out(Accumulator_result[0][0]));
endgenerate



    