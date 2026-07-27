`timescale 1ps/1ps

module cpu_tb;

    reg clk;
    reg rst;
    wire [7:0] alu_result;
    wire [7:0] pc_out;

    cpu uut (
        .clk        (clk),
        .rst        (rst),
        .alu_result (alu_result),
        .pc_out     (pc_out)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, uut);
    end

    initial begin
        clk = 0;
        rst = 1;
        #12 rst = 0;
        #100 $finish;
    end

    initial begin
        $monitor("t=%0t, pc=%0d, alu_result=%0d", $time, pc_out, alu_result);
    end

endmodule