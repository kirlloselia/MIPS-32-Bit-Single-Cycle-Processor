/*module sign_extend #(
    parameter width=16
) (
    input [width-1:0] data, 
    output [(width<<1)-1:0] e_data
);
    assign e_data = {{16{data [width-1]}}, data};
endmodule
*/

module sign_extend #(
    parameter width=16, widthT=32
) (
    input [width-1:0] data, 
    output [widthT-1:0] e_data
);
    assign e_data = {{(widthT-width){data [width-1]}}, data};
endmodule