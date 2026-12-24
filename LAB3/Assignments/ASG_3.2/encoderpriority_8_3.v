module encoderpriority_8_3 (
    input  wire [7:0] din,
    output wire [2:0] dout,
    output wire       valid
);

    // Valid flag is high if any bit in the input vector is high
    assign valid = |din;

    // Dataflow cascade using the conditional operator (? :) to enforce priority
    assign dout = (din[7]) ? 3'b111 :
                  (din[6]) ? 3'b110 :
                  (din[5]) ? 3'b101 :
                  (din[4]) ? 3'b100 :
                  (din[3]) ? 3'b011 :
                  (din[2]) ? 3'b010 :
                  (din[1]) ? 3'b001 : 3'b000;

endmodule

