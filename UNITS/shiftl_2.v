module shiftl_2 # (
    parameter width=32
)(
    input [width-1:0] data,
    output [width-1:0] s_data
);
    assign s_data = {data[width-3:0], {2{1'b0}}};
endmodule