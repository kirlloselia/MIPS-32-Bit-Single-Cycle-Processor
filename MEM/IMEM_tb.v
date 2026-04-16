`timescale 1ns/1ps
module IMEM_tb (
);
    //clk
    parameter clk_prd =10;
	reg clk =0;
	always #(clk_prd/2) clk = ~clk;
    //i/o
    reg [31:0] write_data, wr_addr, rd_addr;
    reg wr_en, rd_en; 
	wire [31:0] rd_data;
    //inst
    IMEM dut (
        write_data, wr_addr, rd_addr, wr_en, rd_en, clk, rd_data
    );
    //tb
    initial begin
        wr_en=0;
        write_data=0;
        wr_addr=0;
        rd_addr=0; rd_en=1; #10;
        rd_addr=4; rd_en=0; #10;
        rd_addr=4; rd_en=1; #10;
        rd_addr=8; rd_en=1; #10;
    end

endmodule