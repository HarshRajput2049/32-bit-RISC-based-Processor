`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 02:37:40
// Design Name: 
// Module Name: MEMORY_CYCLE_tb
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


module MEMORY_CYCLE_tb();

    reg clk, rst;
 
    // MEM stage inputs
    reg RegWriteM, MemWriteM, MemReadM;
    reg  [1:0]  ResultSrcM;
    reg  [31:0] ALUResultM;
    reg  [31:0] WriteDataM;
    reg  [31:0] PCPlus4M;
    reg  [4:0]  RdM;
 
    // WB stage outputs
    wire RegWriteW;
    wire [4:0]  RdW;
    wire [1:0]  ResultSrcW;
    wire [31:0] PCPlus4W;
    wire [31:0] ReadDataW;
    wire [31:0] ALUResultW;
 
    MEMORY_CYCLE dut (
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
 
    always
    begin   
        #5 
        clk = ~clk;
    end

    initial begin
        clk = 1;
        rst = 0;
        RegWriteM  = 0; MemWriteM  = 0; MemReadM   = 0;
        ResultSrcM = 2'b00;
        ALUResultM = 32'd0; WriteDataM = 32'd0; PCPlus4M   = 32'd0;
        RdM = 5'd0;
        
        #5
        rst = 1;
 
        // R-type : ADD x3, x1, x2
        // No memory access. ALU result forwarded to WB.
        // RegWrite=1, MemWrite=0, MemRead=0, ResultSrc=00
     
        RegWriteM = 1;   MemWriteM = 0;   MemReadM = 0;
        ResultSrcM = 2'b00;                  // WB uses ALUResult
        ALUResultM = 32'h0000_0005;          // ADD result = 5
        WriteDataM = 32'h0000_0032;          // not used
        PCPlus4M   = 32'h0000_0008;          // PC+4
        RdM        = 5'd3;                   // destination = x3
        
        #10
 
        // R-type : SUB x5, x4, x2
        ALUResultM = 32'hFFFF_FFFE;          // SUB result = -2 (2's complement)
        PCPlus4M   = 32'h0000_000C;
        RdM        = 5'd5;
        
        #10
 
        // R-type : AND x6, x1, x2
        ALUResultM = 32'h0000_00FF;
        PCPlus4M   = 32'h0000_0010;
        RdM        = 5'd6;
        
        #10

        // S-type : SW x2, 0(x1)
        // MemWrite=1, RegWrite=0, MemRead=0
        // ALUResult = effective address, WriteData = rs2

        RegWriteM  = 0;   MemWriteM  = 1;   MemReadM   = 0;
        ResultSrcM = 2'b00;                  // irrelevant (no WB)
        ALUResultM = 32'h0000_0000;          // store address
        WriteDataM = 32'hDEAD_BEEF;          // rs2 value
        PCPlus4M   = 32'h0000_0024;
        RdM        = 5'd0;                   // no destination
        
        #10
 
        // SW x3, 4(x1)
        ALUResultM = 32'h0000_0004;
        WriteDataM = 32'hCAFE_BABE;
        PCPlus4M   = 32'h0000_0028;
        
        #10
 
        // SW x4, 8(x1)
        ALUResultM = 32'h0000_0008;
        WriteDataM = 32'h1234_5678;
        PCPlus4M   = 32'h0000_002C;
        
        #10
 
        // I-type : ADDI x2, x1, 10
        // Pure ALU, no memory. ResultSrc=00
       
        RegWriteM  = 1;   MemWriteM  = 0;   MemReadM   = 0;
        ResultSrcM = 2'b00;
        ALUResultM = 32'h0000_000A;          // x1 + 10
        WriteDataM = 32'h0000_0045;         // not used
        PCPlus4M   = 32'h0000_0014;
        RdM        = 5'd2;
        
        #10

        // I-type : LW x5, 0(x1)
        // MemRead=1, ResultSrc=01 (use ReadData)
        // ALUResult = effective address

        RegWriteM  = 1;   MemWriteM  = 0;   MemReadM   = 1;
        ResultSrcM = 2'b01;                  // WB uses ReadData
        ALUResultM = 32'h0000_0000;          // effective address
        WriteDataM = 32'h0000_0096;
        PCPlus4M   = 32'h0000_0018;
        RdM        = 5'd5;
        
        #10
 
        // LW x6, 4(x1)
        ALUResultM = 32'h0000_0004;
        PCPlus4M   = 32'h0000_001C;
        RdM        = 5'd6;
        
        #10
 
        // LW x7, 8(x1)
        ALUResultM = 32'h0000_0008;
        PCPlus4M   = 32'h0000_0020;
        RdM        = 5'd7;
        
        #10

        // B-type : BEQ x1, x2, label
        // No memory access, no WB. ALU sets zero flag 
        //  No reg writeback.
     
        RegWriteM  = 0;   MemWriteM  = 0;   MemReadM   = 0;
        ResultSrcM = 2'b00;
        ALUResultM = 32'h0000_0056;          
        WriteDataM = 32'h0000_0500;
        PCPlus4M   = 32'h0000_0030;
        RdM        = 5'd0;
        
        #10

        // J-type : JAL x1, offset
        // No memory access. ResultSrc=10 (WB uses PCPlus4
        // as return address into rd). RegWrite=1.
  
        RegWriteM  = 1;   MemWriteM  = 0;   MemReadM   = 0;
        ResultSrcM = 2'b10;                  // WB uses PCPlus4 (return addr)
        ALUResultM = 32'h0000_0050;          // not valid
        WriteDataM = 32'h0000_0000;
        PCPlus4M   = 32'h0000_0038;          // return address → rd
        RdM        = 5'd1;                   // x1 = ra (return address reg)
        
        #10
 
        $finish;
    end

endmodule
