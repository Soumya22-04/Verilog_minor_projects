module multiplier_signed#(
    parameter SIZE = 8
    )(
    input [SIZE-1:0] m,
    input [SIZE-1:0] r,

    output [2*SIZE-1:0] Result
);

// Booth Algorithm
wire signed [SIZE:0] _m;
assign _m[SIZE:0] = {m[SIZE-1],m};

wire signed [2*SIZE+1:0] A,S;
wire signed [2*SIZE+1:0] P [0:SIZE];

assign A[2*SIZE+1:SIZE+1] = _m;
assign A[SIZE:0] = '0;

assign P[0][SIZE:1] = r;
assign P[0][2*SIZE+1:SIZE+1] = '0;
assign P[0][0] = '0;

assign S[2*SIZE+1:SIZE+1] = -_m;
assign S[SIZE:0] = '0;

genvar i;
generate
    for(i=0;i<SIZE;i=i+1)begin

        assign P[i+1] = (P[i][1:0] == 2'b01) ? (($signed(P[i] + A)) >>> 1):
                        (P[i][1:0] == 2'b10) ? (($signed(P[i] + S)) >>> 1):
                        (P[i][1:0] == 2'b00) ? ($signed(P[i])>>>1):
                                               ($signed(P[i])>>>1);
                
    end

    assign Result = P[SIZE][2*SIZE:1];
endgenerate

endmodule