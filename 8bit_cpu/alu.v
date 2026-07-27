`timescale 1ps/1ps

module alu (
    input  wire [7:0] operand1,
    input  wire [7:0] operand2,
    input  wire [2:0] alu_op,
    output reg  [7:0] result
);

    localparam ADD = 3'b000;
    localparam SUB = 3'b001;
    localparam AND_OP = 3'b010;
    localparam OR_OP  = 3'b011;
    localparam XOR_OP = 3'b100;
    localparam INC = 3'b101;
    localparam DEC = 3'b110;
    localparam CMP = 3'b111;

    always @(*) begin
        case (alu_op)
            ADD:    result = operand2 + operand1;
            SUB:    result = operand2 - operand1;
            AND_OP: result = operand2 & operand1;
            OR_OP:  result = operand2 | operand1;
            XOR_OP: result = operand2 ^ operand1;
            INC:    result = operand2 + 8'd1;
            DEC:    result = operand2 - 8'd1;
            CMP:    result = operand2 - operand1;
            default: result = 8'b0;
        endcase
    end

endmodule