`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 10:53:04
// Design Name: 
// Module Name: sram_controller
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
module sram_controller#(parameter AXI_ADDR_WIDTH  = 32,
                        parameter SRAM_ADDR_WIDTH = 8,
                        parameter DATA_WIDTH      = 32)
   (
                        
     input wire aclk,
     input wire areset,
     
//--------------FROM AXI SLAVE-------------------// 
     input wire     wr_req,
     input wire     rd_req,
     
     input wire [AXI_ADDR_WIDTH-1:0] wr_addr,
     input wire [DATA_WIDTH-1:0]     wr_data,
     input wire [3:0]                wr_strb,
    output reg                       wr_done,
    output reg  [1:0]                wr_resp,
    
    
     input wire [AXI_ADDR_WIDTH-1:0] rd_addr,
    output reg  [DATA_WIDTH-1:0]     rd_data, 
    output reg                       rd_valid,
    output reg                       rd_resp,                    

//------------TO SRAM SIGNALS----------------//
     output reg [SRAM_ADDR_WIDTH-1:0] sram_addr,
     output reg [DATA_WIDTH-1:0]      sram_wdata,
     output reg                       sram_en,
     output reg                       sram_wen,
     output reg  [3:0]                sram_wstrb,
     input  wire[DATA_WIDTH-1:0]      sram_rdata,
     input  wire                      sram_ready
      );
      
      localparam RESP_OKAY   =2'b00;
      localparam RESP_SLVEER =2'b11;
 
// ---- combinational address decode, one per channel ----
    wire wr_valid, rd_addr_valid;
    wire [SRAM_ADDR_WIDTH-1:0] sram_wr_addr,sram_rd_addr;
 
 address_decoder #(.AXI_ADDR_WIDTH(AXI_ADDR_WIDTH),.SRAM_ADDR_WIDTH(SRAM_ADDR_WIDTH))DUT1
                     (.axi_addr(wr_addr),
                      .sram_addr(wr_sram_addr),
                      .addr_valid(wr_addr_valid)
                      );
  address_decoder #(.AXI_ADDR_WIDTH(AXI_ADDR_WIDTH),.SRAM_ADDR_WIDTH(SRAM_ADDR_WIDTH))DUT2
                     (.axi_addr(rd_addr),
                      .sram_addr(rd_sram_addr),
                      .addr_valid(rd_addr_valid)
                      );
//---------------FSM STATE-----------------//                     
  localparam S_IDEL    = 2'b00;
  localparam S_WR_WAIT = 2'b01;
  localparam S_RD_WAIT = 2'b10;  

  reg [1:0] state;
  
always@(posedge aclk)
begin
 if(!areset)
   begin
     sram_addr  <= {SRAM_ADDR_WIDTH{1'b0}};
     sram_wdata <= {DATA_WIDTH{1'b0}};
     sram_en    <= 1'b0;
     sram_wen   <= 1'b0;
     wr_done    <= 1'b0;
     wr_resp    <= 1'b0;
     rd_data    <= {DATA_WIDTH{1'b0}};
     rd_valid   <= 1'b0;
     rd_resp    <= 1'b0;
     state      <= S_IDEL;
   end
  else 
    begin
     sram_wen <= 1'b0;
     wr_done  <= 1'b0;
     rd_valid <= 1'b0;
     
   case(state)
   S_IDEL : begin 
               if(wr_req)
                begin 
                  if(wr_valid)
                    begin
                        sram_addr  <= sram_wr_addr;
                        sram_wdata <= wr_data;
                        sram_en    <= 1'b1;
                        sram_wen   <= 1'b1;
                        sram_wstrb  <= wr_strb;
                        state      <= S_WR_WAIT;
                    end
                   else begin
                      wr_done <= 1'b1;
                      wr_resp <= RESP_SLVEER;
                     end
                    end
                 else if (rd_req)
                       begin
                        if(rd_addr_valid)
                         begin
                          sram_addr <= sram_rd_addr;
                          sram_en   <= 1'b1;
                          sram_wen  <= 1'b0;
                          state     <= S_RD_WAIT;
                         end
                       else begin
                           rd_valid <= 1'b1;
                           rd_resp  <= RESP_SLVEER;
                           rd_data  <= {DATA_WIDTH{1'b0}};
                          end
                        end
                      end
                      
                      
   S_WR_WAIT: begin
                if(sram_ready)
                 begin
                   wr_done <= 1'b1;
                   wr_resp <= RESP_OKAY;
                   state   <= S_IDEL;
                 end
               end
                 
  S_RD_WAIT: begin  
               if(sram_ready)
               begin
                rd_data  <= sram_rdata;
                rd_valid <= 1'b1;
                rd_resp  <= RESP_OKAY;
                state    <= S_IDEL;
             end
             end
    default : begin
                state <= S_IDEL;
              end
     endcase
     end
 end
                                            
endmodule
