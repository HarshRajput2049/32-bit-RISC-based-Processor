`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 00:05:15
// Design Name: 
// Module Name: TARGETPC_ADDER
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


module TARGETPC_ADDER(
    input [31:0] PCE,ImmExtE,
    output [31:0] PCTargetE
    );
    
    assign PCTargetE = PCE + ImmExtE;
    
endmodule
