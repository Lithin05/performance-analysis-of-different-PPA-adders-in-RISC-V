`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/20/2026 07:06:22 PM
// Design Name: 
// Module Name: PCplusfour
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


module PCplusfour #(parameter WIDTH=32)(
input [WIDTH-1:0]PCin, output  [WIDTH-1:0]PCout
    );
    assign PCout=PCin+3'b100;
    
endmodule
