`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 16:49:12
// Design Name: 
// Module Name: Pipline_top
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


module Pipline_top(
    input clk, rst
    );
    
    wire PCSrcE, RegWriteW, RegWriteE, RegWriteM;
    wire [31:0] PCTargetE, InstrD, PCD, PCE, PCPlus4D, PCPlus4E, ResultW;
    wire [31:0] PCPlus4M, PCPlus4W;
    wire [4:0] RdW, RdE, RdM;
    wire [31:0] RD1E, RD2E, ImmExtE;
    wire MemWriteE, MemWriteM, MemReadE, MemReadM;
    wire JumpE, BranchE, ALUSrcE;
    wire [1:0] ResultSrcE, ResultSrcM, ResultSrcW;
    wire [2:0] ALUControlE;
    wire [31:0] ALUResultM, ALUResultW, WriteDataM;
    wire [31:0] ReadDataW;
    wire ResultSrc0;
    wire [4:0] Rs1E, Rs2E, Rs1D, Rs2D;
    wire StallF, StallD, FlushD, FlushE;
    wire [1:0] ForwardAE, ForwardBE;
    wire [4:0] Rs_1E, Rs_2E;
    
    FETCH_CYCLE FETCH(
        .PCSrcE(PCSrcE), 
        .clk(clk), 
        .rst(rst),
        .PCTargetE(PCTargetE),
        .InstrD(InstrD), 
        .PCD(PCD), 
        .PCPlus4D(PCPlus4D),
        .StallF(StallF), 
        .StallD(StallD), 
        .FlushD(FlushD)
    );
    
    DECODE_CYCLE DECODE(
        .clk(clk), 
        .rst(rst),
        .PCD(PCD), 
        .InstrD(InstrD), 
        .PCPlus4D(PCPlus4D), 
        .ResultW(ResultW),
        .RegWriteW(RegWriteW), 
        .RdW(RdW),
        .PCE(PCE), 
        .PCPlus4E(PCPlus4E), 
        .RD1E(RD1E), 
        .RD2E(RD2E), 
        .ImmExtE(ImmExtE),
        .RdE(RdE),
        .RegWriteE(RegWriteE), 
        .MemWriteE(MemWriteE), 
        .MemReadE(MemReadE), 
        .JumpE(JumpE), 
        .BranchE(BranchE), 
        .ALUSrcE(ALUSrcE),
        .ResultSrcE(ResultSrcE),
        .ALUControlE(ALUControlE),
        .Rs1D(Rs1D), 
        .Rs2D(Rs2D),
        .Rs1E(Rs_1E), 
        .Rs2E(Rs_2E),
        .FlushE(FlushE) 
    );
    
    EXECUTION_CYCLE EXECUTE(
        .clk(clk), 
        .rst(rst),
        .PCE(PCE), 
        .PCPlus4E(PCPlus4E), 
        .RD1E(RD1E), 
        .RD2E(RD2E), 
        .ImmExtE(ImmExtE),
        .RdE(RdE),
        .RegWriteE(RegWriteE), 
        .MemWriteE(MemWriteE), 
        .MemReadE(MemReadE), 
        .JumpE(JumpE), 
        .BranchE(BranchE), 
        .ALUSrcE(ALUSrcE),
        .ResultSrcE(ResultSrcE),
        .ALUControlE(ALUControlE),
        .RegWriteM(RegWriteM), 
        .MemWriteM(MemWriteM), 
        .MemReadM(MemReadM),
        .ResultSrcM(ResultSrcM),
        .ALUResultM(ALUResultM),
        .WriteDataM(WriteDataM), 
        .PCPlus4M(PCPlus4M),
        .RdM(RdM),
        .PCTargetE(PCTargetE),
        .PCSrcE(PCSrcE),
        .ForwardAE(ForwardAE),
        .ForwardBE(ForwardBE),
        .ResultW(ResultW),
        .Rs_1E(Rs_1E), 
        .Rs_2E(Rs_2E),
        .Rs1E(Rs1E),
        .Rs2E(Rs2E),
        .ResultSrcE0(ResultSrc0)
    );
    
    MEMORY_CYCLE MEMORY(
        .clk(clk), 
        .rst(rst),
        .RegWriteM(RegWriteM), 
        .MemWriteM(MemWriteM), 
        .MemReadM(MemReadM),
        .ResultSrcM(ResultSrcM),
        .ALUResultM(ALUResultM),
        .WriteDataM(WriteDataM), 
        .PCPlus4M(PCPlus4M),
        .RdM(RdM),
        .RegWriteW(RegWriteW),
        .RdW(RdW),
        .ResultSrcW(ResultSrcW),
        .PCPlus4W(PCPlus4W), 
        .ReadDataW(ReadDataW), 
        .ALUResultW(ALUResultW)
    );
    
    WRITEBACK_CYCLE WRITEBACK(
        .ResultSrcW(ResultSrcW),
        .PCPlus4W(PCPlus4W), 
        .ReadDataW(ReadDataW), 
        .ALUResultW(ALUResultW),
        .ResultW(ResultW)
    );
    
    HAZARD_UNIT HAZARD_UNIT(
        .RegWriteW(RegWriteW), 
        .RegWriteM(RegWriteM), 
        .ResultSrc0(ResultSrc0), 
        .PCSrcE(PCSrcE),
        .RdW(RdW), 
        .RdM(RdM),
        .Rs1E(Rs1E), 
        .Rs2E(Rs2E), 
        .RdE(RdE),
        .Rs1D(Rs1D), 
        .Rs2D(Rs2D),
        .StallF(StallF), 
        .StallD(StallD), 
        .FlushD(FlushD), 
        .FlushE(FlushE),
        .ForwardAE(ForwardAE), 
        .ForwardBE(ForwardBE)
    );
    
endmodule
