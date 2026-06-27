`timescale 1ns/1ps

module multiplier_tb;

reg signed [7:0] A;
reg  signed [7:0] B;

wire signed [15:0] Result;

integer a,b;
integer errors;

multiplier_signed DUT (
    .m(A),
    .r(B),
    .Result(Result)
);


initial begin

    errors = 0;

    for(a=-128; a<128; a=a+1) begin
        for(b=-128; b<128; b=b+1) begin

            A = a;
            B = b;

            #1;

            if(Result !== (a*b)) begin
                $display("Mismatch:");
                $display("A=%0d B=%0d",a,b);
                $display("Expected=%0d Got=%0d",
                         a*b, Result);

                errors = errors + 1;
                $stop;
            end
        end
    end

    $display("Exhaustive test passed.");
    $finish;

end

endmodule