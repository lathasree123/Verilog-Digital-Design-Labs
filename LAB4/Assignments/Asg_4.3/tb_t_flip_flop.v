module tb_t_flip_flop;
    reg clk;
    reg rst_n;
    reg t;
    wire q;
    wire qb;

    // Instantiate the T Flip-Flop Unit Under Test (UUT)
    t_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .t(t),
        .q(q),
        .qb(qb)
    );

    // Clock generation (Period = 10ns)
    always #5 clk = ~clk;

    initial begin
        // Monitor changes
        $monitor("Time=%0t | rst_n=%b | T=%b | Q=%b Qb=%b", $time, rst_n, t, q, qb);

        // System Initialization
        clk = 0;
        rst_n = 0;
        t = 0;
        #12;          // Release reset shortly after the falling edge
        rst_n = 1;

        // Scenario 1: Hold State (T=0) -> Q should remain 0
        t = 0;
        #10;

        // Scenario 2: Toggle State (T=1) -> Q should invert to 1
        t = 1;
        #10;

        // Scenario 3: Toggle State (T=1) -> Q should invert to 0
        t = 1;
        #10;

        // Scenario 4: Hold State (T=0) -> Q should remain 0
        t = 0;
        #10;

        // Scenario 5: Toggle State (T=1) -> Q should invert to 1
        t = 1;
        #10;

        // Asynchronous reset verification
        #2;
        rst_n = 0;   // Assert reset mid-cycle
        #5;
        rst_n = 1;   // Release reset
        #10;

        $finish;
    end
endmodule

