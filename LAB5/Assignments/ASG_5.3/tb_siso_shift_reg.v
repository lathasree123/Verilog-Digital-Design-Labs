`timescale 1ns / 1ns  

module tb_siso_shift_reg;

    reg clk;
    reg rst;
    reg s_in;
    wire s_out;

    // Instantiate UUT
    siso_shift_reg uut (
        .clk(clk), 
        .rst(rst), 
        .s_in(s_in), 
        .s_out(s_out)
    );

    // Clean 100ns Clock Period (Toggles every 50ns)
    always begin
        #50 clk = ~clk;
    end

    // Task to pass bits cleanly aligned to the clock
    task send_bit;
        input bit_val;
        begin
            @(posedge clk);
            s_in = bit_val;
            #5; // 5ns setup delay so data changes safely right after the clock edge
            $display("Time: %0t ns | Input: %b | Output: %b", $time, bit_val, s_out);
        end
    endtask

    // Test sequence
    initial begin
        // File generation for viewing waveforms in GTKWave/ModelSim
        $dumpfile("simulation_waveform.vcd");
        $dumpvars(0, tb_siso_shift_reg);

        // Initialize signals
        clk = 0;
        rst = 0;
        s_in = 0;

        // Reset phase (Held for one full clock cycle)
        rst = 1;
        #100;
        rst = 0;
        
        $display("--- Starting Shift Register Test ---");

        // Feeding 4 bits: 1, 1, 0, 1
        send_bit(1'b1); // Handled at 105ns
        send_bit(1'b1); // Handled at 205ns
        send_bit(1'b0); // Handled at 305ns
        send_bit(1'b1); // Handled at 405ns

        $display("--- Flushing out stored bits ---");
        // Push 0s through to read the output stream clearly
        send_bit(1'b0); // 505ns
        send_bit(1'b0); // 605ns
        send_bit(1'b0); // 705ns
        send_bit(1'b0); // 805ns

        #100;
        $finish;
    end
      
endmodule

