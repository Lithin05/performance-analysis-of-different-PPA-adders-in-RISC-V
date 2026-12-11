`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/20/2026 06:48:03 PM
// Design Name: 
// Module Name: Alucontrol
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module ALUControl(
    input [1:0] Aluop,
    input [6:0] funct7,
    input [2:0] funct3,
    output reg [3:0] Control
);

always @(*) begin
    // Safe default for unsupported encodings
    Control = 4'bxxxx;

    case (Aluop)
        2'b00: Control = 4'b0010; // ADD: address calculation
        2'b01: Control = 4'b0110; // SUB: branch comparison

        2'b10: begin // R-type
            case ({funct7, funct3})
                {7'b0000000, 3'b000}: Control = 4'b0010; // ADD
                {7'b0100000, 3'b000}: Control = 4'b0110; // SUB
                {7'b0000000, 3'b111}: Control = 4'b0000; // AND
                {7'b0000000, 3'b110}: Control = 4'b0001; // OR
                {7'b0000000, 3'b001}: Control = 4'b0011; // SLL
                {7'b0000000, 3'b010}: Control = 4'b0100; // SLT
                {7'b0000000, 3'b011}: Control = 4'b0101; // SLTU
                {7'b0000000, 3'b100}: Control = 4'b0111; // XOR
                {7'b0000000, 3'b101}: Control = 4'b1000; // SRL
                {7'b0100000, 3'b101}: Control = 4'b1010; // SRA
                default: Control = 4'bxxxx;
            endcase
        end

        2'b11: begin // I-type arithmetic
            case (funct3)
                3'b000: Control = 4'b0010; // ADDI
                3'b010: Control = 4'b0100; // SLTI
                3'b011: Control = 4'b0101; // SLTIU
                3'b100: Control = 4'b0111; // XORI
                3'b110: Control = 4'b0001; // ORI
                3'b111: Control = 4'b0000; // ANDI
                3'b001: begin
                    if (funct7 == 7'b0000000)
                        Control = 4'b0011; // SLLI
                end
                3'b101: begin
                    if (funct7 == 7'b0000000)
                        Control = 4'b1000; // SRLI
                    else if (funct7 == 7'b0100000)
                        Control = 4'b1010; // SRAI
                end
                default: Control = 4'bxxxx;
            endcase
        end

        default: Control = 4'bxxxx;
    endcase
end

endmodule

