`timescale 1ns / 1ps

module Asg1_Fulladder1bit_tb;

    // 1. Declare internal signals for stimulus and monitoring
    reg  a_tb;
    reg  b_tb;
    reg  cin_tb;
    wire sum_tb;
    wire cout_tb;

    // Iterator variable for stimulus generation loop
    integer i;

    // 2. Instantiate the Design Under Test (DUT) using named port mapping
    Asg1_Fulladder_1bit uut (
        .a   (a_tb),
        .b   (b_tb),
        .cin (cin_tb),
        .sum (sum_tb),
        .cout(cout_tb)
    );

    // 3. Generate Stimulus
    initial begin
        // Print header for console readability
        $display("Time\t A B Cin | Sum Cout");
        $display("------------------------");
        
        // Loop through all 8 binary states (000 to 111)
        for (i = 0; i < 8; i = i + 1) begin
            {a_tb, b_tb, cin_tb} = i; // Unpack iterator bits into test vectors
            #10;                      // Wait 10 time units for outputs to settle
            
            // Log results to console window
            $display("%0dns\t %b %b  %b  |  %b    %b", $time, a_tb, b_tb, cin_tb, sum_tb, cout_tb);
        end

        // End simulation safely
        $finish;
    end

endmodule
