`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 00:07:23
// Design Name: 
// Module Name: ALU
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


module ALU(
    input [31:0] SrcAE, SrcBE,
    input [2:0] ALUControlE,
    output reg [31:0] ALUResultE,
    output reg ZeroE
    );
    
    reg [31:0] slt;
    
    always@(*)
    begin
        ALUResultE = 32'h00000000;
        ZeroE = 1'b0;
        case(ALUControlE)
            3'b000 : ALUResultE = SrcAE + SrcBE;    // addition
            3'b001 : begin                          // subtraction
                ALUResultE = SrcAE - SrcBE; 
                if(ALUResultE == 32'h00000000)begin               
                    ZeroE = 1'b1;
                end       
            end
            3'b010 : ALUResultE = SrcAE & SrcBE;    // and
            3'b011 : ALUResultE = SrcAE | SrcBE;    // or
            3'b101 : begin                          // set less than
                slt = SrcAE - SrcBE;
                if(slt[31] == 0)begin               // means the SrcAE<SrcBE
                    ALUResultE = {31'b0, 1'b0};
                end
                else begin                          //means the SrcAE>SrcBE
                    ALUResultE = {31'b0, 1'b1};
                end
            end
            default : ALUResultE = 32'h00000000;
        endcase
    end
endmodule
