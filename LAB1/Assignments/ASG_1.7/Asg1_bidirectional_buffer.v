// Bidirectional Buffer RTL
module Asg1_bidirectional_buffer (
    inout  wire port_a,   // Port A
    inout  wire port_b,   // Port B
    input  wire dir,      // Direction: 1 = A?B, 0 = B?A
    input  wire enable    // Enable: 1 = active, 0 = high-Z
);

    // Drive logic based on direction and enable
    assign port_a = (enable && !dir) ? port_b : 1'bz; // B ? A
    assign port_b = (enable &&  dir) ? port_a : 1'bz; // A ? B

endmodule

