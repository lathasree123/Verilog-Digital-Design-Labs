
module asg2_jk_flipflop(input j,k,clk,rst,output reg q,output qa);

parameter hold=2'b00,
          reset=2'b01,
          set=2'b10,
          toggle=2'b11;

assign qa=~q;

always @(posedge clk or posedge rst) begin
    if(rst)
        q<=0;
    else begin
        case({j,k})
            hold: q<=q;
            reset: q<=0;
            set: q<=1;
            toggle: q<=~q;
        endcase
    end
end
endmodule
