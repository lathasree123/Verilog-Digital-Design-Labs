`timescale 1ns / 1ps

module tb_dual_port_ram;

    // Inputs to UUT (declared as registers)
    reg clk;
    reg wr_en;
    reg rd_en;
    reg [3:0] wr_addr;
    reg [3:0] rd_addr;
    reg [7:0] data_in;

    // Outputs from UUT (declared as wire)
    wire [7:0] data_out;

    // Instantiate the Unit Under Test (UUT)
    dual_port_ram uut (
        .clk(clk), 
        .wr_en(wr_en), 
        .rd_en(rd_en), 
        .wr_addr(wr_addr), 
        .rd_addr(rd_addr), 
        .data_in(data_in), 
        .data_out(data_out)
    );

    // Simple clock generation: 20ns time period (50MHz clock)
    always begin
        #10 clk = ~clk;
    end

    //  Task for Writing Data
    task write_task;
        input [3:0] w_addr;
        input [7:0] w_data;
        begin
            @(posedge clk);     // Sync with rising edge
            wr_en = 1;          // Enable write
            wr_addr = w_addr;   // Provide address
            data_in = w_data;   // Provide data
            $display("[WRITE] Time=%0t ns | Addr=%d | Data Written=%h", $time, w_addr, w_data);
        end
    endtask

    //  Task for Reading Data
    task read_task;
        input [3:0] r_addr;
        begin
            @(posedge clk);     // Sync with rising edge to apply address
            rd_en = 1;          // Enable read
            rd_addr = r_addr;   // Provide address
            
            @(posedge clk);     // Wait for next rising edge to capture output data
            $display("[READ]  Time=%0t ns | Addr=%d | Data Read=%h", $time, r_addr, data_out);
        end
    endtask

    // Main Simulation Block
    initial begin
        // Initialize all inputs to 0
        clk = 0;
        wr_en = 0;
        rd_en = 0;
        wr_addr = 0;
        rd_addr = 0;
        data_in = 0;

        // Settle time at startup
        #20;
        
        $display("---------------------------------------");
        $display("STARTING SIMULATION");
        $display("---------------------------------------");

        // --- Call Write Tasks ---
        write_task(4'd0, 8'hAA);
        write_task(4'd1, 8'hBB);
        write_task(4'd5, 8'hC3);
        
        // Turn off write enable after finishes
        @(posedge clk);
        wr_en = 0;

        #20; // Small delay between phases

        // --- Call Read Tasks ---
        read_task(4'd0);
        read_task(4'd1);
        read_task(4'd5);

        // Turn off read enable after finishes
        @(posedge clk);
        rd_en = 0;

        $display("---------------------------------------");
        $display("SIMULATION FINISHED");
        $display("---------------------------------------");
        
        #40;
        $finish; // Terminate simulator
    end
      
endmodule

