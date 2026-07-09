`timescale 1ps/1ps 

module alu_tb;

    reg [7:0] A, B;
    reg [2:0] sel;

    wire [7:0] result;
    wire carry_flag, zero, sign;

    alu uut (
        .A(A),
        .B(B),
        .sel(sel),
        .result(result),
        .carry_flag(carry_flag),
        .zero(zero),
        .sign(sign)
    );

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, uut);

        // Test addition
        A = 8'b00001111; B = 8'b00000001; sel = 3'b000; #10;
        A = 8'b11111111; B = 8'b00000001; sel = 3'b000; #10;

        // Test subtraction
        A = 8'b00001111; B = 8'b00000001; sel = 3'b001; #10;
        A = 8'b00000000; B = 8'b00000001; sel = 3'b001; #10;
        A = 8'b00000001; B = 8'b00000001; sel = 3'b001; #10;

        // Test AND
        A = 8'b11001100; B = 8'b10101010; sel = 3'b010; #10;

        // Test OR
        A = 8'b11001100; B = 8'b10101010; sel = 3'b011; #10;

        // Test XOR
        A = 8'b11001100; B = 8'b10101010; sel = 3'b100; #10;

        // Test NOT
        A = 8'b11001100; sel = 3'b101; #10;

        // Test left shift
        A = 8'b00001111; sel = 3'b110; #10;

        // Test right shift
        A = 8'b11110000; sel = 3'b111; #10;

        $finish;
    end

endmodule