module asg1_2x4decoder_with_enable_tb;
    reg a;
    reg b;
    reg enable;
    wire [3:0] y;

    // Instantiate the module with enable
    asg1_2x4decoder_with_enable DUT (
        .a(a),
        .b(b),
        .enable(enable),
        .y(y)
    );

    initial begin
        $display("Time\t Enable\t Input_A\t Input_B\t Output_Y[3:0]");
        $display("-------------------------------------------------------------");
        $monitor("%0t ns\t   %b\t   %b\t\t   %b\t\t    %b", $time, enable, a, b, y);

        // --- TEST PHASE 1: Decoder Disabled (Outputs must stay 0000) ---
        enable = 0; 
        a = 0; b = 0; #10;
        a = 1; b = 1; #10; // Even with inputs high, output should be 0000

        // --- TEST PHASE 2: Decoder Enabled (Normal operation) ---
        enable = 1; 
        a = 0; b = 0; #10; // Expect y = 0001
        a = 0; b = 1; #10; // Expect y = 0010
        a = 1; b = 0; #10; // Expect y = 0100
        a = 1; b = 1; #10; // Expect y = 1000

        $finish;
    end
endmodule

