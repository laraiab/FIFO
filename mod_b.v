`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 14:46:03
// Design Name: 
// Module Name: mod_b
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


module mod_b(
input clk,rst,input [7:0] datain, output reg [7:0] dataout,output reg rdebl
    );
    
    parameter idle = 2'b00;
    parameter s1 = 2'b01;
    parameter data_state = 2'b10;
    reg [1:0] ps,ns;
    
    always@(posedge clk)
      begin 
      if(rst)
      ps<=idle;
      else
      ps<=ns;
      end
      
      always@(*)
        begin
        ns=ps;
        rdebl=0;
        
        case(ps)
        idle : begin
        ns=s1;
        rdebl=0;
        end
        
        s1:begin
        ns=data_state;
        rdebl=0;
        end
         
        data_state: begin
        ns<=idle;
        rdebl=1;
        end
        
        default : begin
        ns = idle;
        rdebl=0;
        end
        endcase
        end
        
        
        
        always@(posedge clk)
         begin
         if(rst)
         dataout<=0;
         
         else if (rdebl)
         dataout<=datain;
         
         end
         
        
        
   
endmodule
