module Kogge_Stone_adder#(parameter N = 16)(
    output C_out,
    output [N-1:0]S,
    input [N-1:0]A,B, input C_in);
    
    // Kogge-Stone adder
    
    localparam ITER = $clog2(N);
    
    wire [N-1:0]G [0:ITER];
    wire [N-1:0]P [0:ITER];

    assign G[0] = A & B;
    assign P[0] = A ^ B;

    
    genvar level,serial,wire_out;
    generate
        for (level=1; level<=ITER; level = level+1)begin: Binary_tree_generation
            
            for (serial = 0; serial<=N-1; serial = serial + 1)begin : Generation_Propagation_bits
                if (serial<(1<<(level-1)))begin : drop_down_bits
                    assign G[level][serial] = G[level-1][serial];
                    assign P[level][serial] = P[level-1][serial];
                end
                else begin: computed_bits
                    assign G[level][serial] = G[level- 1][serial] | 
                                              (P[level-1][serial]&G[level-1][serial-(1<<(level-1))]);
                    assign P[level][serial] = P[level-1][serial]
                                          & P[level-1][serial-(1<<(level-1))];
                end
            end
        end

        for (wire_out = 1; wire_out<=N; wire_out = wire_out + 1)begin : C_out_assign
            assign C_out[wire_out] = G[ITER][wire_out-1] | (P[ITER][wire_out-1] & C_in);
            if (wire_out<2)begin : first_stage
                assign S[wire_out-1] = P[0][wire_out-1]^C_in;
            end
            else begin: Later_stages
                assign S[wire_out-1] = (G[ITER][wire_out-2] | (P[ITER][wire_out-2] & C_in))^P[0][wire_out-1];
            end
        end
    endgenerate

endmodule