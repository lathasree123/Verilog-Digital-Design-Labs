module sr_latch_tb;
    reg S;
    reg R;
    wire Q;
    wire Qb;

    // Instantiate the SR Latch
    sr_latch uut (
        .S(S),
        .R(R),
        .Q(Q),
        .Qb(Qb)
    );

    initial begin
        // Monitor changes
        $monitor("Time=%0t | S=%b R=%b | Q=%b Qb=%b", $time, S, R, Q, Qb);

        // Initialize inputs (Hold state)
        S = 0; R = 0;
        #10;

        // Set state
        S = 1; R = 0;
        #10;

        // Hold state
        S = 0; R = 0;
        #10;

        // Reset state
        S = 0; R = 1;
        #10;

        // Hold state
        S = 0; R = 0;
        #10;

        // Invalid/Forbidden state
        S = 1; R = 1;
        #10;

        // Return to Hold state
        S = 0; R = 0;
        #10;

        $finish;
    end
endmodule

