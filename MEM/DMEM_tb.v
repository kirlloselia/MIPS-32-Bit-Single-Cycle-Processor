`timescale 1ns/1ps
module DMEM_tb (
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
    DMEM dut (
        write_data, wr_addr, rd_addr, wr_en, rd_en, clk, rd_data
    );
    //tb
    initial begin #5;
        rd_addr=0; rd_en=1;  
        wr_addr=0; wr_en=1;
        write_data=32'h09CA_0050; #10;
        rd_addr=1; 
        wr_addr=1; 
        write_data=32'h09CA_0050; #10;

    end

endmodule