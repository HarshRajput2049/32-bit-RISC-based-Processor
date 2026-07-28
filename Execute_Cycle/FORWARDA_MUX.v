`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 23:51:46
// Design Name: 
// Module Name: FORWARDA_MUX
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


module FORWARDA_MUX(
    input [31:0] RD1E, ResultW, ALUResultM,
    input [1:0] ForwardAE,
    output reg [31:0] Src_AE
    );
    
    always@(*) 
    begin
        case(ForwardAE)
            2'b00 : Src_AE = RD1E;
            2'b01 : Src_AE = ResultW;
            2'b10 : Src_AE = ALUResultM;
            2'b11 : Src_AE = RD1E;
            default : Src_AE = RD1E;
        endcase
    end
    
endmodule
