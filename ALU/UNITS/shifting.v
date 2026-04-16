module shifting #(
    parameter size =32
) (
    input signed [size-1:0] B,
	 input [4:0] shamt,
    input [1:0] sel,
    output reg [size-1:0] s_f
);
    always @(*) begin
        case (sel)
            2'b10: s_f = B << shamt;  // sll
            2'b01: s_f = B >> shamt;  // srl
            2'b11: s_f = B >>> shamt; // sra
            default: s_f = 32'bx;      // alu result
        endcase
    end
endmodule