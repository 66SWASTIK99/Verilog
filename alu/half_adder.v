`timescale 1ps/1ps

module half_adder (
    input a, b,
    output s, c

    );

    assign s = a ^ b;
    assign c = a & b;

endmodule