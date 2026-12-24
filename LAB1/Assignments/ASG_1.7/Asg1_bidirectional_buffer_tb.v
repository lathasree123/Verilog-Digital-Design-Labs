`timescale 1ns/1ps
module Asg1_bidirectional_buffer_tb;

    reg dir, enable;
    reg drive_a, drive_b;
    wire port_a, port_b;

    // Conditional driving for simulation
    assign port_a = (dir || !enable) ? drive_a : 1'bz;
    assign port_b = (!dir || !enable) ? drive_b : 1'bz;

    // DUT instantiation
    Asg1_bidirectional_buffer uut (
        .port_a(port_a),
        .port_b(port_b),
        .dir(dir),
        .enable(enable)
    );

    initial begin
        $monitor("T=%0t | dir=%b enable=%b | A=%b B=%b", $time, dir, enable, port_a, port_b);

        // Case 1: A ? B transfer
        enable = 1; dir = 1; drive_a = 1; drive_b = 1'bz;
        #10 drive_a = 0;

        // Case 2: B ? A transfer
        dir = 0; drive_b = 1; drive_a = 1'bz;
        #10 drive_b = 0;

        // Case 3: Disable buffer (both high-Z)
        enable = 0; drive_a = 1; drive_b = 0;
        #10;

        // Case 4: Toggle direction while enabled
        enable = 1; dir = 1; drive_a = 1;
        #5 dir = 0; drive_b = 1; drive_a = 1'bz;
        #10;

        $finish;
    end

endmodule

