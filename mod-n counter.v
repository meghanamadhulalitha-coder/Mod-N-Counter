// Asynchronous MOD-N Counter
// Example: MOD-10 Counter

module mod_n_counter #(
    parameter N = 10,
    parameter WIDTH = 4
)(
    input  wire clk,
    input  wire reset,
    output reg [WIDTH-1:0] q
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else if (q == N-1)
            q <= 0;
        else
            q <= q + 1'b1;
    end

endmodule