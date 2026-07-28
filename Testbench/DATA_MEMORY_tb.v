`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 01:36:54
// Design Name: 
// Module Name: DATA_MEMORY_tb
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


module DATA_MEMORY_tb();
    
    reg         clk;
    reg         rst;
    reg         WE;
    reg         RE;
    reg  [31:0] A;
    reg  [31:0] WD;
    wire [31:0] RD;
 
    DATA_MEMORY dut (
        .clk (clk),
        .rst (rst),
        .WE  (WE),
        .RE  (RE),
        .A   (A),
        .WD  (WD),
        .RD  (RD)
    );
 
    
    always #5 clk = ~clk;

    initial begin
        clk = 1;
        rst = 0; 
        WE = 1'b0; 
        RE = 1'b0; 
        A = 32'd0; 
        WD = 32'd0;
        
        #5;
        rst = 1;
 
    
        WE = 1; RE = 0;
        A  = 32'h0000_0000;  WD = 32'hDEAD_BEEF;   
        
        #10
        A  = 32'h0000_0004;  WD = 32'hCAFE_BABE; 
        
        #10
        A  = 32'h0000_0008;  WD = 32'h1234_5678;  
        
        #10
        WE = 0;
 
  
        RE = 1;
        A  = 32'h0000_0000;                         
        
        #10
        A  = 32'h0000_0004;                         
        
        #10
        A  = 32'h0000_0008;                         
        
        #10
        RE = 0;
 
        WE = 0;
        A  = 32'h0000_0010;  WD = 32'h0000_0005;   
        
        #10 
        A  = 32'h0000_0014;  WD = 32'hFFFF_FFFF; 
        
        #10
        A  = 32'h0000_0018;  WD = 32'h0000_0000;   
        
        #10
 
      
        A  = 32'h0000_0020;  WD = 32'h0000_000A;  
        
        #10
        A  = 32'h0000_0024;  WD = 32'h0000_000A;   
        
        #10
        A  = 32'h0000_0028;  WD = 32'h0000_000B;
        
        #10
    
        A  = 32'h0000_1FFC;  WD = 32'h0000_0008;  
        
        #10
        A  = 32'h0000_1FF8;  WD = 32'h0000_0018; 
        
        #10
        $finish;
    end
 
endmodule
