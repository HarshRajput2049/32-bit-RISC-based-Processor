`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 15:59:04
// Design Name: 
// Module Name: ALU_DECODER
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


// Note that it should be funct7_6 instead of 5 but I didn't change beacuse i had to change whole code
module ALU_DECODER(
    input [1:0] ALUOp,
    input Op_5, funct7_5,
    input [2:0] funct3,
    output reg [2:0] ALUControlD
    );
    
    wire [1:0] concatenation;
    
    assign concatenation = {Op_5, funct7_5};
    
    always@(*)
    begin
        case(ALUOp)
            2'b00 : ALUControlD = 3'b000;   // Add - for I, J or S type
            2'b01 : ALUControlD = 3'b001;   // Sub - for B type
            2'b10 : begin                   // For R type
                case(funct3)
                    3'b000 : ALUControlD = (concatenation == 2'b11)? 3'b001 : 3'b000;   // Sub or Add  
                    3'b010 : ALUControlD = 3'b101;          // Set less than
                    3'b110 : ALUControlD = 3'b011;          // Or
                    3'b111 : ALUControlD = 3'b010;          // And
                    default : ALUControlD = 3'b000;
                endcase
            end
            default : ALUControlD = 3'b000;
        endcase
    end
    
endmodule
