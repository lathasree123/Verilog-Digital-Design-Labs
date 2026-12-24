module asg2_jk_flipflop_tb();

reg j,k,clk,rst;
wire q,qa;

asg2_jk_flipflop a1(j,k,clk,rst,q,qa);

always #5 clk=~clk;

initial begin
$display("J\tK\tQ\tQA");
$monitor("%b\t%b\t%b\t%b",j,k,q,qa);

clk=0;
rst=1;
j=0;
k=0;

#10 rst=0;

j=0; k=0; #10;
j=0; k=1; #10;
j=1; k=0; #10;
j=1; k=1; #20;
j=0; k=0; #10;

$finish;
end
endmodule
