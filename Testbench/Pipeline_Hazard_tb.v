`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.06.2026 01:25:47
// Design Name: 
// Module Name: Pipeline_Hazard_tb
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


module Pipeline_Hazard_tb();

    reg clk;
    reg rst;

    Pipline_top dut (
        .clk (clk),
        .rst (rst)
    );

    initial clk = 1;
    always #5 clk = ~clk;
    
    initial begin

        rst = 0;
        
        repeat(5) @(negedge clk); #1;
        rst = 1;

        repeat(15) @(negedge clk);

        $finish;
    end


endmodule
