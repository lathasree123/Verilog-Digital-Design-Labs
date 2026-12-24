`timescale 1ns / 1ps

module Asg1_mux_4x1_decoder_tri_tb;

    // Inputs to UUT (Unit Under Test) declared as registers
    reg [3:0] tb_d;
    reg [1:0] tb_sel;

    // Outputs from UUT declared as wires
    wire tb_y;

    // Instantiate the Unit Under Test (UUT)
    Asg1_mux_4x1_decoder_tri uut (
        .d(tb_d),
        .sel(tb_sel),
        .y(tb_y)
    );

    initial begin
        // Provide clear text format headers in console
        $display("Time\t\t Data_In(D3-D0)\t Select\t Output(Y)");
        $display("--------------------------------------------------");
        
        // Monitor any signal changes during the test window
        $monitor("%0d ns\t\t %b\t\t %b\t\t %b", $time, tb_d, tb_sel, tb_y);

        // --- Test Scenario 1: Route D0 ---
        tb_d = 4'b1010; tb_sel = 2'b00; #10; // Expected output: d[0] = 0
        tb_d = 4'b1011; tb_sel = 2'b00; #10; // Expected output: d[0] = 1

        // --- Test Scenario 2: Route D1 ---
        tb_d = 4'b1001; tb_sel = 2'b01; #10; // Expected output: d[1] = 0
        tb_d = 4'b1011; tb_sel = 2'b01; #10; // Expected output: d[1] = 1

        // --- Test Scenario 3: Route D2 ---
        tb_d = 4'b1011; tb_sel = 2'b10; #10; // Expected output: d[2] = 0
        tb_d = 4'b1111; tb_sel = 2'b10; #10; // Expected output: d[2] = 1

        // --- Test Scenario 4: Route D3 ---
        tb_d = 4'b0111; tb_sel = 2'b11; #10; // Expected output: d[3] = 0
        tb_d = 4'b1111; tb_sel = 2'b11; #10; // Expected output: d[3] = 1

        // Finish simulation
        $finish;
    end

endmodule

