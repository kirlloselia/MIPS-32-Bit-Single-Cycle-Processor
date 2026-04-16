`timescale 1ns/1ps
module shiftl_2_tb (
);
	 parameter width = 32;
    reg [width-1:0] data;
    wire [width-1:0] s_data;
    shiftl_2 #(
        width
    ) dut (
        .data(data), .s_data(s_data)
    );
    initial begin
        data=7; #10;
        data=6; #10;
    end
endmodule