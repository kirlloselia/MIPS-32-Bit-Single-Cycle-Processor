module alu_bit (
    input A, B, Cin, less, load,
    input [3:0] sel,
    output reg f, 
	 output cout, fa
);
	wire Bsel;
	assign Bsel = sel[2]^B;
	FA FA0 (A, Bsel, Cin, fa, cout);
	wire [2:0] mux_sel;
	assign mux_sel = {sel[3], sel[1:0]};
   always @(*) begin
    case (mux_sel)
        3'b000: f = A&B;	//and
        3'b001: f = A|B;	//or
		  3'b101: f=A^B;	//xor
        3'b010: begin	//add, sub
            f = fa;
        end 
        3'b011: f = less;	//slt
        3'b100: f=~(A|B);	//nor
        3'b111: f=load;	//lui
        default: f=1'bx;
    endcase
   end 
endmodule

//(A, B,Cin, F, Cout)