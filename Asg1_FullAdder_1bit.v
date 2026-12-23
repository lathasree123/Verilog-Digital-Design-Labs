//======================================================
// 1-bit Full Adder - Dataflow Modeling
//======================================================
module Asg1_Fulladder_1bit (
    input  wire a,       // First input bit
    input  wire b,       // Second input bit
    input  wire cin,     // Carry input
    output wire sum,     // Sum output
    output wire cout     // Carry output
);

    // Dataflow modeling using assign statements
    assign sum  = a ^ b ^ cin;                  // XOR for sum
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry logic

endmodule

