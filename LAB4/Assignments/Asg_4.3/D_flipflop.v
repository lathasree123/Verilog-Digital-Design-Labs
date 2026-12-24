module D_flip_flop (
    input clk,
    input rst_n,
    input d,
    output reg q,
    output wire qb
);
    assign qb = ~q;

    always @(negedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

