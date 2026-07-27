`timescale 1ps/1ps

module control_unit (
    input  wire        clk,
    input  wire        rst,
    input  wire [15:0] inst,
    output reg  [7:0]  pc,

    output wire [2:0] read_reg1,
    output wire [2:0] read_reg2,
    output wire [2:0] write_reg,
    output wire       write_enable,

    output wire [7:0] immediate,
    output wire       sel_2s_comp,
    output wire       sel_operand1,

    output wire [2:0] alu_op
);

    wire type_bit = inst[15];

    assign alu_op       = inst[14:12];
    assign write_reg    = inst[11:9];
    assign read_reg1    = inst[11:9];
    assign read_reg2    = inst[8:6];
    assign immediate    = inst[8:1];
    assign sel_2s_comp  = inst[5];
    assign sel_operand1 = type_bit;
    assign write_enable = (alu_op != 3'b111);

    always @(posedge clk or posedge rst) begin
        if (rst)
            pc <= 8'b0;
        else
            pc <= pc + 8'b1;
    end

endmodule