`timescale 1ps/1ps

module nx1_mux_tb;

    parameter n = 35;
    parameter no_select = $clog2(n);

    reg  [7:0] x [0:n-1];
    reg  [no_select-1:0] sel;
    wire [7:0] y;

    integer i;

    nx1_mux #(
        .n(n),
        .no_select(no_select)
    ) uut (
        .x(x),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("nx1_mux.vcd");
        $dumpvars(0, uut);

        for (i = 0; i < n; i = i + 1)
            x[i] = i;

        $monitor("Time = %0t | sel=%b | y=%b", $time, sel, y);

        for (i = 0; i < n; i = i + 1) begin
            sel = i;
            #10;
        end

        $finish;
    end

endmodule