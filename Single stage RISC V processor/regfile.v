
module regfile #(parameter WIDTH=32)(input clk,Regwrite,[4:0]R1,R2,W1,[WIDTH-1:0]WD,
    output [WIDTH-1:0]RD1,RD2
    );
    reg [WIDTH-1:0] Register [0:31];
initial
begin
Register[0] = 32'h00000000;
Register[1] = 32'h00000001;
Register[2] = 32'h00000002;
Register[3] = 32'h00000003;
Register[4] = 32'h00000004;
Register[5] = 32'h00000005;
Register[6] = 32'h00000006;
Register[7] = 32'h00000007;
Register[8] = 32'h00000008;
Register[9] = 32'h00000009;
Register[10] = 32'h0000000A;
end
always@(posedge clk)begin
    if (Regwrite && (W1 != 5'd0))
        Register[W1] <= WD;
end
 assign RD1 = (R1 == 5'd0) ? 32'd0 : Register[R1];
 assign RD2 = (R2 == 5'd0) ? 32'd0 : Register[R2];

endmodule
