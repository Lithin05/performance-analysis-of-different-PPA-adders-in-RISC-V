module mainController(
input [6:0] Opcode,
output ALUSrc,MemtoReg,RegWrite, MemRead, MemWrite,Branch,[1:0] Aluop);
reg [7:0] control;
assign {ALUSrc,MemtoReg,RegWrite,MemRead,MemWrite,Branch,Aluop} = control;
always @(*)
begin
case(Opcode)
7'b0110011 : control = 8'b00100010; // R-type
7'b0000011 : control = 8'b11110000; // lw-type
7'b0100011 : control = 8'b1x001000; // s-type
7'b1100011 : control = 8'b0x000101; // sb-type
7'b0010011 : control = 8'b10100011; // I-type
default : control    = 8'bxxxxxxxx;
endcase
end
endmodule