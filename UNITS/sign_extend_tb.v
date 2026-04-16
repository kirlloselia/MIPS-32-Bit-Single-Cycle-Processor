`timescale 1ns/1ps
/*module sign_extend_tb (
);
	parameter width = 16;
    reg [width-1:0] data;
    wire [(width<<1)-1:0] e_data;
    sign_extend #(
        width
    ) dut (
        .data(data), .e_data(e_data)
    );
    initial begin
        data=7; #10;
        data=(1<<15); #10;
    end
endmodule
*/


module sign_extend_tb (
);
	parameter width = 16;
	parameter widthT = 32;
    reg [width-1:0] data;
    wire [widthT-1:0] e_data;
    sign_extend #(
        width, widthT
    ) dut (
        .data(data), .e_data(e_data)
    );
    initial begin
        data=7; #10;
        data=(1<<15); #10;
    end
endmodule