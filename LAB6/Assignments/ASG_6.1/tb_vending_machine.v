`timescale 1ns/1ps

module tb_vending;
    reg clk;
    reg rst;
    reg [1:0] coin;
    wire X, Y;

    vending_machine uut (
        .clk(clk), 
        .rst(rst), 
        .coin(coin), 
        .X(X), 
        .Y(Y)
    );

    // Clock generator
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        coin = 2'b00;
        #12;
        rst = 0;
        #10;

        // Sequence 1: Drop Rs 2 then Re 1 (Total = 3)
        coin = 2'b11; #10;
        coin = 2'b00; #10;
        coin = 2'b10; #10;
        coin = 2'b00; #20;

        // Sequence 2: Drop Rs 2 then Rs 2 (Total = 4)
        coin = 2'b11; #10;
        coin = 2'b00; #10;
        coin = 2'b11; #10;
        coin = 2'b00; #20;

        $finish;
    end
endmodule

