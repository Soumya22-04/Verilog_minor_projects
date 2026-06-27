module Processing_element;
    parameter SIZE = 8;
    input [SIZE-1:0]A_in,B_in;
    
    input clk,
          acc_reset,
          enable;

    output [SIZE-1:0]A_out,B_out;
    output [2*SIZE-1:0]Acc_out;
    
    
    wire [2*SIZE-1:0]M_result,Acc_in,Acc_out;

    genvar i;
    generate
        for(i=0;i<SIZE;i=i+1)begin: input_registers
            register A(.clk(clk),.D(A_in[i]),.Q(A_out[i]));
            register B(.clk(clk),.D(B_in[i]),.Q(B_out[i]));
        end
    endgenerate
    
    multiplier M(.A(A_out),.B(B_out),.Result(M_result));
    
    Kogge_Stone_adder A(.S(Acc_in),.C_out(C_oflow),.A(M_result),.B(Acc_out));

    genvar j;
    generate
        for(j=0;j<2*SIZE,j=j+1)begin: Accumulator
            register Accumulator(.clk(clk),D(Acc_in[i]),.Q(Acc_out[i]).reset(reset));
        end
    endgenerate

endmodule
