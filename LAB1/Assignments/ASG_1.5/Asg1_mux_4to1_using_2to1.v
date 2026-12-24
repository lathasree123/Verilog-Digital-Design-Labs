module Asg1_mux_4to1_using_2to1 (
    input [3:0] d,    // Data inputs d[0], d[1], d[2], d[3]
    input [1:0] sel,  // Select lines sel[0], sel[1]
    output out        // Final output
);
    wire w1, w2;      // Intermediate wires for lower-level mux outputs

    // First level: two 2:1 Muxes for lower and upper data pairs
    mux_2to1 mux_low  (.d0(d[0]), .d1(d[1]), .sel(sel[0]), .out(w1));
    mux_2to1 mux_high (.d0(d[2]), .d1(d[3]), .sel(sel[0]), .out(w2));

    // Second level: final 2:1 Mux controlled by the most significant select bit
    mux_2to1 mux_final (.d0(w1), .d1(w2), .sel(sel[1]), .out(out));
endmodule

// 2:1 Mux Primitive Definition
module mux_2to1 (
    input d0,
    input d1,
    input sel,
    output out
);
    assign out = sel ? d1 : d0;
endmodule
