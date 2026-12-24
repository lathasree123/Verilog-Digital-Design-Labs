module t_flip_flop (
    input clk,
    input rst_n,
    input t,
    output wire q,
    output wire qb
);
    wire d_in;

    // XOR gate logic to generate the next state for the D input
    assign d_in = t ^ q;

    // Structural instantiation of the D Flip-Flop
    D_flip_flop dff_inst (
        .clk(clk),
        .rst_n(rst_n),
        .d(d_in),
        .q(q),
        .qb(qb)
    );

endmodule

