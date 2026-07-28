`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 03:26:05
// Design Name: 
// Module Name: RESULT_MUX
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


module RESULT_MUX(
    input [31:0] a,b,c,
    input [1:0] s,
    output reg [31:0] f
    );
    
    always@(*)
    begin
        case(s)
            2'b00 : f = a;
            2'b01 : f = b;
            2'b10 : f = c;
            2'b11 : f = 32'd0;
            default : f = 32'd0;
        endcase
    end
    
endmodule
