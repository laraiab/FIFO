`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 14:00:12
// Design Name: 
// Module Name: FIFO_tb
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


module FIFO_tb(

    ); 
    reg clk,rst;
    
    reg [7:0] datain_top;
    wire [7:0] dataout_top; 
    
     
     
     top_FIFO dut(clk,rst,datain_top,dataout_top);
     
     always#5 clk = ~clk;
     
     initial 
     begin
     rst=1;
     clk=0;
     
     datain_top=0;
     
   
     
     #10;
     
     rst=0;
    
     datain_top=8'd5;
     #20;
     
    
     datain_top=8'd10;
     #20;
     
     datain_top=8'd50;
     
    
     #100;
     $finish;
     end
     

endmodule


