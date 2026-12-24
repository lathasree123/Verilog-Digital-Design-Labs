module asg6_updown_counter(input clk,input rst,input ld,input ud,input [3:0] d,output reg [3:0] q);

always @(posedge clk) begin
    if(rst)
        q <= 0;
    else if(ld)
        q <= d;
    else if(ud)
        q <= q + 1;
    else
        q <= q - 1;
end

endmodule

