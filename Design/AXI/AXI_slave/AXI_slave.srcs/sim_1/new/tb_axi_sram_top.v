`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.08.2026 13:30:33
// Design Name: 
// Module Name: tb_axi_sram_top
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
module tb_axi_sram_top;

    // ============================================================
    // PARAMETERS
    // ============================================================

    parameter AXI_ADDR_WIDTH  = 32;
    parameter SRAM_ADDR_WIDTH = 8;
    parameter DATA_WIDTH      = 32;


    // ============================================================
    // CLOCK AND RESET
    // ============================================================

    reg aclk;
    reg areset;


    // ============================================================
    // AXI4-LITE WRITE ADDRESS CHANNEL
    // ============================================================

    reg  [AXI_ADDR_WIDTH-1:0] s_axi_awaddr;
    reg                       s_axi_awvalid;
    wire                      s_axi_awready;


    // ============================================================
    // AXI4-LITE WRITE DATA CHANNEL
    // ============================================================

    reg  [DATA_WIDTH-1:0]     s_axi_wdata;
    reg  [3:0]                s_axi_wstrb;
    reg                       s_axi_wvalid;
    wire                      s_axi_wready;


    // ============================================================
    // AXI4-LITE WRITE RESPONSE CHANNEL
    // ============================================================

    wire [1:0]                s_axi_bresp;
    wire                      s_axi_bvalid;
    reg                       s_axi_bready;


    // ============================================================
    // AXI4-LITE READ ADDRESS CHANNEL
    // ============================================================

    reg  [AXI_ADDR_WIDTH-1:0] s_axi_araddr;
    reg                       s_axi_arvalid;
    wire                      s_axi_arready;


    // ============================================================
    // AXI4-LITE READ DATA CHANNEL
    // ============================================================

    wire [DATA_WIDTH-1:0]     s_axi_rdata;
    wire [1:0]                s_axi_rresp;
    wire                      s_axi_rvalid;
    reg                       s_axi_rready;


    // ============================================================
    // DUT
    // ============================================================

    axi_sram_top #(
        .AXI_ADDR_WIDTH  (AXI_ADDR_WIDTH),
        .SRAM_ADDR_WIDTH (SRAM_ADDR_WIDTH),
        .DATA_WIDTH      (DATA_WIDTH)
    )
    dut
    (
        .aclk           (aclk),
        .areset         (areset),

        // ---------------- WRITE ADDRESS ----------------
        .s_axi_awaddr   (s_axi_awaddr),
        .s_axi_awvalid  (s_axi_awvalid),
        .s_axi_awready  (s_axi_awready),

        // ---------------- WRITE DATA ----------------
        .s_axi_wdata    (s_axi_wdata),
        .s_axi_wstrb    (s_axi_wstrb),
        .s_axi_wvalid   (s_axi_wvalid),
        .s_axi_wready   (s_axi_wready),

        // ---------------- WRITE RESPONSE ----------------
        .s_axi_bresp    (s_axi_bresp),
        .s_axi_bvalid   (s_axi_bvalid),
        .s_axi_bready   (s_axi_bready),

        // ---------------- READ ADDRESS ----------------
        .s_axi_araddr   (s_axi_araddr),
        .s_axi_arvalid  (s_axi_arvalid),
        .s_axi_arready  (s_axi_arready),

        // ---------------- READ DATA ----------------
        .s_axi_rdata    (s_axi_rdata),
        .s_axi_rresp    (s_axi_rresp),
        .s_axi_rvalid   (s_axi_rvalid),
        .s_axi_rready   (s_axi_rready)
    );


    // ============================================================
    // CLOCK
    // 100 MHz
    // ============================================================

    initial begin
        aclk = 1'b0;

        forever begin
            #5 aclk = ~aclk;
        end
    end


    // ============================================================
    // MAIN TEST
    // ============================================================

    initial begin

        // --------------------------------------------------------
        // INITIAL VALUES
        // --------------------------------------------------------

        areset = 1'b0;

        s_axi_awaddr  = 32'h0000_0000;
        s_axi_awvalid = 1'b0;

        s_axi_wdata   = 32'h0000_0000;
        s_axi_wstrb   = 4'b0000;
        s_axi_wvalid  = 1'b0;

        s_axi_bready  = 1'b0;

        s_axi_araddr  = 32'h0000_0000;
        s_axi_arvalid = 1'b0;

        s_axi_rready  = 1'b0;


        // --------------------------------------------------------
        // RESET
        // --------------------------------------------------------

        $display("==========================================");
        $display("             RESET");
        $display("==========================================");

        #20;

        areset = 1'b1;

        #20;


        // --------------------------------------------------------
        // WRITE TEST 1
        // --------------------------------------------------------

        axi_write(
            32'h0000_0004,
            32'h1234_ABCD,
            4'b1111
        );

        #50;


        // --------------------------------------------------------
        // READ TEST 1
        // --------------------------------------------------------

        axi_read(
            32'h0000_0004
        );

        #50;


        // --------------------------------------------------------
        // WRITE TEST 2
        // --------------------------------------------------------

        axi_write(
            32'h0000_0008,
            32'hDEAD_BEEF,
            4'b1111
        );

        #50;


        // --------------------------------------------------------
        // READ TEST 2
        // --------------------------------------------------------

        axi_read(
            32'h0000_0008
        );

        #50;


        // --------------------------------------------------------
        // WRITE TEST 3
        // --------------------------------------------------------

        axi_write(
            32'h0000_000C,
            32'hA5A5_5A5A,
            4'b1111
        );

        #50;


        // --------------------------------------------------------
        // READ TEST 3
        // --------------------------------------------------------

        axi_read(
            32'h0000_000C
        );

        #100;

        $display("");
        $display("==========================================");
        $display("       AXI4-LITE SRAM TEST COMPLETE");
        $display("==========================================");

        $finish;

    end


    // ============================================================
    // AXI4-LITE WRITE TASK
    // ============================================================

    task axi_write;

        input [AXI_ADDR_WIDTH-1:0] addr;
        input [DATA_WIDTH-1:0]     data;
        input [3:0]                strb;

        begin

            $display("");
            $display("------------------------------------------");
            $display("AXI WRITE");
            $display("Address : %h", addr);
            $display("Data    : %h", data);
            $display("WSTRB   : %b", strb);
            $display("------------------------------------------");


            // ====================================================
            // WRITE ADDRESS CHANNEL
            // ====================================================

            @(posedge aclk);

            s_axi_awaddr  <= addr;
            s_axi_awvalid <= 1'b1;

            // Wait for AWREADY
            wait (s_axi_awready == 1'b1);

            @(posedge aclk);

            s_axi_awvalid <= 1'b0;


            // ====================================================
            // WRITE DATA CHANNEL
            // ====================================================

            s_axi_wdata  <= data;
            s_axi_wstrb  <= strb;
            s_axi_wvalid <= 1'b1;

            // Wait for WREADY
            wait (s_axi_wready == 1'b1);

            @(posedge aclk);

            s_axi_wvalid <= 1'b0;

            s_axi_wdata  <= 32'h0000_0000;
            s_axi_wstrb  <= 4'b0000;


            // ====================================================
            // WRITE RESPONSE
            // ====================================================

            s_axi_bready <= 1'b1;

            wait (s_axi_bvalid == 1'b1);

            @(posedge aclk);

            if (s_axi_bresp == 2'b00) begin

                $display("WRITE RESPONSE : OKAY");

            end
            else begin

                $display("WRITE RESPONSE : ERROR");
                $display("BRESP = %b", s_axi_bresp);

            end

            s_axi_bready <= 1'b0;

            @(posedge aclk);

        end

    endtask


    // ============================================================
    // AXI4-LITE READ TASK
    // ============================================================

    task axi_read;

        input [AXI_ADDR_WIDTH-1:0] addr;

        reg [DATA_WIDTH-1:0] expected_data;

        begin

            // Determine expected data for our test addresses

            case (addr)

                32'h0000_0004:
                    expected_data = 32'h1234_ABCD;

                32'h0000_0008:
                    expected_data = 32'hDEAD_BEEF;

                32'h0000_000C:
                    expected_data = 32'hA5A5_5A5A;

                default:
                    expected_data = 32'h0000_0000;

            endcase


            $display("");
            $display("------------------------------------------");
            $display("AXI READ");
            $display("Address : %h", addr);
            $display("------------------------------------------");


            // ====================================================
            // READ ADDRESS CHANNEL
            // ====================================================

            @(posedge aclk);

            s_axi_araddr  <= addr;
            s_axi_arvalid <= 1'b1;

            // Wait for ARREADY
            wait (s_axi_arready == 1'b1);

            @(posedge aclk);

            s_axi_arvalid <= 1'b0;


            // ====================================================
            // READ DATA CHANNEL
            // ====================================================

            s_axi_rready <= 1'b1;

            // Wait for RVALID
            wait (s_axi_rvalid == 1'b1);

            @(posedge aclk);

            $display("READ DATA     : %h", s_axi_rdata);
            $display("EXPECTED DATA : %h", expected_data);
            $display("RRESP         : %b", s_axi_rresp);


            // ====================================================
            // CHECK RESULT
            // ====================================================

            if (s_axi_rdata == expected_data) begin

                $display("------------------------------------------");
                $display("READ DATA MATCH");
                $display("TEST PASSED");
                $display("------------------------------------------");

            end
            else begin

                $display("------------------------------------------");
                $display("READ DATA MISMATCH");
                $display("EXPECTED = %h", expected_data);
                $display("ACTUAL   = %h", s_axi_rdata);
                $display("TEST FAILED");
                $display("------------------------------------------");

            end

            s_axi_rready <= 1'b0;

            @(posedge aclk);

        end

    endtask


endmodule
