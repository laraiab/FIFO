`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.06.2026 20:21:38
// Design Name: 
// Module Name: FIFO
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


module FIFO(
input clk,rst,wrebl,rdebl,input [7:0] datain, output reg [7:0] dataout,
output full,empty


    );
    
    reg [2:0] wrptr;// these will tell next mem location by incrmting
    reg [2:0] rdptr;// same
    integer i;
    reg [7:0]mem[0:7];
    
    always@(posedge clk)
       begin
       if(rst)begin
       for(i=0 ; i<8 ; i=i+1)
       mem[i]<=0;
       wrptr<=0;
       rdptr<=0;
       dataout<=8'd0;
       
       end
       
       else if(wrebl==1&&full==0)
       begin
       mem[wrptr]<= datain;
       wrptr <= wrptr + 1'b1;
       end
       
       else if(rdebl==1&& !empty)
       begin
       dataout <= mem[rdptr];
       rdptr<= rdptr +1'b1;
       end
       end
       
       assign full=((wrptr +1'b1)==rdptr) ;// it tells no free space left to store new data internal register full =1 no new data is written ;prevent old data to be overwritten,full=0 writing is aloowed
       assign empty= (wrptr==rdptr);// it tells whrher any data left to read ,empty =1 whn nboth rd,wr become equal;empty =0 aloowed to read
       
       
         // f=0,e=0// alow to read and write
         //f=0,e=1// alow to write but not read
         // f=1,e=0// allowr to rwead ,but not write
         // f=1,e=1// can not happnd bcz no data can enter no read can further hpn
endmodule
