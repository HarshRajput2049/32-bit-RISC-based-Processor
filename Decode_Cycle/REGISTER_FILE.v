`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 23:12:10
// Design Name: 
// Module Name: REGISTER_FILE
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


module REGISTER_FILE(
    input clk, rst, WE3,
    input [4:0] A1, A2, A3,
    input [31:0] WD3,
    output [31:0] RD1D, RD2D
    );
    
    reg [31:0] register [31:0];
    integer i; 
    
    always@(posedge clk)
    begin
        if(rst == 0) begin
            for (i = 0; i < 32; i = i + 1)
                register[i] <= 32'b0;
        end
        else if((WE3 == 1) && (A3 != 5'b00000))begin  // means that x0 should always be 0 in risc v
            register[A3] <= WD3;
        end
    end
    
    assign RD1D = (rst == 0) ? 32'h00000000 : register[A1];
    assign RD2D = (rst == 0) ? 32'h00000000 : register[A2];
    
endmodule
