

module PCcounter #(parameter WIDTH=32)(
input clk,[WIDTH-1:0]PCin, output reg [WIDTH-1:0]PCout
    );
    
        initial PCout = 0;
    always@(posedge clk)begin
        PCout<=PCin ;
        end
endmodule
