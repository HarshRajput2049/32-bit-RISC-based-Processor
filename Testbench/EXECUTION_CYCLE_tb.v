`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 01:45:09
// Design Name: 
// Module Name: EXECUTION_CYCLE_tb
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


module EXECUTION_CYCLE_tb();
    
    reg clk, rst;
    reg RegWriteE, MemWriteE, MemReadE, JumpE, BranchE, ALUSrcE;
    reg [31:0] PCE, PCPlus4E, RD1E, RD2E, ImmExtE;
    reg [4:0]  RdE;
    reg [1:0]  ResultSrcE;
    reg [2:0]  ALUControlE;

    wire RegWriteM, MemWriteM, MemReadM;
    wire PCSrcE;
    wire [1:0]  ResultSrcM;
    wire [31:0] ALUResultM, WriteDataM, PCPlus4M;
    wire [4:0]  RdM;
    wire [31:0] PCTargetE;
    

    EXECUTION_CYCLE dut(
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
        .PCSrcE(PCSrcE)
    );

    always 
    begin
        #5 
        clk = ~clk;
    end
    
    initial begin
        clk = 1;
        rst = 0;
        RD1E=0; RD2E=0; ImmExtE=0; PCE=0; PCPlus4E=0;
        RdE=0; RegWriteE=0; MemWriteE=0; MemReadE=0;
        JumpE=0; BranchE=0; ALUSrcE=0;
        ResultSrcE=0; ALUControlE=0;
        
        #10
        rst = 1;

        // TEST 1: ADD
        RD1E=32'd10; RD2E=32'd20; ImmExtE=32'd0;
        PCE=32'h100; PCPlus4E=32'h104; RdE=5'd3;
        RegWriteE=1; MemWriteE=0; MemReadE=0;
        JumpE=0; BranchE=0; ALUSrcE=0;
        ResultSrcE=2'b00; ALUControlE=3'b000;
        
        #10
        // TEST 2: SUB beq taken
        RD1E=32'd5; RD2E=32'd5; ImmExtE=32'd8;
        PCE=32'h200; PCPlus4E=32'h204; RdE=5'd0;
        RegWriteE=0; MemWriteE=0; MemReadE=0;
        JumpE=0; BranchE=1; ALUSrcE=0;
        ResultSrcE=2'b00; ALUControlE=3'b001;
        
        #10
        // TEST 3: SUB beq not taken
        RD1E=32'd5; RD2E=32'd9; ImmExtE=32'd8;
        PCE=32'h200; PCPlus4E=32'h204; RdE=5'd0;
        RegWriteE=0; MemWriteE=0; MemReadE=0;
        JumpE=0; BranchE=1; ALUSrcE=0;
        ResultSrcE=2'b00; ALUControlE=3'b001;
        
        #10
        // TEST 4: LW
        RD1E=32'd100; RD2E=32'd0; ImmExtE=32'd4;
        PCE=32'h300; PCPlus4E=32'h304; RdE=5'd7;
        RegWriteE=1; MemWriteE=0; MemReadE=1;
        JumpE=0; BranchE=0; ALUSrcE=1;
        ResultSrcE=2'b01; ALUControlE=3'b000;
        
        #10
        // TEST 5: SW
        RD1E=32'd100; RD2E=32'hDEADBEEF; ImmExtE=32'd4;
        PCE=32'h400; PCPlus4E=32'h404; RdE=5'd0;
        RegWriteE=0; MemWriteE=1; MemReadE=0;
        JumpE=0; BranchE=0; ALUSrcE=1;
        ResultSrcE=2'b00; ALUControlE=3'b000;
        
        #10
        // TEST 6: SLT rs1 < rs2
        RD1E=32'd3; RD2E=32'd7; ImmExtE=32'd0;
        PCE=32'h500; PCPlus4E=32'h504; RdE=5'd2;
        RegWriteE=1; MemWriteE=0; MemReadE=0;
        JumpE=0; BranchE=0; ALUSrcE=0;
        ResultSrcE=2'b00; ALUControlE=3'b101;
        
        #10
        // TEST 7: SLT rs1 >= rs2
        RD1E=32'd7; RD2E=32'd3; ImmExtE=32'd0;
        PCE=32'h500; PCPlus4E=32'h504; RdE=5'd2;
        RegWriteE=1; MemWriteE=0; MemReadE=0;
        JumpE=0; BranchE=0; ALUSrcE=0;
        ResultSrcE=2'b00; ALUControlE=3'b101;
        
        #10
        // TEST 8: JUMP
        RD1E=32'd0; RD2E=32'd0; ImmExtE=32'd16;
        PCE=32'h600; PCPlus4E=32'h604; RdE=5'd1;
        RegWriteE=1; MemWriteE=0; MemReadE=0;
        JumpE=1; BranchE=0; ALUSrcE=0;
        ResultSrcE=2'b10; ALUControlE=3'b000;
        
        #10
        $finish;
    end

endmodule
