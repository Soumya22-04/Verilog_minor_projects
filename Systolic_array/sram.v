module sram#(
    parameter WORD_SIZE = 32,
    parameter ADDRESSES = 64
)(
//1024 addresses X 32 bits
input csb, //chip enable
input wsb, //write enable
input clk, //clock

localparam addr_len = $clog2(ADDRESSES);    
input [addr_len-1:0]waddr, //write address
input [addr_len_1:0]raddr, //read address
input [7:0]wdata, //write data
//input [3:0]datamask,


output reg [WORD_SIZE-1:0]rdata)
output reg addr_token;

reg[WORD_SIZE-1:0] _rdata;
reg[WORD_SIZE-1:0] mem[0:ADDRESSES-1];

always @(posedge clk)begin
    if (~csb && ~wsb)begin
       // case(datamask)begin
        //4'b0001: mem[waddr][7:0] <= wdata;
        //4'b0010: mem[waddr][15:8] <= wdata;
        //4'b0100: mem[waddr][23:16] <= wdata;
        //4'b0001: mem[waddr][31:24] <= wdata;
        //default: mem[waddr] = mem[waddr];
        //endcase
        mem[waddr] <= wdata;
    end
end

always @(posedge clk)begin
    if (~csb) begin
      _rdata <= mem[raddr];
    end
end

always @* begin
    rdata = _rdata;
end

task char2sram(input [5:0]idx, input [7:0]entry);
    mem[idx] = entry;
endtask

endmodule