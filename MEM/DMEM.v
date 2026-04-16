//memory/reg Simple_Dual_Port 32Bit
//rd_addr is byte address, memory is word, thus divide rd_addr by 4
module DMEM #(
	parameter SIZE=7	//word address
)(
	input [31:0] write_data, input [31:0] wr_addr, rd_addr, input wr_en, rd_en, clk, 
	output reg [31:0] rd_data
);
	localparam H = 1 << SIZE;	//Height Value
	reg [31:0] memA [H-1:0];
	//intializing
	initial begin
		memA[0]<={32'h00000005};
		memA[1]<={32'h00000007};
		memA[2]<={32'h0000000C};
	end
	always @(*) begin				//read from mem
		if (rd_en) begin
			rd_data = memA[rd_addr[31:2]];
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