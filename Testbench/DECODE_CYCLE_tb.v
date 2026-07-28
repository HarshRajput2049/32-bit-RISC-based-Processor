`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 01:25:02
// Design Name: 
// Module Name: DECODE_CYCLE_tb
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


module DECODE_CYCLE_tb();

    reg clk,rst;
    reg [31:0] PCD, InstrD, PCPlus4D, ResultW;
    reg RegWriteW;
    reg [4:0] RdW;

    wire [31:0] PCE, PCPlus4E, RD1E, RD2E, ImmExtE;
    wire [4:0] RdE;
    wire RegWriteE, MemWriteE, MemReadE, JumpE, BranchE, ALUSrcE;

    wire [1:0] ResultSrcE;
    wire [2:0] ALUControlE;

    DECODE_CYCLE dut(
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
        .ALUControlE(ALUControlE)
    );

    always 
    begin
        #50 
        clk = ~clk;
    end

    initial begin

        clk = 1'b1;
        rst = 1'b0;
    
        PCD = 0;
        PCPlus4D = 0;
        InstrD = 0;
    
        ResultW = 0;
        RegWriteW = 0;
        RdW = 0;

        #200;
        rst = 1;
    
        // write x1 = 5
        ResultW = 32'd5;
        RdW = 5'd1;
        RegWriteW = 1;
    
        #100;

        // addi x2,x1,10
        // imm=10 rs1=1 funct3=000 rd=2 opcode=0010011
        InstrD = 32'h00A08113;
    
        PCD = 32'h1000;
        PCPlus4D = 32'h1004;
    
        #200;
        $finish;
    end

endmodule
