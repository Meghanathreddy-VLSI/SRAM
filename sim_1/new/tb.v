`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.01.2026 07:13:36
// Design Name: 
// Module Name: tb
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


module tb;
reg clk,rst,wen;
reg [6:0] addr;
reg [10:0] datain;
wire [10:0] dataout;
 sram dut(.clk(clk),.rst(rst),.wen(wen),.addr(addr),.datain(datain),.dataout(dataout));
 initial begin
 clk=0;
 forever #5 clk=~clk;
 end
 initial begin
 $monitor($time,("clk=%0d,rst=%0d,wen=%0d,addr=%0d,datain=%0d,dataout=%0d"),clk,rst,wen,addr,datain,dataout);
 rst=1;addr=0;
 #9 rst=0;datain=11'd230;addr=7'd9;wen=1;
 #9 addr=7'd9;wen=0;
 #100 $finish;
 end
    
endmodule
