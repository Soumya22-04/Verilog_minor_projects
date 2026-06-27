`timescale 1ns/1ps;

module tb_Kogge_Stone_adder;

reg [7:0]A,B;
reg C_in;

wire [8:1] C_out;
wire [7:0] S;

integer a,b,c_in;
reg [8:0] estimate;

Kogge_Stone_adder uut(
    .A(A),
    .B(B),
    .C_in(C_in),
    .S(S),
    .C_out(C_out)
);

initial begin

    $dumpfile("ksa_wave.vcd");
    $dumpvars(0,tb_Kogge_Stone_adder);
    for(a=0;a<256;a=a+1)begin
        for(b=0;b<256;b=b+1)begin
            for(c_in=0;c_in<2;c_in=c_in+1)begin

                A = a;
                B = b;
                C_in = c_in;
                
                #1;
                estimate = a + b + c_in;
                if (S!==estimate[7:0] || C_out[8]!==estimate[8])begin
                    $display("ERROR:");
                    $display("A = %d, B = %d, C_in = %d", a,b,c_in);
                    $display("Recieved: Sum = %d, C_out = %d", S, C_out[8]);
                    $display("Expected: Sum = %d, C_out = %d", estimate[7:0], estimate[8]);
                    $finish;
                end
            end
        end
    end
$display("PASS: All cases passed successfully");
$finish;

end

endmodule