module clock_buffer (
    input  wire clk_in,
    input  wire enable,
    output wire [3:0] clk_out
);

    // Assign input clock to all outputs when enabled
    // A small buffer delay (e.g., 1 time unit) mimics real hardware behavior
    assign clk_out[0] = enable ? clk_in : 1'b0;
    assign clk_out[1] = enable ? clk_in : 1'b0;
    assign clk_out[2] = enable ? clk_in : 1'b0;
    assign clk_out[3] = enable ? clk_in : 1'b0;

endmodule

