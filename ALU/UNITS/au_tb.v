`timescale 1ns/1ps
module au_tb (
);
    reg [31:0] A, B; 
    reg Bneg=0;
    wire [31:0] f;

    au dut (
        A, B, Bneg, f
    );
    initial begin
        A= 0; B = 4; #10;
        A=f; #10;
        A=f; #10;
        A=f; #10;
        A=f; #10;
    end
endmodule