`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 23:54:36
// Design Name: 
// Module Name: EXECUTION_MUX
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


module EXECUTION_MUX(
    input [31:0] RD2E, ImmExtE,
    input ALUSrcE,
    output [31:0] SrcBE
    );
    
    assign SrcBE = (ALUSrcE == 0) ? RD2E : ImmExtE;
    
endmodule
