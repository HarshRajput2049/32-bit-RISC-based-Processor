`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 06:18:20
// Design Name: 
// Module Name: DATA_MEMEORY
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

module DATA_MEMORY(
    input clk, rst, WE, RE,
    input [31:0] A,
    input [31:0] WD,
    output reg [31:0] RD
    );
    
    reg [31:0] datamem [1023:0];
    integer i; 
    wire [1:0] concatenation;
    
    assign concatenation = {WE,RE};
    
    always@(*)
    begin
        case(concatenation)
                2'b00 : RD = 32'd0;
                2'b01 : RD = datamem[A[31:2]];
                2'b10 : begin
                    RD = 32'd0;
                end
                2'b11 : RD = 32'd0;
                default : RD = 32'd0;
            endcase
    end
    
    always@(posedge clk)
    begin
        if(rst == 0) begin
            for (i = 0; i < 1024; i = i + 1)
                datamem[i] <= 32'b0;
        end
        else if(concatenation == 2'b10) begin
            datamem[A[31:2]] <= WD;
        end
    end
    
    
endmodule