`timescale 1ps/1ps

module eight_bit_fa(
    input [7:0] a, b,
    input cin,
    output [7:0] s,
    output cout
);

wire [8:0] carry;

assign carry[0] = cin;

genvar i;

generate
    for(i = 0; i < 8; i = i + 1) begin : FA_STAGE
        full_adder FA (
            .a(a[i]),
            .b(b[i]),
            .cin(carry[i]),
            .s(s[i]),
            .cout(carry[i+1])
        );
    end
endgenerate

assign cout = carry[8];

endmodule