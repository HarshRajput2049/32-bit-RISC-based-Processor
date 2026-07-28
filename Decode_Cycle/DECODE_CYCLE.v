`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 00:30:52
// Design Name: 
// Module Name: DECODE_CYCLE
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


module DECODE_CYCLE(
    input clk, rst, FlushE,
    input [31:0] PCD, InstrD, PCPlus4D, ResultW,
    input RegWriteW, 
    input [4:0] RdW,
    output [4:0] Rs1D, Rs2D,
    output reg [31:0] PCE, PCPlus4E, RD1E, RD2E, ImmExtE,
    output reg [4:0] RdE, Rs1E, Rs2E,
    output reg RegWriteE, MemWriteE, MemReadE, JumpE, BranchE, ALUSrcE,
    output reg [1:0] ResultSrcE,
    output reg [2:0] ALUControlE 
    );
    
    wire [31:0] PC, PCPlus4, RD1, RD2, ImmExt;
    wire [4:0] Rd;
    wire RegWrite, MemWrite, MemRead, Jump, Branch, ALUSrc;
    wire [1:0] ResultSrc;
    wire [2:0] ALUControl;
    
    wire [1:0] ImmSrc;
    
    assign PC = PCD;
    assign PCPlus4 = PCPlus4D;
    assign Rd = InstrD[11:7];
    assign Rs1D = InstrD[19:15];
    assign Rs2D = InstrD[24:20];
    
    CONTROL_UNIT CONTROL_UNIT(
        .Op(InstrD[6:0]),
        .funct7_5(InstrD[30]),
        .funct3(InstrD[14:12]),
        .RegWriteD(RegWrite),
        .ALUSrcD(ALUSrc),
        .MemWriteD(MemWrite),
        .MemReadD(MemRead),
        .BranchD(Branch),
        .JumpD(Jump),
        .ImmSrcD(ImmSrc),
        .ResultSrcD(ResultSrc),
        .ALUControlD(ALUControl)
        );
        
    REGISTER_FILE REGISTER_FILE (
        .clk(clk),
        .rst(rst),
        .WE3(RegWriteW),
        .A1(InstrD[19:15]),
        .A2(InstrD[24:20]),
        .A3(RdW),
        .WD3(ResultW),
        .RD1D(RD1),
        .RD2D(RD2)
        );
    
    EXTENDER EXTENDER(
        .InstrD(InstrD),
        .ImmSrcD(ImmSrc),
        .ImmExtD(ImmExt)
        );
    
    always@(negedge clk)
    begin
        if((rst == 0) | (FlushE == 1))begin
            PCE <= 32'h00000000;
            PCPlus4E <= 32'h00000000;
            RD1E <= 32'h00000000;
            RD2E <= 32'h00000000;
            ImmExtE <= 32'h00000000;
            RdE <= 5'b00000;
            RegWriteE <= 1'b0;
            ResultSrcE <= 2'b00;
            MemWriteE <= 1'b0;
            MemReadE <= 1'b0;
            JumpE <= 1'b0;
            BranchE <= 1'b0;
            ALUSrcE <= 1'b0;
            ALUControlE <= 3'b000; 
            Rs1E <= 5'd0;
            Rs2E <= 5'd0;
        end
        else begin
            PCE <= PC;
            PCPlus4E <= PCPlus4;
            RD1E <= RD1;
            RD2E <= RD2;
            ImmExtE <= ImmExt;
            RdE <= Rd;
            RegWriteE <= RegWrite;
            ResultSrcE <= ResultSrc;
            MemWriteE <= MemWrite;
            MemReadE <= MemRead;
            JumpE <= Jump;
            BranchE <= Branch;
            ALUSrcE <= ALUSrc;
            ALUControlE <= ALUControl;
            Rs1E <= Rs1D;
            Rs2E <= Rs2D;
        end
    end
    
endmodule
