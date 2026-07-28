`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 23:54:28
// Design Name: 
// Module Name: Pipleline_top_tb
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


module Pipleline_top_tb();

    reg clk;
    reg rst;

    Pipline_top dut (
        .clk (clk),
        .rst (rst)
    );
 
    always 
    begin
        #5 
        clk = ~clk;
    end
 
    initial begin
        rst = 0; 
        clk = 1;                    
        
        #46
        rst = 1;                       
 
        repeat(40) @(negedge clk);
 
        $finish;
    end
 

endmodule
