`timescale 1ps/1ps

module alu(
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] sel,

    output reg [7:0] result,
    output reg carry_flag,
    output reg zero,
    output reg sign
);

    wire [7:0] add_result;
    wire add_carry;

    wire carry_in;
    wire [7:0] B_in;

    // 8-bit ripple carry adder
    eight_bit_fa ADDER(
        .a(A),
        .b(B_in),
        .cin(carry_in),
        .s(add_result),
        .cout(add_carry)
    );

    // if (sel == 3'b001) begin
    //     assign carry_in = 1;
    //     assign B_in = ~B; // Two's complement for subtraction
    // end 
    // else begin
    //     assign carry_in = 0;
    //     assign B_in = B;
    // end

    assign carry_in = (sel == 3'b001) ? 1'b1 : 1'b0;
    assign B_in = (sel == 3'b001) ? ~B : B;

    always @(*) begin
        result = 8'b00000000;
        carry_flag = 0;
        zero = 0;
        sign = 0;

        case(sel)

            3'b000: begin
                result = add_result;
                carry_flag = add_carry;
            end

            3'b001: begin
                result = add_result;
                sign = result[7];
            end
                

            3'b010:
                result = A & B;

            3'b011:
                result = A | B;

            3'b100:
                result = A ^ B;

            3'b101:
                result = ~A;

            3'b110:
                result = A << 1;

            3'b111:
                result = A >> 1;

            default: begin
                result = 8'b00000000;
                carry_flag = 0;
            end

        endcase

        if (result == 8'b00000000)
            zero = 1;
        else
            zero = 0;

    end


endmodule