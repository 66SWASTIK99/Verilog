`timescale 1ps/1ps

module nx1_mux #(
    parameter n = 35,
    parameter no_select = $clog2(n)
)(
    input       [7 : 0] x [n - 1 : 0],
    input       [no_select - 1 : 0] sel,
    output reg  [7 : 0]y
);

integer i;

always @(*) begin
    y = 8'bx;
    for (i = 0; i < n; i = i+1)
        if (i == sel) y = x[i];
end
endmodule