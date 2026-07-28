`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 06:35:47
// Design Name: 
// Module Name: MEMORY_CYCLE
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


module MEMORY_CYCLE(
    input clk, rst,
    input RegWriteM, MemWriteM, MemReadM,
    input [1:0] ResultSrcM,
    input [31:0] ALUResultM,
    input [31:0] WriteDataM, PCPlus4M,
    input [4:0] RdM,
    output reg RegWriteW,
    output reg [4:0] RdW,
    output reg [1:0] ResultSrcW,
    output reg [31:0] PCPlus4W, ReadDataW, ALUResultW
    );
    
    wire [31:0] ReadData;
    
    DATA_MEMORY DATA_MEMORY(
        .clk(clk), 
        .rst(rst), 
        .WE(MemWriteM),
        .RE(MemReadM),
        .A(ALUResultM),
        .WD(WriteDataM),
        .RD(ReadData)
    );
    
    always@(negedge clk)
    begin
        if(rst==0) begin
            RegWriteW <= 1'b0;
            RdW <= 5'b00000;
            ResultSrcW <= 2'b00;
            PCPlus4W <= 32'd0; 
            ReadDataW <= 32'd0;
            ALUResultW <= 32'd0;
        end
        else begin
            RegWriteW <= RegWriteM;
            RdW <= RdM;
            ResultSrcW <= ResultSrcM;
            PCPlus4W <= PCPlus4M; 
            ReadDataW <= ReadData;
            ALUResultW <= ALUResultM;
        end
    end
endmodule
