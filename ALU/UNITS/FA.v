module FA (A, B,Cin, F, Cout);
input A, B, Cin;
output F,Cout;
assign F = A^B^Cin;
assign Cout = (A&B) | (A&Cin) | (Cin&B);
endmodule