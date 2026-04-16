//MUX N-1 General Width
module mux_Nto1 #(
parameter width, N
)(
input [width-1:0] A, B, C, D, input [1:0] S, output reg [width-1:0] F
);

always @(*) begin
case(S)
2'b00: F = A;
2'b01: F = B;
2'b10: F = C;
2'b11: F = D;
//default: F=0;
endcase
end

endmodule
