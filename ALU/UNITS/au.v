module au # (
    parameter size = 32
) (
    input [size-1:0] A, B, 
    input Bneg,
    output [size-1:0] f
    //output Cout
);
    wire [size:0] c;
    assign c[0] = Bneg;
    //assign Cout = c[size];
    generate
        genvar i;
        for (i = 0; i<size; i=i+1) begin: au
            FA FA0(
                A[i], (B[i] ^ Bneg), c[i], f[i], c[i+1]
            );
        end
    endgenerate
endmodule