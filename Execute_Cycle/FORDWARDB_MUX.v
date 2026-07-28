`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 23:55:11
// Design Name: 
// Module Name: FORDWARDB_MUX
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


module FORWARDB_MUX(
    input [31:0] RD2E, ResultW, ALUResultM,
    input [1:0] ForwardBE,
    output reg [31:0] Src_BE
    );
    
    always@(*) 
    begin
        case(ForwardBE)
            2'b00 : Src_BE = RD2E;
            2'b01 : Src_BE = ResultW;
            2'b10 : Src_BE = ALUResultM;
            2'b11 : Src_BE = RD2E;
            default : Src_BE = RD2E;
        endcase
    end
   
endmodule
