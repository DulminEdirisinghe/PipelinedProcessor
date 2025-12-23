`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2025 03:36:33 PM
// Design Name: 
// Module Name: top_tb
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


module top_tb();
    
    reg clk;
    reg rst;
    
    Pipeline_top uut(
        .clk(clk),
        .rst(rst)
    );
    
    initial begin 
        clk =0;
        rst =1;
     #1 rst = 0;
     #10 rst =1;
    end
    
    always #5 clk = ~clk;
    
    
endmodule
