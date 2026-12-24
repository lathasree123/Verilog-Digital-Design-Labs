// Lab 4: 4-bit SISO Shift Register

module siso_shift_reg (
    input clk,
    input rst,
    input s_in,
    output s_out
);

    reg [3:0] temp;

    always @(posedge clk) begin
        if (rst) begin
            temp <= 4'b0000;
        end else begin
            // Shift right operation
            temp <= {s_in, temp[3:1]};
        end
    end

    // Output is the last bit of the register
    assign s_out = temp[0];

endmodule

