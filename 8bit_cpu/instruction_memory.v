module instruction_memory (
    input  wire [7:0] pc,
    output wire [15:0] inst
);

    reg [15:0] mem [0:255];

    initial begin
        $readmemh("program.hex", mem);
    end

    assign inst = mem[pc];

endmodule