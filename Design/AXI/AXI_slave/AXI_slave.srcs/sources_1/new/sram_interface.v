`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 14:31:18
// Design Name: 
// Module Name: sram_interface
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
module sram_interface#(parameter DATA_WIDTH      = 32,
                       parameter SRAM_ADDR_WIDTH = 8)(
                       
     input wire aclk,
     input wire areset,
     
     input wire [SRAM_ADDR_WIDTH-1:0] addr_in,
     input wire [DATA_WIDTH-1:0]      data_in,
     input wire [3:0]                 wstrb_in,
     input wire                       en_in,
     input wire                       wen_in,
    output reg  [DATA_WIDTH-1:0]      rdata_out,
    output reg                        ready_out,
    
    output reg                        sram_cs,
    output reg                        sram_wen,
    output reg  [3:0]                 sram_strb,
    output reg  [SRAM_ADDR_WIDTH-1:0] sram_addr,
    output reg [DATA_WIDTH-1:0]       sram_din,
    input wire  [DATA_WIDTH-1:0]      sram_dout                     
                       

    );

localparam IDLE = 1'b0, ACCESS = 1'b1;
    reg state;

always@(posedge aclk)
begin 
 if(!areset)
  begin
    sram_cs    <= 1'b0;
    sram_wen   <= 1'b0;
    sram_addr  <= {SRAM_ADDR_WIDTH{1'b0}};
    sram_din  <= {DATA_WIDTH{1'b0}};
    rdata_out  <= {DATA_WIDTH{1'b0}};
    sram_strb  <= 4'b0000;
    ready_out  <= 1'b0;
   end
  else begin
   ready_out <= 1'b0;
 
            case (state)
                IDLE: if (en_in) begin
                    sram_addr <= addr_in;
                    sram_cs   <= 1'b1;
                    sram_wen <= wen_in;
                    if (wen_in) begin
                        sram_din   <= data_in;
                        sram_strb <= wstrb_in;
                    end
                    state <= ACCESS;
                end
 
                ACCESS: begin
                    if (!wen_in) 
                    rdata_out <= sram_dout;
                    sram_cs   <= 1'b0;
                    sram_wen  <= 1'b0;
                    ready_out <= 1'b1;
                    state     <= IDLE;
                end
 
                default: state <= IDLE;
            endcase
        end
    end
 
endmodule
     
    
   

