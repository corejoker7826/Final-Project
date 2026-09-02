`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.08.2026 14:20:17
// Design Name: 
// Module Name: tb_sram_controller
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module tb_sram_controller( );


    // =========================================================
    // PARAMETERS
    // =========================================================

    parameter AXI_ADDR_WIDTH  = 32;
    parameter SRAM_ADDR_WIDTH = 8;
    parameter DATA_WIDTH      = 32;


    // =========================================================
    // CLOCK / RESET
    // =========================================================

    reg aclk;
    reg areset;


    // =========================================================
    // AXI -> SRAM CONTROLLER
    // =========================================================

    reg                         wr_req;
    reg                         rd_req;

    reg [AXI_ADDR_WIDTH-1:0]    wr_addr;
    reg [DATA_WIDTH-1:0]        wr_data;
    reg [3:0]                   wr_strb;

    wire                        wr_done;
    wire [1:0]                  wr_resp;

    reg [AXI_ADDR_WIDTH-1:0]    rd_addr;

    wire [DATA_WIDTH-1:0]       rd_data;
    wire                        rd_valid;
    wire [1:0]                  rd_resp;


    // =========================================================
    // SRAM INTERFACE
    // =========================================================

    wire [SRAM_ADDR_WIDTH-1:0]  sram_addr;
    wire [DATA_WIDTH-1:0]       sram_wdata;
    wire                        sram_en;
    wire                        sram_wen;
    wire [3:0]                  sram_wstrb;

    reg  [DATA_WIDTH-1:0]       sram_rdata;
    reg                         sram_ready;


    // =========================================================
    // SIMPLE SRAM MODEL
    // =========================================================

    reg [DATA_WIDTH-1:0] memory [0:(1<<SRAM_ADDR_WIDTH)-1];


    integer i;


    // =========================================================
    // DUT
    // =========================================================

    sram_controller #(
        .AXI_ADDR_WIDTH  (AXI_ADDR_WIDTH),
        .SRAM_ADDR_WIDTH (SRAM_ADDR_WIDTH),
        .DATA_WIDTH      (DATA_WIDTH)
    )
    DUT (
        .aclk        (aclk),
        .areset      (areset),

        // ---------------- AXI SIDE ----------------

        .wr_req      (wr_req),
        .rd_req      (rd_req),

        .wr_addr     (wr_addr),
        .wr_data     (wr_data),
        .wr_strb     (wr_strb),

        .wr_done     (wr_done),
        .wr_resp     (wr_resp),

        .rd_addr     (rd_addr),

        .rd_data     (rd_data),
        .rd_valid    (rd_valid),
        .rd_resp     (rd_resp),

        // ---------------- SRAM SIDE ----------------

        .sram_addr   (sram_addr),
        .sram_wdata  (sram_wdata),
        .sram_en     (sram_en),
        .sram_wen    (sram_wen),
        .sram_wstrb  (sram_wstrb),

        .sram_rdata  (sram_rdata),
        .sram_ready  (sram_ready)
    );


    // =========================================================
    // CLOCK
    // 100 MHz
    // =========================================================

    initial begin
        aclk = 1'b0;

        forever #5 aclk = ~aclk;
    end


    // =========================================================
    // SRAM MODEL
    // =========================================================

    always @(posedge aclk) begin

        sram_ready <= 1'b0;

        // -----------------------------------------------------
        // SRAM WRITE
        // -----------------------------------------------------

        if (sram_en && sram_wen) begin

            if (sram_wstrb[0])
                memory[sram_addr][7:0] <= sram_wdata[7:0];

            if (sram_wstrb[1])
                memory[sram_addr][15:8] <= sram_wdata[15:8];

            if (sram_wstrb[2])
                memory[sram_addr][23:16] <= sram_wdata[23:16];

            if (sram_wstrb[3])
                memory[sram_addr][31:24] <= sram_wdata[31:24];

            sram_ready <= 1'b1;

            $display(
                "[%0t] SRAM WRITE : ADDR = %h DATA = %h STRB = %b",
                $time,
                sram_addr,
                sram_wdata,
                sram_wstrb
            );

        end

        // -----------------------------------------------------
        // SRAM READ
        // -----------------------------------------------------

        else if (sram_en && !sram_wen) begin

            sram_rdata <= memory[sram_addr];

            sram_ready <= 1'b1;

            $display(
                "[%0t] SRAM READ  : ADDR = %h DATA = %h",
                $time,
                sram_addr,
                memory[sram_addr]
            );

        end

    end


    // =========================================================
    // TEST SEQUENCE
    // =========================================================

    initial begin

        // -----------------------------------------------------
        // INITIAL VALUES
        // -----------------------------------------------------

        areset = 1'b0;

        wr_req = 1'b0;
        rd_req = 1'b0;

        wr_addr = 32'h0000_0000;
        wr_data = 32'h0000_0000;
        wr_strb = 4'b0000;

        rd_addr = 32'h0000_0000;

        sram_rdata = 32'h0000_0000;
        sram_ready = 1'b0;


        // Initialize memory
        for (i = 0; i < (1 << SRAM_ADDR_WIDTH); i = i + 1)
            memory[i] = 32'h0000_0000;


        // -----------------------------------------------------
        // RESET
        // -----------------------------------------------------

        $display("");
        $display("==============================================");
        $display("             SRAM CONTROLLER TEST");
        $display("==============================================");

        $display("");
        $display("Applying reset...");

        #20;

        areset = 1'b1;

        #20;

        $display("Reset released");


        // -----------------------------------------------------
        // WRITE TEST 1
        // -----------------------------------------------------

        write_test(
            32'h0000_0004,
            32'h1234_ABCD,
            4'b1111
        );


        #30;


        // -----------------------------------------------------
        // READ TEST 1
        // -----------------------------------------------------

        read_test(
            32'h0000_0004,
            32'h1234_ABCD
        );


        #30;


        // -----------------------------------------------------
        // WRITE TEST 2
        // -----------------------------------------------------

        write_test(
            32'h0000_0008,
            32'hDEAD_BEEF,
            4'b1111
        );


        #30;


        // -----------------------------------------------------
        // READ TEST 2
        // -----------------------------------------------------

        read_test(
            32'h0000_0008,
            32'hDEAD_BEEF
        );


        #30;


        // -----------------------------------------------------
        // WRITE TEST 3
        // -----------------------------------------------------

        write_test(
            32'h0000_000C,
            32'hA5A5_5A5A,
            4'b1111
        );


        #30;


        // -----------------------------------------------------
        // READ TEST 3
        // -----------------------------------------------------

        read_test(
            32'h0000_000C,
            32'hA5A5_5A5A
        );


        #50;


        // -----------------------------------------------------
        // BYTE STROBE TEST
        // -----------------------------------------------------

        write_test(
            32'h0000_0010,
            32'h1122_3344,
            4'b1111
        );

        #30;

        write_test(
            32'h0000_0010,
            32'hAAAA_BBBB,
            4'b0011
        );

        #30;

        read_test(
            32'h0000_0010,
            32'h1122_BBBB
        );


        // -----------------------------------------------------
        // FINISH
        // -----------------------------------------------------

        #100;

        $display("");
        $display("==============================================");
        $display("        SRAM CONTROLLER TEST COMPLETE");
        $display("==============================================");

        $finish;

    end


    // =========================================================
    // WRITE TASK
    // =========================================================

    task write_test;

        input [AXI_ADDR_WIDTH-1:0] addr;
        input [DATA_WIDTH-1:0]     data;
        input [3:0]                strb;

        begin

            $display("");
            $display("----------------------------------------------");
            $display("WRITE TEST");
            $display("AXI ADDRESS = %h", addr);
            $display("WRITE DATA   = %h", data);
            $display("WRITE STRB   = %b", strb);
            $display("----------------------------------------------");


            @(posedge aclk);

            wr_addr <= addr;
            wr_data <= data;
            wr_strb <= strb;
            wr_req  <= 1'b1;


            @(posedge aclk);

            wr_req <= 1'b0;


            // Wait for controller response

            wait (wr_done == 1'b1);


            if (wr_resp == 2'b00) begin

                $display(
                    "[%0t] WRITE SUCCESS : ADDR = %h DATA = %h",
                    $time,
                    addr,
                    data
                );

            end
            else begin

                $display(
                    "[%0t] WRITE ERROR : BRESP = %b",
                    $time,
                    wr_resp
                );

            end


            @(posedge aclk);

        end

    endtask


    // =========================================================
    // READ TASK
    // =========================================================

    task read_test;

        input [AXI_ADDR_WIDTH-1:0] addr;
        input [DATA_WIDTH-1:0]     expected_data;

        begin

            $display("");
            $display("----------------------------------------------");
            $display("READ TEST");
            $display("AXI ADDRESS = %h", addr);
            $display("EXPECTED     = %h", expected_data);
            $display("----------------------------------------------");


            @(posedge aclk);

            rd_addr <= addr;
            rd_req  <= 1'b1;


            @(posedge aclk);

            rd_req <= 1'b0;


            // Wait for read response

            wait (rd_valid == 1'b1);


            if (rd_resp == 2'b00) begin

                if (rd_data == expected_data) begin

                    $display(
                        "[%0t] READ SUCCESS : ADDR = %h DATA = %h",
                        $time,
                        addr,
                        rd_data
                    );

                    $display("READ DATA MATCH");

                end
                else begin

                    $display(
                        "[%0t] READ DATA MISMATCH",
                        $time
                    );

                    $display(
                        "EXPECTED = %h",
                        expected_data
                    );

                    $display(
                        "ACTUAL   = %h",
                        rd_data
                    );

                end

            end
            else begin

                $display(
                    "[%0t] READ ERROR : RRESP = %b",
                    $time,
                    rd_resp
                );

            end


            @(posedge aclk);

        end

    endtask


    // =========================================================
    // WAVEFORM DUMP
    // =========================================================

    initial begin

        $dumpfile("sram_controller.vcd");

        $dumpvars(0, tb_sram_controller);

    end


endmodule

