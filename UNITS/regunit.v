//memory/reg Simple_Dual_Port 32Bit
module regunit #(
	parameter SIZE = 5
)(
	input [31:0] write_data, input [SIZE-1:0] wr_addr, rd_addr1, rd_addr2, input wr_en, clk, output reg [31:0] rd_data1, rd_data2
);
	localparam H = 1 << SIZE;
	reg [31:0] memA [H-1:0];
	initial begin
		memA[0] = 32'h0;
	end
	always @(*) begin
		rd_data1 = memA[rd_addr1];
		rd_data2 = memA[rd_addr2];
	end
	always @(posedge clk) begin
		if(wr_en)
		memA[wr_addr] <= write_data;
		else;
	end

endmodule