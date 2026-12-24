`timescale 1ns / 1ps

module Asg1_priority_encoder_tb;

    reg  [7:0] tb_d;
    wire [2:0] tb_y;
    wire       tb_v;

    // Instantiate Unit Under Test
    Asg1_priority_encoder_8x3_struct uut (
        .d(tb_d),
        .y(tb_y),
        .v(tb_v)
    );

    initial begin
        $display("Time\t\t Input(D7-D0)\t Output(Y)\t Valid(V)");
        $display("---------------------------------------------------------");
        $monitor("%0d ns\t\t %b\t\t %b\t\t %b", $time, tb_d, tb_y, tb_v);

        // Case 1: No inputs active
        tb_d = 8'b0000_0000; #10;

        // Case 2: Lowest priority active
        tb_d = 8'b0000_0001; #10;

        // Case 3: Middle priority active
        tb_d = 8'b0000_1000; #10;

        // Case 4: Highest priority active
        tb_d = 8'b1000_0000; #10;

        // Case 5: Multiple bits active (Priority test: D7 should win over D0)
        tb_d = 8'b1000_0001; #10;

        // Case 6: Multiple bits active (Priority test: D4 should win over D2 and D1)
        tb_d = 8'b0001_0110; #10;

        // Case 7: Another priority test (D6 should win over D5, D3, D0)
        tb_d = 8'b0110_1001; #10;

        $finish;
    end

endmodule

