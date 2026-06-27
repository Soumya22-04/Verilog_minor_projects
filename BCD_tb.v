`timescale 1ns/1ps

module BCD_tb;

reg  [3:0] A, B;
reg  C_in;

wire [3:0] S0, S1;

// Instantiate DUT
BCD_adder uut (
    .A(A),
    .B(B),
    .C_in(C_in),
    .S0(S0),
    .S1(S1)
);

initial begin

    // Waveform dump
    $dumpfile("bcd_adder.vcd");
    $dumpvars(0, BCD_tb);

    // Display values
    $monitor("Time=%0t | A=%d B=%d Cin=%b || S1=%d S0=%d",
              $time, A, B, C_in, S1, S0);

    // Test cases

    // 0 + 0 = 0
    A = 4'd0; B = 4'd0; C_in = 0; #10;

    // 4 + 3 = 7
    A = 4'd4; B = 4'd3; C_in = 0; #10;

    // 5 + 5 = 10
    A = 4'd5; B = 4'd5; C_in = 0; #10;

    // 9 + 9 = 18
    A = 4'd9; B = 4'd9; C_in = 0; #10;

    // 8 + 7 = 15
    A = 4'd8; B = 4'd7; C_in = 0; #10;

    // 9 + 0 + Cin = 10
    A = 4'd9; B = 4'd0; C_in = 1; #10;

    // 2 + 6 + Cin = 9
    A = 4'd2; B = 4'd6; C_in = 1; #10;

    $finish;
end

endmodule