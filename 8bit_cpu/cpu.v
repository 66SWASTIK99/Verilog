// cpu.v/this is the integration of whole system at top level 

`timescale 1ps/1ps

module cpu (
    input  wire       clk,
    input  wire       rst,
    output wire [7:0] alu_result,
    output wire [7:0] pc_out
);

    wire [15:0] inst;
    wire [7:0]  pc;

    wire [2:0] read_reg1, read_reg2, write_reg, alu_op;
    wire       write_enable, sel_2s_comp, sel_operand1;
    wire [7:0] immediate;

    wire [7:0] regout1, regout2;
    wire [7:0] twos_comp_out;
    wire [7:0] mux1_out;
    wire [7:0] operand1, operand2;
    wire [7:0] alu_out;

    instruction_memory imem (
        .pc   (pc),
        .inst (inst)
    );

    control_unit cu (
        .clk          (clk),
        .rst          (rst),
        .inst         (inst),
        .pc           (pc),
        .read_reg1    (read_reg1),
        .read_reg2    (read_reg2),
        .write_reg    (write_reg),
        .write_enable (write_enable),
        .immediate    (immediate),
        .sel_2s_comp  (sel_2s_comp),
        .sel_operand1 (sel_operand1),
        .alu_op       (alu_op)
    );

    register_file rf (
        .clk          (clk),
        .rst          (rst),
        .read_reg1    (read_reg1),
        .read_reg2    (read_reg2),
        .write_reg    (write_reg),
        .write_enable (write_enable),
        .write_data   (alu_out),
        .regout1      (regout1),
        .regout2      (regout2)
    );

    assign twos_comp_out = (~regout2) + 8'b1;
    assign mux1_out       = sel_2s_comp  ? twos_comp_out : regout2;
    assign operand1       = sel_operand1 ? immediate      : mux1_out;
    assign operand2       = regout1;

    alu alu_inst (
        .operand1 (operand1),
        .operand2 (operand2),
        .alu_op   (alu_op),
        .result   (alu_out)
    );

    assign alu_result = alu_out;
    assign pc_out      = pc;

endmodule