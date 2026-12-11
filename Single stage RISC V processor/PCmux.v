

module PCmux #(parameter WIDTH=32)(
input [WIDTH-1:0]PCpf,PCin,immIn,input Branch, output [WIDTH-1:0]newpc,input zeroin
    );
    wire sel;
    assign sel = Branch && zeroin;
    assign newpc = sel ? immIn+PCin : PCpf ;
endmodule
