`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 00:53:49
// Design Name: 
// Module Name: EXECUTION_CYCLE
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


module EXECUTION_CYCLE(
    input clk, rst, 
    input [1:0] ForwardAE, ForwardBE,
    input [31:0] ResultW,
    input [31:0] PCE, PCPlus4E, RD1E, RD2E, ImmExtE, 
    input [4:0] Rs_1E, Rs_2E,
    input [4:0] RdE,
    input RegWriteE, MemWriteE, MemReadE, JumpE, BranchE, ALUSrcE,
    input [1:0] ResultSrcE,
    input [2:0] ALUControlE,
    output reg RegWriteM, MemWriteM, MemReadM,
    output reg [1:0] ResultSrcM,
    output reg [31:0] ALUResultM,
    output reg [31:0] WriteDataM, PCPlus4M,
    output reg [4:0] RdM, 
    output ResultSrcE0,
    output [4:0] Rs1E, Rs2E,
    output [31:0] PCTargetE,
    output PCSrcE
    );
    
    wire [31:0] SrcBE;
    wire [31:0] ALUResult;
    wire ZeroE;
    wire [31:0] Src_BE, SrcAE;
    assign Rs1E = Rs_1E;
    assign Rs2E = Rs_2E;
    assign ResultSrcE0 = ResultSrcE[0];
    
    FORWARDA_MUX FORWARDA_MUX(
        .RD1E(RD1E), 
        .ResultW(ResultW), 
        .ALUResultM(ALUResultM),
        .ForwardAE(ForwardAE),
        .Src_AE(SrcAE)
    );
    
    FORWARDB_MUX FORWARDB_MUX(
        .RD2E(RD2E), 
        .ResultW(ResultW), 
        .ALUResultM(ALUResultM),
        .ForwardBE(ForwardBE),
        .Src_BE(Src_BE)
    );
    
    EXECUTION_MUX EXECUTION_MUX(
        .RD2E(Src_BE),
        .ImmExtE(ImmExtE),
        .ALUSrcE(ALUSrcE),
        .SrcBE(SrcBE)
    );
    
    TARGETPC_ADDER TARGETPC_ADDER(
        .PCE(PCE),
        .ImmExtE(ImmExtE),
        .PCTargetE(PCTargetE)
    );
    
    ALU ALU(
        .SrcAE(SrcAE), 
        .SrcBE(SrcBE),
        .ALUControlE(ALUControlE),
        .ALUResultE(ALUResult),
        .ZeroE(ZeroE)
    );
    
    assign PCSrcE = ((ZeroE & BranchE) | JumpE);
    
    always@(negedge clk)
    begin
        if(rst == 0) begin
            RegWriteM <= 1'b0;
            MemWriteM <= 1'b0;
            MemReadM <= 1'b0;
            ResultSrcM <= 2'b00;
            ALUResultM <= 32'd0;
            WriteDataM <= 32'd0;
            PCPlus4M <= 32'd0;
            RdM <= 5'd0;
        end
        else begin
            RegWriteM <= RegWriteE;
            MemWriteM <= MemWriteE;
            MemReadM <= MemReadE;
            ResultSrcM <= ResultSrcE;
            ALUResultM <= ALUResult;
            WriteDataM <= RD2E;
            PCPlus4M <= PCPlus4E;
            RdM <= RdE;
        end
    end
    
endmodule
