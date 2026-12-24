`timescale 1ns / 1ps

module Asg1_ripple_carry_adder_4bit_tb;

    // Inputs to the Unit Under Test (UUT)
    reg [3:0] A;
    reg [3:0] B;
    reg Cin;

    // Outputs from the Unit Under Test (UUT)
    wire [3:0] S;
    wire Cout;

    // Instantiate the 4-bit Ripple Carry Adder
    Asg1_ripple_carry_adder_4bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .S(S),
        .Cout(Cout)
    );

    // Stimulus block
    initial begin
        // Monitor outputs to print updates in the console
        $monitor("Time=%0dns | Cin=%b | A=%d (bin:%b) | B=%d (bin:%b) | Sum=%d (bin:%b) | Cout=%b", 
                 $time, Cin, A, A, B, B, S, S, Cout);

        // --- Test Vectors ---
        
        // Test Case 1: Simple adding zeros
        A = 4'd0;  B = 4'd0;  Cin = 1'b0; #10;
        
        // Test Case 2: Simple addition without any carries
        A = 4'd3;  B = 4'd4;  Cin = 1'b0; #10;
        
        // Test Case 3: Addition with internal carry generation
        A = 4'd7;  B = 4'd1;  Cin = 1'b0; #10;
        
        // Test Case 4: Addition generating an final Cout overflow (15 + 1)
        A = 4'd15; B = 4'd1;  Cin = 1'b0; #10;
        
        // Test Case 5: Maxing out both inputs (15 + 15)
        A = 4'd15; B = 4'd15; Cin = 1'b0; #10;
        
        // Test Case 6: Verifying incoming Carry-In effect (5 + 5 + 1)
        A = 4'd5;  B = 4'd5;  Cin = 1'b1; #10;
        
        // Test Case 7: Absolute maximum scenario (15 + 15 + 1)
        A = 4'd15; B = 4'd15; Cin = 1'b1; #10;

        // End the hardware simulation run
        $finish;
    end
      
endmodule

