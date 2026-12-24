`timescale 1ns / 1ps

module fifo_16x8_tb;

    // Inputs to the UUT (Unit Under Test)
    reg clock;
    reg reset_n;
    reg [7:0] data_in;
    reg read_n;
    reg write_n;

    // Outputs from the UUT
    wire [7:0] data_out;
    wire full;
    wire empty;

    // Instantiate the Unit Under Test (UUT)
    fifo_16x8 uut (
        .clock(clock), 
        .reset_n(reset_n), 
        .data_in(data_in), 
        .read_n(read_n), 
        .write_n(write_n), 
        .data_out(data_out), 
        .full(full), 
        .empty(empty)
    );

    // 1. Clock Generator (50MHz -> 20ns period)
    always begin
        #10 clock = ~clock;
    end

    // 2. Main Stimulus Block
    initial begin
        // Initialize Inputs
        clock = 0;
        reset_n = 0;
        data_in = 0;
        read_n = 1;  // Idle (active low)
        write_n = 1; // Idle (active low)

        // Wait 40ns for reset release
        #40;
        reset_n = 1;
        $display("--- Reset Released ---");

        // --- TEST CASE 1: Write 3 items ---
        $display("\n--- Test Case 1: Writing 3 items ---");
        
        @(posedge clock);
        write_n = 0; data_in = 8'hAA; // Write AA
        
        @(posedge clock);
        write_n = 0; data_in = 8'hBB; // Write BB
        
        @(posedge clock);
        write_n = 0; data_in = 8'hCC; // Write CC
        
        @(posedge clock);
        write_n = 1; // Stop writing
        #5;
        $display("FIFO Empty flag = %b, Full flag = %b", empty, full);

        // --- TEST CASE 2: Read 3 items back ---
        $display("\n--- Test Case 2: Reading 3 items ---");
        
        @(posedge clock);
        read_n = 0; // Read first item
        @(posedge clock);
        $display("Read Data = %h (Expected: AA)", data_out);
        
        @(posedge clock);
        $display("Read Data = %h (Expected: BB)", data_out);
        
        @(posedge clock);
        $display("Read Data = %h (Expected: CC)", data_out);
        
        read_n = 1; // Stop reading
        #5;
        $display("FIFO Empty flag = %b, Full flag = %b", empty, full);

        // --- TEST CASE 3: Fill the FIFO up to Full ---
        $display("\n--- Test Case 3: Filling FIFO completely ---");
        write_n = 0;
        
        // Loop 16 times to completely fill it
        begin : fill_loop
            integer i;
            for (i = 0; i < 16; i = i + 1) begin
                data_in = i;
                @(posedge clock);
            end
        end
        write_n = 1; // Stop writing
        #5;
        $display("FIFO Empty flag = %b, Full flag = %b (Expected Full=1)", empty, full);

        // --- TEST CASE 4: Simultaneous Read and Write ---
        $display("\n--- Test Case 4: Simultaneous Read and Write ---");
        // Read out one item while writing a new one (8'hFF)
        @(posedge clock);
        read_n = 0;
        write_n = 0;
        data_in = 8'hFF;
        
        @(posedge clock);
        read_n = 1;
        write_n = 1;
        #5;
        $display("Read Data during simultaneous op = %h", data_out);
        $display("FIFO Full flag after simultaneous op = %b", full);

        // End Simulation
        #100;
        $display("\n--- Simulation Finished ---");
        $finish;
    end
      
endmodule

