module BCD_adder(input [3:0]A,B, input C_in, output [3:0] S0,S1);
    wire [3:0]W,B2;
    wire Co1,W1,W2,W3,Co2;
    ripple_carry_adder ra1(A,B,C_in,W,Co1);

    or o1(W1,W[2],W[1]);
    and a1(W2, W1,W[3]);
    or o2(W3, W2, Co1);

    assign B2[0] = 1'b0;
    assign B2[1] = W3;
    assign B2[2] = W3;
    assign B2[3] = 1'b0; 

    ripple_carry_adder ra2(W,B2,1'b0,S0,Co2);

    assign S1 = {3'b000,W3};
endmodule