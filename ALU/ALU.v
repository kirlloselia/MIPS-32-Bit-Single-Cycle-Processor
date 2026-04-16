module ALU #(
    parameter size = 32
) (
    input signed [size-1:0] A, B,
    input [3:0] sel,
    input [4:0] shamt,  //shifting
    output [size-1:0] F,
    output N, C, V, Z   //flags
);
  wire [size:0] c;
  assign c[0] = sel[2];
  //flags
  assign C= c[size];
  assign V = c[size-1] ^ c[size];
  assign N = F[size-1];
  assign Z = ~|F;
  wire [size-1:0] result, shift;
  wire less, result31;
  //assign result31 = alu_bit[size-1].f.fa;
  assign less = result31 ^ V;
  generate
    genvar i;
    for (i = 0; i < size; i=i+1) begin: alu
       if (i!=size-1) begin
        alu_bit f(
            .A (A[i]), .B (B[i]), .Cin (c[i]), .less ((i ? 1'b0:less)), .load ((i<(size>>1) ? 1'b0 : B[(i-(size>>1))])),
            .sel (sel),
            .f (result[i]), 
            .cout (c[i+1]),
				    .fa()
        );
       end
       else begin
        alu_bit f(
            .A (A[i]), .B (B[i]), .Cin (c[i]), .less ((i ? 1'b0:less)), .load ((i<(size>>1) ? 1'b0 : B[(i-(size>>1))])),
            .sel (sel),
            .f (result[i]), 
            .cout (c[i+1]),
				    .fa(result31)
        );
       end
    end
  endgenerate

  //select between shift and result
   shifting sh0 (
    .B (B),
    .shamt (shamt),
    .sel (sel[1:0]),
    .s_f (shift)
   );
   assign F = (sel[3] & sel[2]) ? shift : result;


endmodule
/*
alu_bit (
    input A, B, Cin, less, load,
    input [3:0] sel,
    output reg f, 
	output cout
);
*/
/*
input signed [size-1:0] B,
	input [4:0] shamt,
    input [1:0] sel,
    output reg s_f
    */