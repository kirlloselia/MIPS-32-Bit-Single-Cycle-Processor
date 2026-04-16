//D FF with N bits
module d_ff #( 
parameter SIZE=32
)(input [SIZE-1:0] D, clk, output reg [SIZE-1:0] Q);
always @ (posedge clk)
begin
Q=D;
//Qbar=~Q;
end
endmodule