module asg5_mod12_counter(input clk,input load,input [3:0] d,output reg [3:0] q);

always @(posedge clk) begin
    if(load)
        q <= d;
    else if(q == 4'd11)
        q <= 0;
    else
        q <= q + 1;
end

endmodule

