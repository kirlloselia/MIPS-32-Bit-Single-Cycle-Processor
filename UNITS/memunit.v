//memory/reg Simple_Dual_Port 32Bit
module memunit #(
	parameter SIZE=7	//byte address
)(
	input [31:0] write_data, input [SIZE-1:0] wr_addr, rd_addr, input wr_en, rd_en, clk, 
	//output reg [31:0] rd_data0, rd_data1, rd_data2, rd_data3,
	output reg [31:0] rd_data
);
	localparam H = 1 << SIZE;	//Height Value
	reg [31:0] memA [H-1:0];
	always @(*) begin				//read from mem
		if (rd_en) begin
			rd_data = memA[rd_addr];
		end
		else begin
			rd_data=32'bx;
		end
	end
	always @(posedge clk) begin	//write to mem
		if(wr_en)
		memA[wr_addr] <= write_data;
		//else;
	end

endmodule