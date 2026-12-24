module asg5_mod12_counter_tb();

reg clk,load;
reg [3:0] d;
wire [3:0] q;

asg5_mod12_counter a1(clk,load,d,q);

always #5 clk = ~clk;

initial begin
$display("load\td\tq");
$monitor("%b\t%b\t%b",load,d,q);

clk=0;

load=1; d=4'd8; #10;
load=0; #100;

load=1; d=4'd3; #10;
load=0; #50;

$finish;
end
endmodule
