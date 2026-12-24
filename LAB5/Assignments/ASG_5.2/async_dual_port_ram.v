// Student Name: [Your Name]
// Roll Number: [Your ID]
// Lab Assignment: 8x16 Asynchronous Dual-Port RAM

module async_dual_port_ram (
    input clk,
    input wr_en,          // Write enable for Port A
    input [2:0] wr_addr,  // 3-bit address for 8 locations (0 to 7)
    input [15:0] data_in, // 16-bit input data
    
    input [2:0] rd_addr,  // 3-bit read address for Port B
    output [15:0] data_out // 16-bit output data (wire, not reg)
);

    // Memory array definition: 8 rows, each 16 bits wide
    reg [15:0] memory [0:7];

    // Synchronous Write Operation (Port A)
    always @(posedge clk) begin
        if (wr_en) begin
            memory[wr_addr] <= data_in;
        end
    end

    // Asynchronous Read Operation (Port B)
    // No clock dependency! Changes instantly when rd_addr changes.
    assign data_out = memory[rd_addr];

endmodule

