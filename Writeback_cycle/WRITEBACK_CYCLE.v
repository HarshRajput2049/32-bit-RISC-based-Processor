`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 03:25:42
// Design Name: 
// Module Name: WRITEBACK_CYCLE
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


module WRITEBACK_CYCLE(
    input [1:0] ResultSrcW,
    input [31:0] PCPlus4W, ReadDataW, ALUResultW,
    output [31:0] ResultW
    );
    
    RESULT_MUX RESULT_MUX(
        .a(ALUResultW),
        .b(ReadDataW),
        .c(PCPlus4W),
        .s(ResultSrcW),
        .f(ResultW)
    );
    
endmodule
