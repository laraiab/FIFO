`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 16:08:17
// Design Name: 
// Module Name: top_FIFO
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


module top_FIFO(input clk,rst,input [7:0] datain_top,// first ip goes in mod a,
output [7:0] dataout_top// final op of mod b

    );
    wire [7:0]dataout_temp_mod_a;// mod a op connect to fifo
    wire wrebl,rdebl,full,empty;
    wire [7:0] dataout_FIFO;// data out of fifo goes to mod b
    
    
//    mod_a mod1(datain_top,clk,rst,dataout_temp_mod_a,wrebl);
    
    
//    FIFO fifo1(clk,rst,wrebl,rdebl,dataout_temp,dataout_FIFO,full,empty);
    
    
//    mod_b mod2(clk,rst,dataout_FIFO,dataout_top,rdebl);
   mod_a mod1(
 .datain(datain_top),
 .clk(clk),
 .rst(rst),
 .dataout(dataout_temp_mod_a),
 .wrebl(wrebl)
);

FIFO fifo1(
 .clk(clk),
 .rst(rst),
 .wrebl(wrebl),
 .rdebl(rdebl),
 .datain(dataout_temp_mod_a),
 .dataout(dataout_FIFO),
 .full(full),
 .empty(empty)
);

mod_b mod2(
 .clk(clk),
 .rst(rst),
 .datain(dataout_FIFO),
 .dataout(dataout_top),
 .rdebl(rdebl)
);
endmodule
