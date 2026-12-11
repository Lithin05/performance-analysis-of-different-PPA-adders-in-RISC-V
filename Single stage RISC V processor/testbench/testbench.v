
`timescale 1ns / 1ps

module tb_top;

    reg clk;

    // PC and instruction
    wire [31:0] PC;
    wire [31:0] instrout;

    // Register numbers and register data
    wire [4:0]  rs1, rs2, rd;
    wire [31:0] RD1, RD2;

    // ALU
    wire [31:0] ALUout;
    wire [3:0]  ALUControlOut;

    // Main controller outputs
    wire ALUSrc;
    wire MemtoReg;
    wire RegWrite;
    wire MemRead;
    wire MemWrite;
    wire Branch;
    wire [1:0] ALUop;

    // Instantiate processor
    top dut (
        .clk(clk)
    );

    // Connect processor signals
    assign PC           = dut.PCout;
    assign instrout     = dut.instrout;
      
    assign rs1          = instrout[19:15];
    assign rs2          = instrout[24:20];
    assign rd           = instrout[11:7];

    assign RD1          = dut.RD1;
    assign RD2          = dut.RD2;
    assign ALUout       = dut.ALUout;

    // ALU control output
    assign ALUControlOut = dut.Control;

    // Main controller outputs
    assign ALUSrc       = dut.ALUSrc;
    assign MemtoReg     = dut.MemtoReg;
    assign RegWrite     = dut.Regwrite;
    assign MemRead      = dut.Memread;
    assign MemWrite     = dut.Memwrite;
    assign Branch       = dut.Branch;
    assign ALUop        = dut.Aluop;

    // Clock generation: 10 ns period
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Print values in Tcl Console
    initial begin
        $display("TIME | PC | INSTRUCTION | rs1 | rs2 | rd | RD1 | RD2 | ALUout | ALUControl");
        $monitor("%0t | %h | %h | %0d | %0d | %0d | %h | %h | %h | %b",
                 $time, PC, instrout, rs1, rs2, rd,
                 RD1, RD2, ALUout, ALUControlOut);
    end

    // Run for eight instructions
    initial begin
        #76;
        $finish;
    end

endmodule
