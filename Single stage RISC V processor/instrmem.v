

module instrmem #(parameter WIDTH=32)(
input [WIDTH-1:0]PCin, output  [WIDTH-1:0]instrout
    );
    reg[31:0] mem1[31:0];
    
initial begin
    // R-type instructions
    mem1[0] = 32'h00838333; // add x6, x7, x8
    mem1[1] = 32'h403202B3; // sub x5, x4, x3
    mem1[2] = 32'h0020F333; // and x6, x1, x2
    mem1[3] = 32'h0020E3B3; // or x7, x1, x2

    // I-type load instructions
    mem1[4] = 32'h0000A503; // lw x10, 0(x1)
    mem1[5] = 32'h0040A583; // lw x11, 4(x1)

    // S-type store instructions
    mem1[6] = 32'h00A0A023; // sw x10, 0(x1)
    mem1[7] = 32'h00B0A223; // sw x11, 4(x1)
end

    
    assign instrout = mem1[PCin[6:2]];
endmodule
