module encoderpriority_8_3_tb;

    reg  [7:0] din;
    wire [2:0] dout;
    wire       valid;
    
    // Loop variable
    integer i;

    // Instantiate Device Under Test (DUT)
    encoderpriority_8_3 uut (
        .din(din),
        .dout(dout),
        .valid(valid)
    );

    // Reusable task to apply stimulus and verify results
    task check_encoder(input [7:0] t_din, input [2:0] exp_dout, input exp_valid);
        begin
            din = t_din;
            #10; // Wait for combinational logic propagation
            if ((dout === exp_dout) && (valid === exp_valid)) begin
                // Optional: Uncomment the line below to see every single iteration log
               $display("[PASS] din=8'b%b -> dout=%b valid=%b", din, dout, valid);
            end else begin
                $display("[FAIL] din=8'b%b -> Expected: dout=%b valid=%b | Got: dout=%b valid=%b", 
                         din, exp_dout, exp_valid, dout, valid);
            end
        end
    endtask

    // Helper functions to calculate expected values algorithmically
    function [2:0] get_expected_dout(input [7:0] vector);
        begin
            if      (vector[7]) get_expected_dout = 3'b111;
            else if (vector[6]) get_expected_dout = 3'b110;
            else if (vector[5]) get_expected_dout = 3'b101;
            else if (vector[4]) get_expected_dout = 3'b100;
            else if (vector[3]) get_expected_dout = 3'b011;
            else if (vector[2]) get_expected_dout = 3'b010;
            else if (vector[1]) get_expected_dout = 3'b001;
            else                get_expected_dout = 3'b000;
        end
    endfunction

    function get_expected_valid(input [7:0] vector);
        begin
            get_expected_valid = (vector != 8'b00000000);
        end
    endfunction

    initial begin
        $display("Starting Exhaustive Loop-Based Testbench...");
        $display("Iterating through all 256 combinations...");
        $display("---------------------------------------------------------");

        // Loop through every possible 8-bit input value
        for (i = 0; i < 256; i = i + 1) begin
            check_encoder(
                i[7:0], 
                get_expected_dout(i[7:0]), 
                get_expected_valid(i[7:0])
            );
        end

        $display("---------------------------------------------------------");
        $display("Testbench Completed. If no [FAIL] lines appeared above, your RTL is 100%% correct!");
        $finish;
    end

endmodule

