`timescale 1ns/1ps

module mod_n_counter_tb;

    parameter N = 10;
    parameter WIDTH = 4;

    reg clk;
    reg reset;

    wire [WIDTH-1:0] q;

    // Instantiate MOD-N Counter
    mod_n_counter #(
        .N(N),
        .WIDTH(WIDTH)
    ) uut (
        .clk(clk),
        .reset(reset),
        .q(q)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Test sequence
    initial begin
        $dumpfile("mod_n_counter.vcd");
        $dumpvars(0, mod_n_counter_tb);

        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        #120;

        reset = 1;
        #10;

        reset = 0;
        #50;

        $finish;
    end

    // Display output
    initial begin
        $monitor("Time = %0t | Reset = %b | Count = %d",
                 $time, reset, q);
    end

endmodule