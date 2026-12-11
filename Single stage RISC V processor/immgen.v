`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/20/2026 07:13:55 PM
// Design Name: 
// Module Name: immgen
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


module immediategeneration (
    input  [31:0] In,
    output reg [31:0] Out
);

always @(*) begin
    case (In[6:0])

        // I-type: Load
        7'b0000011:
            Out = {{20{In[31]}}, In[31:20]};

        // S-type: Store
        7'b0100011:
            Out = {{20{In[31]}}, In[31:25], In[11:7]};

        // B-type: Branch
        7'b1100011:
            Out = {{19{In[31]}}, In[31], In[7],
                   In[30:25], In[11:8], 1'b0};

        // I-type: Arithmetic
        7'b0010011:
            Out = {{20{In[31]}}, In[31:20]};

        default:
            Out = 32'b0;

    endcase
end

endmodule

