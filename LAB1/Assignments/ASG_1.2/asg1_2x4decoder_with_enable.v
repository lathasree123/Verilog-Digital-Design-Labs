module asg1_2x4decoder_with_enable(
    input a, b, enable,
    output [3:0] y
);
    // Every output gate now requires the 'enable' pin to be high (1) to activate
    assign y[0] = (~a & ~b & enable);
    assign y[1] = (~a &  b & enable);
    assign y[2] = ( a & ~b & enable);
    assign y[3] = ( a &  b & enable);
endmodule

