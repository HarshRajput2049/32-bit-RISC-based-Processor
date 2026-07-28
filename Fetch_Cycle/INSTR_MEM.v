`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.06.2026 00:52:09
// Design Name: 
// Module Name: INSTR_MEM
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


module INSTR_MEM(
    input [31:0] A,
    input rst,
    output [31:0] RD
    );
    
    reg [31:0] mem [1023:0];
    
    assign RD = (rst == 0)? 32'h00000000 : mem[A[31:2]];
    
    initial begin
        $readmemh("memfile.hex", mem);
    end
    
endmodule
