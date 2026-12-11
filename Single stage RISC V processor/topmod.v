
module top (
    input clk,
    input Regwrite,
    input [31:0] WD,
    output [31:0] PCout,
    output [31:0] instrout,
    output [31:0] RD1,
    output [31:0] RD2
);

    wire [31:0] PCin;

    // Next instruction address
    assign PCin = PCout + 32'd4;

    // Program Counter
    PCcounter PC1 (
        .clk(clk),
        .PCin(PCin),
        .PCout(PCout)
    );

    // Instruction Memory
    instrmem IM1 (
        .PCin(PCout),
        .instrout(instrout)
    );

    // Register File
    regfile RF1 (
        .clk(clk),
        .Regwrite(Regwrite),
        .R1(instrout[19:15]),
        .R2(instrout[24:20]),
        .W1(instrout[11:7]),
        .WD(WD),
        .RD1(RD1),
        .RD2(RD2)
    );

endmodule
