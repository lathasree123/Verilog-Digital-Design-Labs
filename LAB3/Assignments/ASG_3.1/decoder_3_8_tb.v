module decoder_3_8_tb;

reg [2:0] in;
reg en;
wire [7:0] y;

// Instantiate the Design Under Test (DUT)
decoder_3_8 uut (
    .in(in),
    .en(en),
    .y(y)
);

initial begin
    // Monitor signals
    $monitor("Time=%0t | en=%b in=%b | y=%b", $time, en, in, y);

    // Testcase 1: Disable condition
    en = 0; in = 3'b000; #10;
    en = 0; in = 3'b101; #10;

    // Testcase 2: Enable condition - cycling through all inputs
    en = 1;
    repeat (8) begin
        #10 in = in + 1;
    end

    #10 $finish;
end

endmodule

