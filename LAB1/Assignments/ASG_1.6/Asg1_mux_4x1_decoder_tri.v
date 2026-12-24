// 1. 2-to-4 Decoder Component
module decoder_2x4 (
    input  wire [1:0] in,
    output reg  [3:0] out
);
    always @(*) begin
        case (in)
            2'b00:   out = 4'b0001;
            2'b01:   out = 4'b0010;
            2'b10:   out = 4'b0100;
            2'b11:   out = 4'b1000;
            default: out = 4'b0000;
        endcase
    end
endmodule

// 2. Tri-State Buffer Component
module tristate_buf (
    input  wire in,
    input  wire en,
    output wire out
);
    // If enabled, route input to output. Otherwise, keep output high-impedance.
    assign out = (en) ? in : 1'bz;
endmodule

// 3. Top-Level 4x1 Mux Structure
module Asg1_mux_4x1_decoder_tri (
    input  wire [3:0] d,    // 4 Data inputs (d[0]=D0, d[1]=D1, etc.)
    input  wire [1:0] sel,  // 2 Select inputs
    output wire       y     // Single Mux Output
);

    wire [3:0] dec_out;     // Internal connection: Decoder to Buffer enables

    // Instantiate the 2-to-4 Decoder
    decoder_2x4 dec0 (
        .in(sel),
        .out(dec_out)
    );

    // Instantiate 4 Tri-state Buffers driving the shared output line 'y'
    tristate_buf tb0 (.in(d[0]), .en(dec_out[0]), .out(y));
    tristate_buf tb1 (.in(d[1]), .en(dec_out[1]), .out(y));
    tristate_buf tb2 (.in(d[2]), .en(dec_out[2]), .out(y));
    tristate_buf tb3 (.in(d[3]), .en(dec_out[3]), .out(y));

endmodule

