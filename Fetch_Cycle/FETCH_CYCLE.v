`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.06.2026 01:01:09
// Design Name: 
// Module Name: FETCH_CYCLE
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


module FETCH_CYCLE(
    input PCSrcE, clk, rst, StallF, StallD, FlushD,
    input [31:0] PCTargetE,
    output reg [31:0] InstrD, PCD, PCPlus4D
    );
    
    wire [31:0] PCPlus4F, PC_F;
    wire [31:0] PCF, InstrF;
    
    PC_MUX PC_MUX(
        .a(PCPlus4F),
        .b(PCTargetE),
        .s(PCSrcE),
        .f(PC_F)
    );
    
    PC_REGISTER PC_REGISTER(
        .clk(clk),
        .rst(rst),
        .en(StallF),
        .PC_NEXT(PC_F),
        .PC(PCF)
    );
    
    PC_ADDER PC_ADDER(
        .x(PCF),
        .y(32'h00000004),
        .s(PCPlus4F)
    );
    
    INSTR_MEM INSTR_MEM(
        .A(PCF),
        .rst(rst),
        .RD(InstrF)
    );
    
    always@(negedge clk)
    begin
        if((rst == 0) | (FlushD == 1)) begin
            InstrD <= 32'h00000000;
            PCD <= 32'h00000000;
            PCPlus4D <= 32'h00000000;
        end
        else if(StallD == 1) begin
            InstrD <= InstrD;
            PCD <= PCD;
            PCPlus4D <= PCPlus4D;
        end
        else begin
            InstrD <= InstrF;
            PCD <= PCF;
            PCPlus4D <= PCPlus4F;
        end
    end
    
endmodule
