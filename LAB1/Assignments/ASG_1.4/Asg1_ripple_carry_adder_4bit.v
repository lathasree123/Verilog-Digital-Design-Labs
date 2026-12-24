// Module: full_adder_1bit
// Abstraction: Dataflow Model (Boolean Expressions)
module full_adder_1bit (
    input  A,
    input  B,
    input  Cin,
    output S,
    output Cout
);

    // Continuous assignment using explicit Boolean expressions
    assign S    = A ^ B ^ Cin;
    assign Cout = (A & B) | (Cin & (A ^ B));

endmodule





// Module: ripple_carry_adder_4bit
// Description: Structural 4-bit Ripple Carry Adder using 1-bit Full Adders
module Asg1_ripple_carry_adder_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input        Cin,
    output [3:0] S,
    output       Cout
);

    // Intermediate carry wires between stages
    wire c1, c2, c3;

    // Instantiate Full Adder for Bit 0
    full_adder_1bit fa0 (
        .A(A[0]), .B(B[0]), .Cin(Cin), .S(S[0]), .Cout(c1)
    );

    // Instantiate Full Adder for Bit 1
    full_adder_1bit fa1 (
        .A(A[1]), .B(B[1]), .Cin(c1), .S(S[1]), .Cout(c2)
    );

    // Instantiate Full Adder for Bit 2
    full_adder_1bit fa2 (
        .A(A[2]), .B(B[2]), .Cin(c2), .S(S[2]), .Cout(c3)
    );

    // Instantiate Full Adder for Bit 3
    full_adder_1bit fa3 (
        .A(A[3]), .B(B[3]), .Cin(c3), .S(S[3]), .Cout(Cout)
    );

endmodule

