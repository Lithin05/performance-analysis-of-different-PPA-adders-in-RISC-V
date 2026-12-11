
module DataMemory #(parameter Width = 32) (
    input clk,
    input MemWrite,
    input MemRead,
    input [Width-1:0] address,
    input [Width-1:0] WriteData,
    output reg [Width-1:0] ReadData
);

reg [Width-1:0] mem1 [0:511];

initial begin
    mem1[0] = 32'h00000000;
    mem1[1] = 32'h00000001;
    mem1[2] = 32'h00000002;
    mem1[3] = 32'h00000003;
    mem1[4] = 32'h00000004;
    mem1[5] = 32'h00000005;
    mem1[6] = 32'h00000006;
    mem1[7] = 32'h00000007;
end

// Asynchronous read
always @(*) begin
    if (MemRead)
        ReadData = mem1[address[10:2]];
    else
        ReadData = {Width{1'b0}};
end

// Synchronous write
always @(posedge clk) begin
    if (MemWrite)
        mem1[address[10:2]] <= WriteData;
end

endmodule
