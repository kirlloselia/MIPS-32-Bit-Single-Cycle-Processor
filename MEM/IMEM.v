//memory/reg Simple_Dual_Port 32Bit
//rd_addr is byte address, memory is word, thus divide rd_addr by 4
module IMEM #(
	parameter SIZE=7	//word address
)(
	input [31:0] write_data, input [31:0] wr_addr, rd_addr, input wr_en, rd_en, clk, 
	output reg [31:0] rd_data
);
	localparam H = 1 << SIZE;	//Height Value
	reg [31:0] memA [H-1:0];
	//intializing
	initial begin
	//
		memA[0]<={32'h8c080000};			//LW $t0, 0x0000 ($zero)
		memA[1]<={32'h8c090004};			//LW $t1, 0x0004 ($zero)
		memA[2]<={32'h01095020};			//ADD $t2, $t0, $t1
		memA[3]<={32'h01285822};			//SUB $t3, $t1, $t0
		memA[4]<={32'h01096024};			//AND $t4, $t0, $t1
		memA[5]<={32'h01096825};			//OR $t5, $t0, $t1
		memA[6]<={32'h01097026};			//XOR $t6, $t0, $t1
		memA[7]<={32'h00087840};			//sll $t7, $t0, 1
		memA[8]<={32'h0009c042};			//srl $t8, $t1, 1
		memA[9]<={32'h0109c82a};			//SLT $t9, $t0, $t1
		memA[10]<={32'h21100003};			//ADDI $s0, $t0, 0x0003
		memA[11]<={32'h31110003};			//andi $s1, $t0, 0x3
		memA[12]<={32'h35120008};			//ori $s2, $t0, 0x8
		memA[13]<={32'h39130009};			//xori $s3, $t0, 0x9
		memA[14]<={32'h3c140000};			//lui $s4, 0x0
		memA[15]<={32'h11090002};			//beq $t0, $t1, skip
		memA[16]<={32'h01008020};			//add $s0, $t0, $0
      memA[17]<={32'h11090001};				//beq $t0, $t1, Label
      memA[18]<={32'h012a4020};				//skip: add $t0, $t1, $t
      memA[19]<={32'h08000015};				//Label: j Exit
		memA[20]<={32'h012a4025};			//or $t0, $t1, $t2
	//
	/*/
		memA[0]<={32'h20080000};	//addi $t0, $0, 0
		memA[1]<={32'h20090005};	//addi $t1, $0, 5
		memA[2]<={32'h292a0004};	//slti $t2, $t1, 4
		memA[3]<={32'h3c080003};	//lui $t0, 3
		*/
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