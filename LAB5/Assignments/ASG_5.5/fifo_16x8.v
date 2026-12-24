module fifo_16x8 (
    input clock,
    input reset_n,       // active low reset
    input [7:0] data_in,
    input read_n,        // active low read
    input write_n,       // active low write
    output reg [7:0] data_out,
    output reg full,
    output reg empty
);

    // 16x8 memory array
    reg [7:0] memory [0:15];
    
    // 4-bit pointers for 16 locations
    reg [3:0] wr_ptr;
    reg [3:0] rd_ptr;
    
    // Counter to keep track of total items in FIFO
    reg [4:0] data_count; // 5 bits needed to count up to 16

    // Combinational block or continuous assignment for flags
    // Students often use sequential always block for simplicity:
    always @(*) begin
        empty = (data_count == 0);
        full  = (data_count == 16);
    end

    // Sequential block for Write, Read, and Pointer updates
    always @(posedge clock or negedge reset_n) begin
        if (reset_n == 1'b0) begin
            wr_ptr     <= 4'b0000;
            rd_ptr     <= 4'b0000;
            data_count <= 5'b00000;
            data_out   <= 8'b00000000;
        end else begin
            
            // Write Operation (active low check: write_n == 0)
            if (write_n == 1'b0 && full == 1'b0) begin
                memory[wr_ptr] <= data_in;
                wr_ptr <= wr_ptr + 1;
            end
            
            // Read Operation (active low check: read_n == 0)
            if (read_n == 1'b0 && empty == 1'b0) begin
                data_out <= memory[rd_ptr];
                rd_ptr <= rd_ptr + 1;
            end
            
            // Counter Update Logic for simultaneous read/write
            if ((write_n == 1'b0 && !full) && (read_n == 1'b0 && !empty)) begin
                data_count <= data_count; // stays same if both happen
            end 
            else if (write_n == 1'b0 && !full) begin
                data_count <= data_count + 1;
            end 
            else if (read_n == 1'b0 && !empty) begin
                data_count <= data_count - 1;
            end

        end
    end

endmodule

