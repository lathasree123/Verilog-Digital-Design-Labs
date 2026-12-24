`timescale 1ns / 1ps

module tb_clock_buffer;

    // Signals
    reg clk_in;
    reg enable;
    wire [3:0] clk_out;

    // Instantiate the Unit Under Test (UUT)
    clock_buffer uut (
        .clk_in(clk_in),
        .enable(enable),
        .clk_out(clk_out)
    );

    // Generate input clock: 10ns period (100 MHz frequency)
    always #5 clk_in = ~clk_in;

    // Define a Task to drive the enable signal for a specific duration
    task drive_enable(input reg en_val, input integer duration);
        begin
            enable = en_val;
            #duration;
        end
    endtask

    // Stimulus process using the task
    initial begin
        // Initialize signals
        clk_in = 0;
        enable = 0;

        // Monitor changes in the console
        $monitor("Time=%0t | enable=%b | clk_in=%b | clk_out=%b", 
                 $time, enable, clk_in, clk_out);

        // Scenario 1: Keep buffer disabled for 20ns
        drive_enable(1'b0, 20);

        // Scenario 2: Enable buffer for 40ns
        drive_enable(1'b1, 40);

        // Scenario 3: Disable buffer again for 20ns
        drive_enable(1'b0, 20);

        // End simulation
        $finish;
    end

endmodule

