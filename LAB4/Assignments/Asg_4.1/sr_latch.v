module sr_latch (
    input S,
    input R,
    output Q,
    output Qb
);
    // Gate-level instantiation of NOR gates
    nor n1 (Q, R, Qb);
    nor n2 (Qb, S, Q);

endmodule

