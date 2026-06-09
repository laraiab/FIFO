`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 14:45:47
// Design Name: 
// Module Name: mod_a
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


module mod_a(input[7:0] datain,input clk,rst,output reg [7:0]dataout,reg wrebl

    );
    
    always@(posedge clk)
      begin
      if(rst)begin
        dataout<= 0;
        wrebl=0;
        end
        else begin
        dataout<=datain;
        wrebl=1;
        end
        end
endmodule
