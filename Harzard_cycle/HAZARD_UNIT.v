`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 21:21:08
// Design Name: 
// Module Name: HAZARD_UNIT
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


module HAZARD_UNIT(
    input RegWriteW, RegWriteM, ResultSrc0, PCSrcE,
    input [4:0] RdW, RdM,
    input [4:0] Rs1E, Rs2E, RdE,
    input [4:0] Rs1D, Rs2D,
    output StallF, StallD, FlushD, FlushE,
    output reg [1:0] ForwardAE, ForwardBE
    );
    
    wire lw_stall;
    
    // data hazard by forwarding 
    always@(*)
    begin
        // for 1st source register
        if (((RegWriteM && (RdM == Rs1E))&& (Rs1E!=0))) begin 
            ForwardAE = 2'b10;
        end
        else if (((RegWriteW && (RdW == Rs1E))&& (Rs1E!=0))) begin 
            ForwardAE = 2'b01;
        end
        else
            ForwardAE = 2'b00;
        
        //for 2nd source register    
        if ((RegWriteM && (RdM == Rs2E))&& (Rs2E!=0)) begin 
            ForwardBE = 2'b10;
        end
        else if (((RegWriteW && (RdW == Rs2E))&& (Rs2E!=0))) begin 
            ForwardBE = 2'b01;
        end
        else
            ForwardBE = 2'b00;
    end
    
    // load-ALU hazard by stalling(data hazard)
    assign lw_stall = (ResultSrc0 & (((Rs1D == RdE)&(Rs1D != 0))|((Rs2D == RdE)&(Rs2D != 0))));
    assign StallF = lw_stall;
    assign StallD = lw_stall;
    // here FlushE will also be generated but we will combine it with control hazard
    
    // Control hazard by flush
    assign FlushD = PCSrcE;
    assign FlushE = (PCSrcE | lw_stall);
    
endmodule
