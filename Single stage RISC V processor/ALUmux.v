

module ALUmux #(parameter WIDTH=32)(input [WIDTH-1:0]Reg2,immIn,input ALUSrc,
output [WIDTH-1:0]Alu2
    );
    assign Alu2 = ALUSrc ? immIn:Reg2;
endmodule
