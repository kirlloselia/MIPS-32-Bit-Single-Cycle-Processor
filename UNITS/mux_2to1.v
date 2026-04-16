//MUX 2-1 General Width
module mux_2to1 #(
parameter width = 32
)(
input [width-1:0] A, B, input S, output [width-1:0] F
);
/*
always @(*) begin
case(S)
1'b0: F = A;
1'b1: F = B;
default: F=0;
endcase
end
*/
assign F = S ? B:A;
endmodule
