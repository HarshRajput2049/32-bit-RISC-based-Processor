`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.06.2026 00:47:11
// Design Name: 
// Module Name: PC_REGISTER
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


module PC_REGISTER(
    input clk, rst, en,
    input [31:0] PC_NEXT,
    output reg [31:0] PC
    );
    
    always@(negedge clk)
    begin
        if(rst == 0)
        begin
            PC <= 32'h00000000;
        end
        else if(en == 1)
        begin
            PC <= PC;
        end
        else
        begin
            PC <= PC_NEXT;
        end
    end
    
endmodule
