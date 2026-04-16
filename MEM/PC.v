//D FF with N bits
module PC #( 
parameter SIZE=32
)(input [SIZE-1:0] D, 
input clk, 
output reg [SIZE-1:0] Q
);
	initial begin
		 Q=0;
	end
	always @ (posedge clk)
	begin
	Q=D;
	end
endmodule