`timescale 1ns / 1ps

module tb_async_dual_port_ram;

    // Inputs
    reg clk;
    reg wr_en;
    reg [2:0] wr_addr;
    reg [2:0] rd_addr;
    reg [15:0] data_in;

    // Outputs
    wire [15:0] data_out;

    // Instantiate the Unit Under Test (UUT)
    async_dual_port_ram uut (
        .clk(clk), 
        .wr_en(wr_en), 
        .wr_addr(wr_addr), 
        .data_in(data_in), 
        .rd_addr(rd_addr), 
        .data_out(data_out)
    );

    // Simple 50MHz clock generation (20ns period)
    always begin
        #10 clk = ~clk;
    end

    // Task for Writing Data
    task write_task;
        input [2:0] w_addr;
        input [15:0] w_data;
        begin
            @(posedge clk);     // Wait for clock edge
            wr_en = 1;
            wr_addr = w_addr;
            data_in = w_data;
            $display("[WRITE] Time=%0t ns | Addr=%d | Data Written=%h", $time, w_addr, w_data);
        end
    endtask

    // Task for Reading Data
    task read_task;
        input [2:0] r_addr;
        begin
            // Asynchronous read: change address, data updates almost instantly
            rd_addr = r_addr; 
            #5; // Small delay to let the simulation catch the change
            $display("[READ]  Time=%0t ns | Addr=%d | Data Read=%h", $time, r_addr, data_out);
        end
    endtask

    // Main Simulation Block
    initial begin
        // Initialize Inputs
        clk = 0;
        wr_en = 0;
        wr_addr = 0;
        rd_addr = 0;
        data_in = 0;

        #20; // Settle time
        
        $display("---------------------------------------");
        $display("STARTING ASYNCHRONOUS RAM SIMULATION");
        $display("---------------------------------------");

        // --- Call Write Tasks ---
        write_task(3'd0, 16'hAAAA);
        write_task(3'd1, 16'hBBBB);
        write_task(3'd7, 16'hFFFF);
        
        @(posedge clk);
        wr_en = 0; // Turn off write

        #20;

        // --- Call Read Tasks ---
        // Notice we don't sync with the clock here!
        read_task(3'd0);
        read_task(3'd1);
        read_task(3'd7);

        $display("---------------------------------------");
        $display("SIMULATION FINISHED");
        $display("---------------------------------------");
        
        #40;
        $finish;
    end
      
endmodule

