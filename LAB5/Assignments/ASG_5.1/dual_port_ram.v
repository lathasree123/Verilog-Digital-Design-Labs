
// Lab Assignment: 16x8 Synchronous Dual-Port RAM

module dual_port_ram (
    input clk,
    input wr_en,          // Write enable for Port A
    input rd_en,          // Read enable for Port B
    input [3:0] wr_addr,  // 4-bit write address (for 16 locations)
    input [3:0] rd_addr,  // 4-bit read address (for 16 locations)
    input [7:0] data_in,  // 8-bit input data
    output reg [7:0] data_out // 8-bit output data
);

    // Memory array definition: 16 rows, each 8 bits wide
    reg [7:0] memory [0:15];

    // Synchronous Write Operation (Port A)
    always @(posedge clk) begin
        if (wr_en) begin
            memory[wr_addr] <= data_in;
        end
    end

    // Synchronous Read Operation (Port B)
    always @(posedge clk) begin
        if (rd_en) begin
            data_out <= memory[rd_addr];
        end
    end

endmodule

