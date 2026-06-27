module schedulerA(
    input loading,
          clk,
          operation,
    input [5:0]addr_tokenA[0:3][0:1],
         

    input [15:0] data,
          
)

always @(posedge clk)begin
if (~operation)begin



