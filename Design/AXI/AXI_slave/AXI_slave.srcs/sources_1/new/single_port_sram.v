`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 09:38:14
// Design Name: 
// Module Name: single_port_sram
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
// Memory depth = 256 words
// Total memory = 256 * 32 =8192  bits = 1KB
// Data width   = 32 bit
// Address width = 8 bit  
// addr width = 2log(T/DW)
module single_port_sram #(parameter DATA_WIDTH = 32,
                          parameter SRAM_ADDR_WIDTH = 8)
      (
         input wire                       aclk,
         input wire                       sram_cs,         // chip select
         input wire                       sram_wen,        //write enable
         input wire [DATA_WIDTH-1:0]      sram_wdata,      // write data
         input wire [SRAM_ADDR_WIDTH-1:0] sram_addr,       // Address
        output reg  [DATA_WIDTH-1:0]      sram_rdata       // read data               

    );
    
 reg [DATA_WIDTH-1:0] mem [0:(1<<SRAM_ADDR_WIDTH)-1];
 
 integer i;
 
// zero-initialize memory and the read-data register so simulation
// waveforms show 0 instead of X before the first write/read to a location
initial begin
    sram_rdata = {DATA_WIDTH{1'b0}};
    for (i = 0; i < (1<<SRAM_ADDR_WIDTH); i = i + 1)
        mem[i] = {DATA_WIDTH{1'b0}};
end
//WRITE DATA INTO MEMORY   
 always@(posedge aclk )
 begin
   if(sram_cs && sram_wen)
    mem[sram_addr] <= sram_wdata;
  end

// READ DATA FROM MEMORY
always@ (posedge aclk)
begin
  if(sram_cs && ! sram_wen)
   sram_rdata <= mem[sram_addr];
end
endmodule
