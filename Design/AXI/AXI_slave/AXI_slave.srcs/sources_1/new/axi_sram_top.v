`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.08.2026 12:04:19
// Design Name: 
// Module Name: axi_sram_top
// Project Name: AXI TO SRAM TOP MODULE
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
module axi_sram_top#(   parameter AXI_ADDR_WIDTH  = 32,
                        parameter SRAM_ADDR_WIDTH = 8,
                        parameter DATA_WIDTH      = 32)
 (
     input wire aclk,
     input wire areset,
 
 // WRITE ADDRESS CHANNEL
 
     input wire [AXI_ADDR_WIDTH-1:0] s_axi_awaddr,
     input wire                      s_axi_awvalid,
    output wire                      s_axi_awready,
 
 //WRITE DATA CHANNEL
 
     input wire [DATA_WIDTH-1:0]     s_axi_wdata,
     input wire [3:0]                s_axi_wstrb,
     input wire                      s_axi_wvalid,
    output wire                      s_axi_wready,
     
 //WRITE RESPONSE CHANNEL
    output wire [1:0]                s_axi_bresp,
    output wire                      s_axi_bvalid,
     input wire                      s_axi_bready,
 
 //READ ADDRESS CHANNEL
     input wire [AXI_ADDR_WIDTH-1:0] s_axi_araddr,
     input wire                      s_axi_arvalid,
    output wire                       s_axi_arready,
 
 //READ DATA CHANNEL
     output wire [DATA_WIDTH-1:0]     s_axi_rdata,
     output wire    [1:0]             s_axi_rresp,
     output wire                      s_axi_rvalid,
     input  wire                      s_axi_rready 
 );   
 
//---------- axi slave to fsm controller signlas--------//
      wire                      wr_req;
      wire [AXI_ADDR_WIDTH-1:0] wr_addr;
      wire [DATA_WIDTH-1:0]     wr_data;
      wire [3:0]                wr_strb;
      wire                      wr_done;
      wire [1:0]                wr_resp;
  
      wire                      rd_req;
      wire [AXI_ADDR_WIDTH-1:0] rd_addr;
      wire [DATA_WIDTH-1:0]     rd_data;
      wire                      rd_valid;
      wire [1:0]                rd_resp;
      
//----------- FSM controller to interface signlas----------//      
      wire [SRAM_ADDR_WIDTH-1:0] sram_addr;
      wire [DATA_WIDTH-1:0]      sram_wdata;
      wire                       sram_en;
      wire                       sram_wen;
      wire  [3:0]                sram_wstrb;
      wire [DATA_WIDTH-1:0]      sram_rdata;
      wire                       sram_ready; 
      wire                       sram_cs;
 
      wire [3:0]                 sram_strb;
      wire [31:0]                sram_din;
      wire [31:0]                sram_dout;

      wire                       sram_pin_wen;
      wire [SRAM_ADDR_WIDTH-1:0] sram_pin_addr;
//----------------AXI signals---------------------------//
axi_slave DUT (.aclk(aclk),
               .areset(areset),
               .s_axi_awaddr(s_axi_awaddr),
               
               .s_axi_awvalid(s_axi_awvalid),
               .s_axi_awready(s_axi_awready),
               
               .s_axi_wdata (s_axi_wdata),
               .s_axi_wstrb (s_axi_wstrb),
               .s_axi_wvalid(s_axi_wvalid),
               .s_axi_wready(s_axi_wready),
               
               .s_axi_bresp(s_axi_bresp),
               .s_axi_bvalid(s_axi_bvalid),
               .s_axi_bready(s_axi_bready),
               
               .s_axi_araddr(s_axi_araddr),
               .s_axi_arvalid(s_axi_arvalid),
               .s_axi_arready(s_axi_arready),
               
               .s_axi_rdata (s_axi_rdata),
               .s_axi_rresp(s_axi_rresp),
               .s_axi_rvalid(s_axi_rvalid),
               .s_axi_rready(s_axi_rready),
               
               .wr_req(wr_req),
               .wr_addr(wr_addr),
               .wr_data(wr_data),
               .wr_strb(wr_strb),
               .wr_done(wr_done),
               .wr_resp(wr_resp),
               
               .rd_req(rd_req),
               .rd_addr(rd_addr),
               .rd_data(rd_data),
               .rd_valid(rd_valid),
               .rd_resp(rd_resp)
               );  
  sram_controller #(
        .AXI_ADDR_WIDTH(AXI_ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH),
        .SRAM_ADDR_WIDTH(SRAM_ADDR_WIDTH)
    ) u_controller (
        .aclk(aclk), 
        .areset(areset),
        .wr_req(wr_req),
        .wr_addr(wr_addr),
        .wr_data(wr_data), 
        .wr_strb(wr_strb),
        .wr_done(wr_done),
        .wr_resp(wr_resp),
        .rd_req(rd_req),
        .rd_addr(rd_addr),
        .rd_data(rd_data), 
        .rd_valid(rd_valid), 
        .rd_resp(rd_resp),
        .sram_addr(sram_addr), 
        .sram_wdata(sram_wdata), 
        .sram_wstrb(sram_wstrb),
        .sram_en(sram_en),
        .sram_wen(sram_wen),
        .sram_rdata(sram_rdata),
        .sram_ready(sram_ready)
    );
 
    sram_interface #(
        .SRAM_ADDR_WIDTH(SRAM_ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)
         ) u_sram_interface
          (
        .aclk(aclk), 
        .areset(areset),
        .addr_in(sram_addr), 
        .data_in(sram_wdata),
        .wstrb_in(sram_wstrb),
        .en_in(sram_en), 
        .wen_in(sram_wen),
        .rdata_out(sram_rdata), 
        .ready_out(sram_ready),
        .sram_cs(sram_cs), 
        .sram_wen(sram_pin_wen), 
        .sram_addr(sram_pin_addr),
        .sram_strb(sram_strb),
        .sram_din(sram_din), 
        .sram_dout(sram_dout)
    );
 
single_port_sram #(
        .SRAM_ADDR_WIDTH(SRAM_ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)
    ) u_sram (
        .aclk(aclk), .sram_cs(sram_cs), .sram_wen(sram_pin_wen),
        .sram_addr(sram_pin_addr),.sram_wdata(sram_din), .sram_rdata(sram_dout)
    );
              
endmodule
