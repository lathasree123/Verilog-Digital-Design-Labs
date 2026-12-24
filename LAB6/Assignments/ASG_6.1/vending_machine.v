module vending_machine(
    input clk,
    input rst,
    input [1:0] coin, // 2'b10 = Re 1, 2'b11 = Rs 2, 2'b00 = no coin
    output reg X,     // Dispense product
    output reg Y      // Return change
);

    // States represented by total money accumulated
    reg [1:0] state;

    always @(posedge clk) begin
        if (rst) begin
            state <= 2'b00;
            X <= 0;
            Y <= 0;
        end else begin
            // Reset outputs to 0 by default each cycle unless explicit item condition met
            X <= 0;
            Y <= 0;

            case (state)
                2'b00: begin // 0 Rupees inside
                    if (coin == 2'b10)      state <= 2'b01; // got 1
                    else if (coin == 2'b11) state <= 2'b10; // got 2
                end

                2'b01: begin // 1 Rupee inside
                    if (coin == 2'b10)      state <= 2'b10; // 1+1 = 2
                    else if (coin == 2'b11) begin
                        X <= 1;             // 1+2 = 3 (Dispense!)
                        state <= 2'b00;
                    end
                end

                2'b10: begin // 2 Rupees inside
                    if (coin == 2'b10) begin
                        X <= 1;             // 2+1 = 3 (Dispense!)
                        state <= 2'b00;
                    end
                    else if (coin == 2'b11) begin
                        X <= 1;             // 2+2 = 4 (Dispense!)
                        Y <= 1;             // Return Re 1 change
                        state <= 2'b00;
                    end
                end

                default: state <= 2'b00;
            endcase
        end
    end

endmodule

