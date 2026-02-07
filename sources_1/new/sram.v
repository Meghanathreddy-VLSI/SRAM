`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.01.2026 07:01:08
// Design Name: 
// Module Name: sram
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


module sram(input clk,rst,wen,input [10:0] datain,input[6:0] addr,output reg[10:0] dataout);

    reg[255:0] mem[0:255];
    integer i;
    always@(posedge clk) begin
      if(rst) begin
       dataout<=0;
       for(i=0;i<256;i=i+1)
       mem[i]<=0;
       
      end 
      else if(wen)
      mem[addr]<=datain;
      else
      dataout<=mem[addr];
      end
endmodule
