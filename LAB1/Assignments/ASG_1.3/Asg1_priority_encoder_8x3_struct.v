module Asg1_priority_encoder_8x3_struct (
    input  wire [7:0] d, // 8-bit Input lines (d[7] is highest priority)
    output wire [2:0] y, // 3-bit Encoded Binary Output
    output wire       v  // Valid bit (1 if any input is active)
);

    // Inverted internal signals for priority masking
    wire d6_n, d5_n, d4_n, d2_n;
    not u_not6 (d6_n, d[6]);
    not u_not5 (d5_n, d[5]);
    not u_not4 (d4_n, d[4]);
    not u_not2 (d2_n, d[2]);

    // Intermediate terms for Y[1]
    wire y1_t1, y1_t2;
    and u_y1_t1 (y1_t1, d5_n, d4_n, d[3]);
    and u_y1_t2 (y1_t2, d5_n, d4_n, d[2]);

    // Intermediate terms for Y[0]
    wire y0_t1, y0_t2, y0_t3;
    and u_y0_t1 (y0_t1, d6_n, d[5]);
    and u_y0_t2 (y0_t2, d6_n, d4_n, d[3]);
    and u_y0_t3 (y0_t3, d6_n, d4_n, d2_n, d[1]);

    // Final Output Gate Instantiations
    or u_or_y2 (y[2], d[7], d[6], d[5], d[4]);
    or u_or_y1 (y[1], d[7], d[6], y1_t1, y1_t2);
    or u_or_y0 (y[0], d[7], y0_t1, y0_t2, y0_t3);
    
    // Valid bit logic (high if any input bit is 1)
    or u_or_v  (v, d[7], d[6], d[5], d[4], d[3], d[2], d[1], d[0]);

endmodule

