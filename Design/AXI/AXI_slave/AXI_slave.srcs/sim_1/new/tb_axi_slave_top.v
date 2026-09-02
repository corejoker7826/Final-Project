`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: tb_axi_sram_top_simple
// Description: Write/read testbench sweeping multiple addresses and data
//              patterns. All internal signals (axi_slave's wr_req/wr_addr/...,
//              sram_controller's sram_*, sram_interface's sram_cs/sram_wen/...,
//              single_port_sram's own ports) are mirrored as flat wires at
//              this top level and dumped to VCD.
//              Includes a watchdog: as currently written, sram_interface.v's
//              ACCESS state sets ready_out <= 1'b0 (should be 1'b1), so the
//              very first write will hang - the watchdog reports that
//              instead of the simulation running forever.
//////////////////////////////////////////////////////////////////////////////////
module tb_axi_sram_top;

    localparam AXI_ADDR_WIDTH  = 32;
    localparam DATA_WIDTH      = 32;
    localparam SRAM_ADDR_WIDTH = 8;   // 256 words -> valid byte addr 0x000..0x3FC

    reg  aclk   = 0;
    reg  areset = 0;   // active-low

    reg  [AXI_ADDR_WIDTH-1:0] s_axi_awaddr;
    reg                       s_axi_awvalid;
    wire                      s_axi_awready;
    
    reg  [DATA_WIDTH-1:0]     s_axi_wdata;
    reg  [3:0]                s_axi_wstrb;
    reg                       s_axi_wvalid;
    wire                      s_axi_wready;
    
    wire [1:0]                s_axi_bresp;
    wire                      s_axi_bvalid;
    reg                       s_axi_bready;
    
    reg  [AXI_ADDR_WIDTH-1:0] s_axi_araddr;
    reg                       s_axi_arvalid;
    wire                      s_axi_arready;
    
    wire [DATA_WIDTH-1:0]     s_axi_rdata;
    wire [1:0]                s_axi_rresp;
    wire                      s_axi_rvalid;
    reg                       s_axi_rready;

    reg [DATA_WIDTH-1:0] read_back;
    integer errors = 0;

    // ---- clock: 10 ns period ----
    always #5 aclk = ~aclk;

    // ---- watchdog: fail loudly instead of hanging forever ----
    initial begin
        #20000;
        $display("TIMEOUT: simulation did not finish - a handshake is stuck");
        $finish;
    end

    // ---- DUT: axi_sram_top ----
    axi_sram_top #(
        .AXI_ADDR_WIDTH(AXI_ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH), .SRAM_ADDR_WIDTH(SRAM_ADDR_WIDTH)
    ) dut (
        .aclk(aclk), .areset(areset),
        .s_axi_awaddr(s_axi_awaddr),   .s_axi_awvalid(s_axi_awvalid), .s_axi_awready(s_axi_awready),
        .s_axi_wdata(s_axi_wdata),     .s_axi_wstrb(s_axi_wstrb),     .s_axi_wvalid(s_axi_wvalid), .s_axi_wready(s_axi_wready),
        .s_axi_bresp(s_axi_bresp),     .s_axi_bvalid(s_axi_bvalid),   .s_axi_bready(s_axi_bready),
        .s_axi_araddr(s_axi_araddr),   .s_axi_arvalid(s_axi_arvalid), .s_axi_arready(s_axi_arready),
        .s_axi_rdata(s_axi_rdata),     .s_axi_rresp(s_axi_rresp),     .s_axi_rvalid(s_axi_rvalid), .s_axi_rready(s_axi_rready)
    );

    // ---- flat probes: every internal signal, mirrored here for the waveform ----

    // axi_slave <-> sram_controller
    wire                      wr_req   = dut.wr_req;
    wire [AXI_ADDR_WIDTH-1:0] wr_addr  = dut.wr_addr;
    wire [DATA_WIDTH-1:0]     wr_data  = dut.wr_data;
    wire [3:0]                wr_strb  = dut.wr_strb;
    wire                      wr_done  = dut.wr_done;
    wire [1:0]                wr_resp  = dut.wr_resp;
    wire                      rd_req   = dut.rd_req;
    wire [AXI_ADDR_WIDTH-1:0] rd_addr  = dut.rd_addr;
    wire [DATA_WIDTH-1:0]     rd_data  = dut.rd_data;
    wire                      rd_valid = dut.rd_valid;
    wire [1:0]                rd_resp  = dut.rd_resp;

    // axi_slave internal FSM states
    wire [1:0] wstate = dut.DUT.wstate;
    wire [1:0] rstate = dut.DUT.rstate;

    // sram_controller <-> sram_interface
    wire [SRAM_ADDR_WIDTH-1:0] sram_addr   = dut.sram_addr;
    wire [DATA_WIDTH-1:0]      sram_wdata  = dut.sram_wdata;
    wire                       sram_en     = dut.sram_en;
    wire                       sram_wen    = dut.sram_wen;
    wire [3:0]                 sram_wstrb  = dut.sram_wstrb;
    wire [DATA_WIDTH-1:0]      sram_rdata  = dut.sram_rdata;
    wire                       sram_ready  = dut.sram_ready;
    wire [1:0]                 ctrl_state  = dut.u_controller.state;

    // sram_interface <-> single_port_sram
    wire                       sram_cs   = dut.sram_cs;
    wire [3:0]                 sram_strb = dut.sram_strb;
    wire [DATA_WIDTH-1:0]      sram_din  = dut.sram_din;
    wire [DATA_WIDTH-1:0]      sram_dout = dut.sram_dout;
    wire                       iface_state = dut.u_sram_interface.state;

  
    task axi_write(input [AXI_ADDR_WIDTH-1:0] addr, input [DATA_WIDTH-1:0] data, input [3:0] strb);
        begin
            @(posedge aclk);
            s_axi_awaddr  <= addr;
            s_axi_awvalid <= 1'b1;
            s_axi_wdata   <= data;
            s_axi_wstrb   <= strb;
            s_axi_wvalid  <= 1'b1;

            @(posedge aclk);
            while (!s_axi_bvalid) @(posedge aclk);

            s_axi_awvalid <= 1'b0;
            s_axi_wvalid  <= 1'b0;
            if (s_axi_bresp !== 2'b00)
                $display("[%0t] WRITE addr=%0h: unexpected BRESP=%b", $time, addr, s_axi_bresp);

            s_axi_bready <= 1'b1;
            @(posedge aclk);
            s_axi_bready <= 1'b0;
            @(posedge aclk);
        end
    endtask

    // ---- AXI4-Lite read task ----
    task axi_read(input [AXI_ADDR_WIDTH-1:0] addr, output [DATA_WIDTH-1:0] data);
        begin
            @(posedge aclk);
            s_axi_araddr  <= addr;
            s_axi_arvalid <= 1'b1;

            @(posedge aclk);
            while (!s_axi_arready) @(posedge aclk);
            s_axi_arvalid <= 1'b0;

            s_axi_rready <= 1'b1;
            @(posedge aclk);
            while (!s_axi_rvalid) @(posedge aclk);
            data = s_axi_rdata;
            if (s_axi_rresp !== 2'b00)
                $display("[%0t] READ addr=%0h: unexpected RRESP=%b", $time, addr, s_axi_rresp);
            @(posedge aclk);
            s_axi_rready <= 1'b0;
        end
    endtask


    task wr_rd_check(input [AXI_ADDR_WIDTH-1:0] addr, input [DATA_WIDTH-1:0] data);
        begin
            axi_write(addr, data, 4'hF);
            axi_read(addr, read_back);
            if (read_back === data) begin
                $display("PASS: addr=%08h data=%08h", addr, data);
            end else begin
                $display("FAIL: addr=%08h expected=%08h got=%08h", addr, data, read_back);
                errors = errors + 1;
            end
        end
    endtask

  

    initial begin
        s_axi_awaddr  = 0; s_axi_awvalid = 0;
        s_axi_wdata   = 0; s_axi_wstrb   = 0; s_axi_wvalid = 0;
        s_axi_bready  = 0;
        s_axi_araddr  = 0; s_axi_arvalid = 0;
        s_axi_rready  = 0;

        
        areset = 1'b0;
        repeat (4) @(posedge aclk);
        areset = 1'b1;
        @(posedge aclk);

        wr_rd_check(32'h0000_0000, 32'hDEAD_BEEF);
        wr_rd_check(32'h0000_0004, 32'h1234_5678);
        wr_rd_check(32'h0000_0008, 32'hFFFF_FFFF);
        wr_rd_check(32'h0000_000C, 32'h0000_0000);
        wr_rd_check(32'h0000_0100, 32'hA5A5_A5A5);
        wr_rd_check(32'h0000_0200, 32'h5A5A_5A5A);
        wr_rd_check(32'h0000_03FC, 32'hCAFE_F00D); // last valid word
        wr_rd_check(32'h0000_0000, 32'h1111_2222); // overwrite addr 0 again

        if (errors == 0)
            $display("ALL %0d TESTS PASSED", 8);
        else
            $display("%0d of %0d TEST(S) FAILED", errors, 8);

        $finish;
    end

endmodule