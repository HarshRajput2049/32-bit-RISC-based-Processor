`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 02:40:36
// Design Name: 
// Module Name: MAIN_DECODER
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


module MAIN_DECODER(
    input [6:0] Op,
    output reg RegWriteD, ALUSrcD, MemWriteD, MemReadD, BranchD, JumpD,
    output reg [1:0] ImmSrcD, ALUOp, ResultSrcD
    );
    
    always@(*)
    begin 
        RegWriteD = 1'b0;
        ALUSrcD = 1'b0;
        MemWriteD = 1'b0;
        MemReadD = 1'b0;
        BranchD = 1'b0;
        JumpD = 1'b0;
        ImmSrcD = 2'b00;
        ALUOp = 2'b00;
        ResultSrcD = 2'b00;
        
        case(Op) 
            7'b0110011 : begin          // R-Type
                RegWriteD = 1'b1;
                ALUSrcD = 1'b0;
                MemWriteD = 1'b0;
                MemReadD = 1'b0;
                BranchD = 1'b0;
                JumpD = 1'b0;
                ImmSrcD = 2'b00;
                ALUOp = 2'b10;
                ResultSrcD = 2'b00;
            end
            7'b0010011 : begin          // I-Type (addi)
                RegWriteD = 1'b1;
                ALUSrcD = 1'b1;
                MemWriteD = 1'b0;
                MemReadD = 1'b0;
                BranchD = 1'b0;
                JumpD = 1'b0;
                ImmSrcD = 2'b00;
                ALUOp = 2'b10;
                ResultSrcD = 2'b00;
            end
            7'b0000011 : begin          // I-Type (lw)
                RegWriteD = 1'b1;
                ALUSrcD = 1'b1;
                MemWriteD = 1'b0;
                MemReadD = 1'b1;
                BranchD = 1'b0;
                JumpD = 1'b0;
                ImmSrcD = 2'b00;
                ALUOp = 2'b00;
                ResultSrcD = 2'b01;
            end
            7'b0100011 : begin          // S-Type (sw)
                RegWriteD = 1'b0;
                ALUSrcD = 1'b1;
                MemWriteD = 1'b1;
                MemReadD = 1'b0;
                BranchD = 1'b0;
                JumpD = 1'b0;
                ImmSrcD = 2'b01;
                ALUOp = 2'b00;
                ResultSrcD = 2'b00;
            end
            7'b1100011 : begin          // B-Type (beq)
                RegWriteD = 1'b0;
                ALUSrcD = 1'b0;
                MemWriteD = 1'b0;
                MemReadD = 1'b0;
                BranchD = 1'b1;
                JumpD = 1'b0;
                ImmSrcD = 2'b10;
                ALUOp = 2'b01;
                ResultSrcD = 2'b00;
            end
            7'b1101111 : begin          // J-Type (jal)
                RegWriteD = 1'b1;
                ALUSrcD = 1'b0;
                MemWriteD = 1'b0;
                MemReadD = 1'b0;
                BranchD = 1'b0;
                JumpD = 1'b1;
                ImmSrcD = 2'b11;
                ALUOp = 2'b01;
                ResultSrcD = 2'b10;
            end
            default : begin
                RegWriteD = 1'b0;
                ALUSrcD = 1'b0;
                MemWriteD = 1'b0;
                MemReadD = 1'b0;
                BranchD = 1'b0;
                JumpD = 1'b0;
                ImmSrcD = 2'b00;
                ALUOp = 2'b00;
                ResultSrcD = 2'b00;
            end
        endcase
    end
endmodule
