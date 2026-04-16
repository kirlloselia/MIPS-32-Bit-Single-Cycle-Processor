//mem tb 
//input [31:0] write_data, input [SIZE-1:0] wr_addr, rd_addr1, rd_addr2, input wr_en, clk, output reg [31:0] rd_data1, rd_data2
`timescale 1ns/1ps
module memunit_tb();
	//clk
	parameter clk_prd =10;
	reg clk =0;
	always #(clk_prd/2) clk = ~clk;
	//intialize
	parameter SIZE=32;
	localparam H=1<< SIZE;
	reg [31:0] write_data; reg [SIZE-1:0] wr_addr, rd_addr1/*, rd_addr2*/; reg wr_en, rd_en; wire [7:0] rd_data1/*, rd_data2*/;
	memunit #(SIZE) dut (write_data, wr_addr, rd_addr1/*, rd_addr2*/, wr_en, rd_en, clk, rd_data1/*, rd_data2*/);
	//start tb
	initial begin
		//#9;
		write_data = 55; wr_addr= H-1; rd_addr1= H-1; /*rd_addr2= 0;*/ wr_en=1; rd_en=1; #10;
		wr_addr= 0 ;wr_en=1; #10;
		rd_en=0; rd_addr1=0; #10;
	end
endmodule