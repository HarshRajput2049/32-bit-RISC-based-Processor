`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.06.2026 16:32:08
// Design Name: 
// Module Name: FETCH_CYCLE_tb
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


module FETCH_CYCLE_tb(

    );
    
    reg PCSrcE, clk = 1'b1, rst;
    reg [31:0] PCTargetE;
    wire [31:0] PCD, InstrD, PCPlus4D;
    
    FETCH_CYCLE dut (
        .PCSrcE(PCSrcE),
        .clk(clk),
        .rst(rst),
        .PCTargetE(PCTargetE),
        .InstrD(InstrD),
        .PCD(PCD),
        .PCPlus4D(PCPlus4D)
    );
    
    always 
    begin
        #50
        clk = ~clk;
        
    end
    
    initial 
    begin
        rst = 1'b0;
        #200
        rst = 1'b1;
        PCSrcE = 1'b0;
        PCTargetE = 32'h00000000;
        
        #500
        $stop;
    end
    
endmodule
