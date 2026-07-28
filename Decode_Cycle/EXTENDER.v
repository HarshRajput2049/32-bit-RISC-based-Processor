`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 00:11:29
// Design Name: 
// Module Name: EXTENDER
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


module EXTENDER(
    input [31:0] InstrD,
    input [1:0] ImmSrcD,
    output reg [31:0] ImmExtD
    );
    
    always@(*)
    begin
        case(ImmSrcD)
            2'b00 : ImmExtD = {{20{InstrD[31]}}, InstrD[31:20]};                                  // I-Type
            2'b01 : ImmExtD = {{20{InstrD[31]}}, InstrD[31:25], InstrD[11:7]};                    // S-Type
            2'b10 : ImmExtD = {{20{InstrD[31]}}, InstrD[7], InstrD[30:25], InstrD[11:8], 1'b0};   // B-Type
            2'b11 : ImmExtD = {{12{InstrD[31]}}, InstrD[19:12], InstrD[20], InstrD[30:21], 1'b0}; // J-Type
            default : ImmExtD = 32'h00000000;
        endcase
    end
    
endmodule
