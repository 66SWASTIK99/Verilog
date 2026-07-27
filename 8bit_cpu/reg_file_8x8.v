`timescale 1ps/1ps

module register_file (
    input  wire       clk,
    input  wire       rst,
    input  wire [2:0] read_reg1,
    input  wire [2:0] read_reg2,
    input  wire [2:0] write_reg,
    input  wire       write_enable,
    input  wire [7:0] write_data,
    output wire [7:0] regout1,
    output wire [7:0] regout2
);

    reg [7:0] regs [0:7];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1)
                regs[i] <= 8'b0;
        end else if (write_enable) begin
            regs[write_reg] <= write_data;
        end
    end

    assign regout1 = regs[read_reg1];
    assign regout2 = regs[read_reg2];

endmodule