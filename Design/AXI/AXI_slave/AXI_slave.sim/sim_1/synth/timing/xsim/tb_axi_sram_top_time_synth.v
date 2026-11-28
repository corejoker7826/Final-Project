// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Thu Oct 22 09:32:27 2026
// Host        : Vinayak_Hasure running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               D:/Project/Final-Project/Design/AXI/AXI_slave/AXI_slave.sim/sim_1/synth/timing/xsim/tb_axi_sram_top_time_synth.v
// Design      : axi_sram_top
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module axi_slave
   (s_axi_wready_OBUF,
    areset,
    s_axi_awready_OBUF,
    s_axi_bresp_OBUF,
    s_axi_arready_OBUF,
    s_axi_rresp_OBUF,
    s_axi_rvalid_OBUF,
    wr_req,
    s_axi_bvalid_OBUF,
    wr_req_reg_0,
    \rd_addr_reg[1]_0 ,
    wr_req_reg_1,
    E,
    \FSM_sequential_state_reg[1] ,
    \FSM_sequential_state_reg[1]_0 ,
    D,
    wr_req_reg_2,
    rd_req_reg_0,
    wr_req_reg_3,
    Q,
    \wr_data_reg[31]_0 ,
    CLK,
    wr_resp,
    s_axi_arvalid_IBUF,
    rd_resp,
    sram_ready,
    state__0,
    state__1,
    wr_done_reg,
    areset_IBUF,
    s_axi_bready_IBUF,
    wr_done,
    \s_axi_rdata_reg[31]_0 ,
    \wr_addr_reg[31]_0 ,
    \rd_addr_reg[31]_0 ,
    \wr_data_reg[31]_1 ,
    s_axi_wvalid_IBUF,
    s_axi_awvalid_IBUF,
    s_axi_rready_IBUF,
    rd_valid);
  output s_axi_wready_OBUF;
  output areset;
  output s_axi_awready_OBUF;
  output [0:0]s_axi_bresp_OBUF;
  output s_axi_arready_OBUF;
  output [0:0]s_axi_rresp_OBUF;
  output s_axi_rvalid_OBUF;
  output wr_req;
  output s_axi_bvalid_OBUF;
  output wr_req_reg_0;
  output \rd_addr_reg[1]_0 ;
  output wr_req_reg_1;
  output [0:0]E;
  output [0:0]\FSM_sequential_state_reg[1] ;
  output \FSM_sequential_state_reg[1]_0 ;
  output [7:0]D;
  output wr_req_reg_2;
  output rd_req_reg_0;
  output wr_req_reg_3;
  output [31:0]Q;
  output [31:0]\wr_data_reg[31]_0 ;
  input CLK;
  input [0:0]wr_resp;
  input s_axi_arvalid_IBUF;
  input [0:0]rd_resp;
  input sram_ready;
  input [1:0]state__0;
  input [0:0]state__1;
  input wr_done_reg;
  input areset_IBUF;
  input s_axi_bready_IBUF;
  input wr_done;
  input [31:0]\s_axi_rdata_reg[31]_0 ;
  input [31:0]\wr_addr_reg[31]_0 ;
  input [31:0]\rd_addr_reg[31]_0 ;
  input [31:0]\wr_data_reg[31]_1 ;
  input s_axi_wvalid_IBUF;
  input s_axi_awvalid_IBUF;
  input s_axi_rready_IBUF;
  input rd_valid;

  wire CLK;
  wire [7:0]D;
  wire [0:0]E;
  wire \FSM_onehot_rstate[0]_i_1_n_0 ;
  wire \FSM_onehot_rstate[1]_i_1_n_0 ;
  wire \FSM_onehot_rstate[2]_i_1_n_0 ;
  wire \FSM_onehot_rstate_reg_n_0_[0] ;
  wire \FSM_onehot_rstate_reg_n_0_[1] ;
  wire \FSM_onehot_rstate_reg_n_0_[2] ;
  wire [0:0]\FSM_sequential_state_reg[1] ;
  wire \FSM_sequential_state_reg[1]_0 ;
  wire \FSM_sequential_wnext_reg[1]_i_2_n_0 ;
  wire \FSM_sequential_wnext_reg[1]_i_3_n_0 ;
  wire \FSM_sequential_wstate_reg_n_0_[0] ;
  wire \FSM_sequential_wstate_reg_n_0_[1] ;
  wire [31:0]Q;
  wire \__2/i__n_0 ;
  wire areset;
  wire areset_IBUF;
  wire [31:0]rd_addr;
  wire \rd_addr_reg[1]_0 ;
  wire [31:0]\rd_addr_reg[31]_0 ;
  wire \rd_data[31]_i_10_n_0 ;
  wire \rd_data[31]_i_11_n_0 ;
  wire \rd_data[31]_i_3_n_0 ;
  wire \rd_data[31]_i_4_n_0 ;
  wire \rd_data[31]_i_5_n_0 ;
  wire \rd_data[31]_i_6_n_0 ;
  wire \rd_data[31]_i_7_n_0 ;
  wire \rd_data[31]_i_8_n_0 ;
  wire \rd_data[31]_i_9_n_0 ;
  wire rd_req;
  wire rd_req_i_1_n_0;
  wire rd_req_reg_0;
  wire [0:0]rd_resp;
  wire rd_valid;
  wire s_axi_arready_OBUF;
  wire s_axi_arvalid_IBUF;
  wire s_axi_awready_OBUF;
  wire s_axi_awready_i_1_n_0;
  wire s_axi_awvalid_IBUF;
  wire s_axi_bready_IBUF;
  wire \s_axi_bresp[1]_i_1_n_0 ;
  wire [0:0]s_axi_bresp_OBUF;
  wire s_axi_bvalid_OBUF;
  wire s_axi_bvalid_i_1_n_0;
  wire \s_axi_rdata[31]_i_1_n_0 ;
  wire [31:0]\s_axi_rdata_reg[31]_0 ;
  wire s_axi_rready_IBUF;
  wire [0:0]s_axi_rresp_OBUF;
  wire s_axi_rvalid_OBUF;
  wire s_axi_wready_OBUF;
  wire s_axi_wready_i_1_n_0;
  wire s_axi_wvalid_IBUF;
  wire \sram_addr[7]_i_3_n_0 ;
  wire \sram_addr[7]_i_4_n_0 ;
  wire \sram_addr[7]_i_5_n_0 ;
  wire \sram_addr[7]_i_6_n_0 ;
  wire \sram_addr[7]_i_7_n_0 ;
  wire \sram_addr[7]_i_8_n_0 ;
  wire sram_ready;
  wire sram_wen_i_2_n_0;
  wire [1:0]state__0;
  wire [0:0]state__1;
  wire [1:0]wnext;
  wire [1:0]wnext__0;
  wire [31:0]wr_addr;
  wire \wr_addr[31]_i_1_n_0 ;
  wire [31:0]\wr_addr_reg[31]_0 ;
  wire [31:0]\wr_data_reg[31]_0 ;
  wire [31:0]\wr_data_reg[31]_1 ;
  wire wr_done;
  wire wr_done_i_10_n_0;
  wire wr_done_i_11_n_0;
  wire wr_done_i_12_n_0;
  wire wr_done_i_4_n_0;
  wire wr_done_i_5_n_0;
  wire wr_done_i_6_n_0;
  wire wr_done_i_7_n_0;
  wire wr_done_i_8_n_0;
  wire wr_done_i_9_n_0;
  wire wr_done_reg;
  wire wr_req;
  wire wr_req_i_1_n_0;
  wire wr_req_reg_0;
  wire wr_req_reg_1;
  wire wr_req_reg_2;
  wire wr_req_reg_3;
  wire [0:0]wr_resp;

  LUT6 #(
    .INIT(64'hFF00FA22FA22FA22)) 
    \FSM_onehot_rstate[0]_i_1 
       (.I0(\FSM_onehot_rstate_reg_n_0_[0] ),
        .I1(s_axi_arvalid_IBUF),
        .I2(s_axi_rready_IBUF),
        .I3(\FSM_onehot_rstate_reg_n_0_[2] ),
        .I4(rd_valid),
        .I5(\FSM_onehot_rstate_reg_n_0_[1] ),
        .O(\FSM_onehot_rstate[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAFFFA888A888)) 
    \FSM_onehot_rstate[1]_i_1 
       (.I0(\FSM_onehot_rstate_reg_n_0_[0] ),
        .I1(s_axi_arvalid_IBUF),
        .I2(s_axi_rready_IBUF),
        .I3(\FSM_onehot_rstate_reg_n_0_[2] ),
        .I4(rd_valid),
        .I5(\FSM_onehot_rstate_reg_n_0_[1] ),
        .O(\FSM_onehot_rstate[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF8807000700)) 
    \FSM_onehot_rstate[2]_i_1 
       (.I0(\FSM_onehot_rstate_reg_n_0_[0] ),
        .I1(s_axi_arvalid_IBUF),
        .I2(s_axi_rready_IBUF),
        .I3(\FSM_onehot_rstate_reg_n_0_[2] ),
        .I4(rd_valid),
        .I5(\FSM_onehot_rstate_reg_n_0_[1] ),
        .O(\FSM_onehot_rstate[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "RD_IDEL:001,RD_ACCESS:010,RD_RESP:100," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_rstate_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\FSM_onehot_rstate[0]_i_1_n_0 ),
        .Q(\FSM_onehot_rstate_reg_n_0_[0] ),
        .S(areset));
  (* FSM_ENCODED_STATES = "RD_IDEL:001,RD_ACCESS:010,RD_RESP:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_rstate_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\FSM_onehot_rstate[1]_i_1_n_0 ),
        .Q(\FSM_onehot_rstate_reg_n_0_[1] ),
        .R(areset));
  (* FSM_ENCODED_STATES = "RD_IDEL:001,RD_ACCESS:010,RD_RESP:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_rstate_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(\FSM_onehot_rstate[2]_i_1_n_0 ),
        .Q(\FSM_onehot_rstate_reg_n_0_[2] ),
        .R(areset));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h33030088)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(wr_req),
        .I1(\rd_addr_reg[1]_0 ),
        .I2(sram_ready),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .O(wr_req_reg_1));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h33000344)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(wr_req),
        .I1(\rd_addr_reg[1]_0 ),
        .I2(sram_ready),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .O(wr_req_reg_0));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_wnext_reg[0] 
       (.CLR(1'b0),
        .D(wnext__0[0]),
        .G(\FSM_sequential_wnext_reg[1]_i_2_n_0 ),
        .GE(1'b1),
        .Q(wnext[0]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h45)) 
    \FSM_sequential_wnext_reg[0]_i_1 
       (.I0(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I1(wr_done),
        .I2(\FSM_sequential_wstate_reg_n_0_[1] ),
        .O(wnext__0[0]));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_wnext_reg[1] 
       (.CLR(1'b0),
        .D(wnext__0[1]),
        .G(\FSM_sequential_wnext_reg[1]_i_2_n_0 ),
        .GE(1'b1),
        .Q(wnext[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h4A)) 
    \FSM_sequential_wnext_reg[1]_i_1 
       (.I0(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I1(wr_done),
        .I2(\FSM_sequential_wstate_reg_n_0_[1] ),
        .O(wnext__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFFFF2320)) 
    \FSM_sequential_wnext_reg[1]_i_2 
       (.I0(s_axi_wvalid_IBUF),
        .I1(\FSM_sequential_wstate_reg_n_0_[1] ),
        .I2(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I3(s_axi_awvalid_IBUF),
        .I4(\FSM_sequential_wnext_reg[1]_i_3_n_0 ),
        .O(\FSM_sequential_wnext_reg[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hE0202020)) 
    \FSM_sequential_wnext_reg[1]_i_3 
       (.I0(wr_done),
        .I1(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I2(\FSM_sequential_wstate_reg_n_0_[1] ),
        .I3(s_axi_bready_IBUF),
        .I4(s_axi_bvalid_OBUF),
        .O(\FSM_sequential_wnext_reg[1]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \FSM_sequential_wstate[1]_i_1 
       (.I0(areset_IBUF),
        .O(areset));
  (* FSM_ENCODED_STATES = "WR_ADDR:01,WR_DATA:10,WR_IDEL:00,WR_RESP:11" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_wstate_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(wnext[0]),
        .Q(\FSM_sequential_wstate_reg_n_0_[0] ),
        .R(areset));
  (* FSM_ENCODED_STATES = "WR_ADDR:01,WR_DATA:10,WR_IDEL:00,WR_RESP:11" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_wstate_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(wnext[1]),
        .Q(\FSM_sequential_wstate_reg_n_0_[1] ),
        .R(areset));
  LUT4 #(
    .INIT(16'hF888)) 
    \__2/i_ 
       (.I0(rd_valid),
        .I1(\FSM_onehot_rstate_reg_n_0_[1] ),
        .I2(s_axi_rready_IBUF),
        .I3(\FSM_onehot_rstate_reg_n_0_[2] ),
        .O(\__2/i__n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[0] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [0]),
        .Q(rd_addr[0]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[10] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [10]),
        .Q(rd_addr[10]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[11] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [11]),
        .Q(rd_addr[11]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[12] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [12]),
        .Q(rd_addr[12]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[13] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [13]),
        .Q(rd_addr[13]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[14] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [14]),
        .Q(rd_addr[14]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[15] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [15]),
        .Q(rd_addr[15]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[16] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [16]),
        .Q(rd_addr[16]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[17] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [17]),
        .Q(rd_addr[17]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[18] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [18]),
        .Q(rd_addr[18]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[19] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [19]),
        .Q(rd_addr[19]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[1] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [1]),
        .Q(rd_addr[1]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[20] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [20]),
        .Q(rd_addr[20]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[21] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [21]),
        .Q(rd_addr[21]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[22] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [22]),
        .Q(rd_addr[22]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[23] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [23]),
        .Q(rd_addr[23]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[24] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [24]),
        .Q(rd_addr[24]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[25] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [25]),
        .Q(rd_addr[25]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[26] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [26]),
        .Q(rd_addr[26]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[27] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [27]),
        .Q(rd_addr[27]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[28] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [28]),
        .Q(rd_addr[28]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[29] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [29]),
        .Q(rd_addr[29]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[2] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [2]),
        .Q(rd_addr[2]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[30] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [30]),
        .Q(rd_addr[30]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[31] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [31]),
        .Q(rd_addr[31]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[3] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [3]),
        .Q(rd_addr[3]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[4] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [4]),
        .Q(rd_addr[4]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[5] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [5]),
        .Q(rd_addr[5]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[6] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [6]),
        .Q(rd_addr[6]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[7] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [7]),
        .Q(rd_addr[7]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[8] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [8]),
        .Q(rd_addr[8]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \rd_addr_reg[9] 
       (.C(CLK),
        .CE(rd_req_i_1_n_0),
        .D(\rd_addr_reg[31]_0 [9]),
        .Q(rd_addr[9]),
        .R(areset));
  LUT6 #(
    .INIT(64'hC8C8C8C8FFC8C8C8)) 
    \rd_data[31]_i_1 
       (.I0(\rd_data[31]_i_3_n_0 ),
        .I1(\rd_data[31]_i_4_n_0 ),
        .I2(\rd_data[31]_i_5_n_0 ),
        .I3(sram_ready),
        .I4(state__0[1]),
        .I5(state__0[0]),
        .O(E));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \rd_data[31]_i_10 
       (.I0(rd_addr[25]),
        .I1(rd_addr[24]),
        .I2(rd_addr[27]),
        .I3(rd_addr[26]),
        .O(\rd_data[31]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \rd_data[31]_i_11 
       (.I0(rd_addr[30]),
        .I1(rd_addr[31]),
        .I2(rd_addr[28]),
        .I3(rd_addr[29]),
        .I4(rd_addr[11]),
        .I5(rd_addr[10]),
        .O(\rd_data[31]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \rd_data[31]_i_3 
       (.I0(\rd_data[31]_i_6_n_0 ),
        .I1(\rd_data[31]_i_7_n_0 ),
        .I2(rd_addr[13]),
        .I3(rd_addr[12]),
        .I4(rd_addr[15]),
        .I5(rd_addr[14]),
        .O(\rd_data[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h0100)) 
    \rd_data[31]_i_4 
       (.I0(wr_req),
        .I1(state__0[0]),
        .I2(state__0[1]),
        .I3(rd_req),
        .O(\rd_data[31]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h000E)) 
    \rd_data[31]_i_5 
       (.I0(rd_addr[1]),
        .I1(rd_addr[0]),
        .I2(\rd_data[31]_i_8_n_0 ),
        .I3(\rd_data[31]_i_9_n_0 ),
        .O(\rd_data[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \rd_data[31]_i_6 
       (.I0(\rd_data[31]_i_10_n_0 ),
        .I1(rd_addr[21]),
        .I2(rd_addr[20]),
        .I3(rd_addr[23]),
        .I4(rd_addr[22]),
        .I5(\rd_data[31]_i_11_n_0 ),
        .O(\rd_data[31]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \rd_data[31]_i_7 
       (.I0(rd_addr[17]),
        .I1(rd_addr[16]),
        .I2(rd_addr[19]),
        .I3(rd_addr[18]),
        .O(\rd_data[31]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \rd_data[31]_i_8 
       (.I0(rd_addr[7]),
        .I1(rd_addr[6]),
        .I2(rd_addr[9]),
        .I3(rd_addr[8]),
        .O(\rd_data[31]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \rd_data[31]_i_9 
       (.I0(rd_addr[3]),
        .I1(rd_addr[2]),
        .I2(rd_addr[5]),
        .I3(rd_addr[4]),
        .O(\rd_data[31]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    rd_req_i_1
       (.I0(\FSM_onehot_rstate_reg_n_0_[0] ),
        .I1(s_axi_arvalid_IBUF),
        .O(rd_req_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    rd_req_reg
       (.C(CLK),
        .CE(1'b1),
        .D(rd_req_i_1_n_0),
        .Q(rd_req),
        .R(areset));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rd_resp[1]_i_1 
       (.I0(rd_req),
        .I1(state__0[1]),
        .O(rd_req_reg_0));
  FDRE #(
    .INIT(1'b0)) 
    s_axi_arready_reg
       (.C(CLK),
        .CE(\FSM_onehot_rstate_reg_n_0_[0] ),
        .D(s_axi_arvalid_IBUF),
        .Q(s_axi_arready_OBUF),
        .R(areset));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h2)) 
    s_axi_awready_i_1
       (.I0(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I1(\FSM_sequential_wstate_reg_n_0_[1] ),
        .O(s_axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    s_axi_awready_reg
       (.C(CLK),
        .CE(1'b1),
        .D(s_axi_awready_i_1_n_0),
        .Q(s_axi_awready_OBUF),
        .R(areset));
  LUT3 #(
    .INIT(8'h40)) 
    \s_axi_bresp[1]_i_1 
       (.I0(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I1(wr_done),
        .I2(\FSM_sequential_wstate_reg_n_0_[1] ),
        .O(\s_axi_bresp[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_bresp_reg[1] 
       (.C(CLK),
        .CE(\s_axi_bresp[1]_i_1_n_0 ),
        .D(wr_resp),
        .Q(s_axi_bresp_OBUF),
        .R(areset));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h77CC3000)) 
    s_axi_bvalid_i_1
       (.I0(s_axi_bready_IBUF),
        .I1(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I2(wr_done),
        .I3(\FSM_sequential_wstate_reg_n_0_[1] ),
        .I4(s_axi_bvalid_OBUF),
        .O(s_axi_bvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    s_axi_bvalid_reg
       (.C(CLK),
        .CE(1'b1),
        .D(s_axi_bvalid_i_1_n_0),
        .Q(s_axi_bvalid_OBUF),
        .R(areset));
  LUT2 #(
    .INIT(4'h8)) 
    \s_axi_rdata[31]_i_1 
       (.I0(\FSM_onehot_rstate_reg_n_0_[1] ),
        .I1(rd_valid),
        .O(\s_axi_rdata[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[0] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [0]),
        .Q(Q[0]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[10] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [10]),
        .Q(Q[10]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[11] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [11]),
        .Q(Q[11]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[12] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [12]),
        .Q(Q[12]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[13] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [13]),
        .Q(Q[13]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[14] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [14]),
        .Q(Q[14]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[15] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [15]),
        .Q(Q[15]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[16] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [16]),
        .Q(Q[16]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[17] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [17]),
        .Q(Q[17]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[18] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [18]),
        .Q(Q[18]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[19] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [19]),
        .Q(Q[19]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[1] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [1]),
        .Q(Q[1]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[20] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [20]),
        .Q(Q[20]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[21] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [21]),
        .Q(Q[21]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[22] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [22]),
        .Q(Q[22]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[23] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [23]),
        .Q(Q[23]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[24] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [24]),
        .Q(Q[24]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[25] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [25]),
        .Q(Q[25]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[26] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [26]),
        .Q(Q[26]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[27] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [27]),
        .Q(Q[27]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[28] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [28]),
        .Q(Q[28]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[29] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [29]),
        .Q(Q[29]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[2] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [2]),
        .Q(Q[2]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[30] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [30]),
        .Q(Q[30]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[31] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [31]),
        .Q(Q[31]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[3] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [3]),
        .Q(Q[3]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[4] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [4]),
        .Q(Q[4]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[5] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [5]),
        .Q(Q[5]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[6] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [6]),
        .Q(Q[6]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[7] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [7]),
        .Q(Q[7]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[8] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [8]),
        .Q(Q[8]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rdata_reg[9] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata_reg[31]_0 [9]),
        .Q(Q[9]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \s_axi_rresp_reg[1] 
       (.C(CLK),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(rd_resp),
        .Q(s_axi_rresp_OBUF),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    s_axi_rvalid_reg
       (.C(CLK),
        .CE(\__2/i__n_0 ),
        .D(\s_axi_rdata[31]_i_1_n_0 ),
        .Q(s_axi_rvalid_OBUF),
        .R(areset));
  LUT2 #(
    .INIT(4'h2)) 
    s_axi_wready_i_1
       (.I0(\FSM_sequential_wstate_reg_n_0_[1] ),
        .I1(\FSM_sequential_wstate_reg_n_0_[0] ),
        .O(s_axi_wready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    s_axi_wready_reg
       (.C(CLK),
        .CE(1'b1),
        .D(s_axi_wready_i_1_n_0),
        .Q(s_axi_wready_OBUF),
        .R(areset));
  LUT3 #(
    .INIT(8'hB8)) 
    \sram_addr[0]_i_1 
       (.I0(wr_addr[2]),
        .I1(wr_req),
        .I2(rd_addr[2]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sram_addr[1]_i_1 
       (.I0(wr_addr[3]),
        .I1(wr_req),
        .I2(rd_addr[3]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sram_addr[2]_i_1 
       (.I0(wr_addr[4]),
        .I1(wr_req),
        .I2(rd_addr[4]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sram_addr[3]_i_1 
       (.I0(wr_addr[5]),
        .I1(wr_req),
        .I2(rd_addr[5]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sram_addr[4]_i_1 
       (.I0(wr_addr[6]),
        .I1(wr_req),
        .I2(rd_addr[6]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sram_addr[5]_i_1 
       (.I0(wr_addr[7]),
        .I1(wr_req),
        .I2(rd_addr[7]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sram_addr[6]_i_1 
       (.I0(wr_addr[8]),
        .I1(wr_req),
        .I2(rd_addr[8]),
        .O(D[6]));
  LUT5 #(
    .INIT(32'h4F444444)) 
    \sram_addr[7]_i_1 
       (.I0(\rd_data[31]_i_5_n_0 ),
        .I1(\sram_addr[7]_i_3_n_0 ),
        .I2(wr_done_i_6_n_0),
        .I3(sram_wen_i_2_n_0),
        .I4(state__1),
        .O(\rd_addr_reg[1]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sram_addr[7]_i_2 
       (.I0(wr_addr[9]),
        .I1(wr_req),
        .I2(rd_addr[9]),
        .O(D[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \sram_addr[7]_i_3 
       (.I0(\sram_addr[7]_i_4_n_0 ),
        .I1(\rd_data[31]_i_4_n_0 ),
        .I2(\sram_addr[7]_i_5_n_0 ),
        .I3(\sram_addr[7]_i_6_n_0 ),
        .I4(\sram_addr[7]_i_7_n_0 ),
        .I5(\sram_addr[7]_i_8_n_0 ),
        .O(\sram_addr[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \sram_addr[7]_i_4 
       (.I0(rd_addr[24]),
        .I1(rd_addr[25]),
        .I2(rd_addr[22]),
        .I3(rd_addr[23]),
        .I4(rd_addr[21]),
        .I5(rd_addr[20]),
        .O(\sram_addr[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \sram_addr[7]_i_5 
       (.I0(rd_addr[31]),
        .I1(rd_addr[30]),
        .I2(rd_addr[19]),
        .I3(rd_addr[18]),
        .O(\sram_addr[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \sram_addr[7]_i_6 
       (.I0(rd_addr[27]),
        .I1(rd_addr[26]),
        .I2(rd_addr[29]),
        .I3(rd_addr[28]),
        .O(\sram_addr[7]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \sram_addr[7]_i_7 
       (.I0(rd_addr[11]),
        .I1(rd_addr[10]),
        .I2(rd_addr[13]),
        .I3(rd_addr[12]),
        .O(\sram_addr[7]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \sram_addr[7]_i_8 
       (.I0(rd_addr[17]),
        .I1(rd_addr[16]),
        .I2(rd_addr[15]),
        .I3(rd_addr[14]),
        .O(\sram_addr[7]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h30300055)) 
    sram_en_i_1
       (.I0(\rd_data[31]_i_5_n_0 ),
        .I1(wr_done_i_6_n_0),
        .I2(sram_wen_i_2_n_0),
        .I3(\rd_data[31]_i_3_n_0 ),
        .I4(wr_req),
        .O(wr_req_reg_3));
  LUT5 #(
    .INIT(32'h00001000)) 
    sram_wen_i_1
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(wr_req),
        .I3(sram_wen_i_2_n_0),
        .I4(wr_done_i_6_n_0),
        .O(\FSM_sequential_state_reg[1] ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFF7FFFFF)) 
    sram_wen_i_2
       (.I0(wr_addr[8]),
        .I1(wr_addr[7]),
        .I2(wr_addr[2]),
        .I3(wr_done_i_7_n_0),
        .I4(wr_done_i_4_n_0),
        .O(sram_wen_i_2_n_0));
  LUT4 #(
    .INIT(16'h4000)) 
    \wr_addr[31]_i_1 
       (.I0(\FSM_sequential_wstate_reg_n_0_[1] ),
        .I1(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I2(s_axi_awvalid_IBUF),
        .I3(s_axi_awready_OBUF),
        .O(\wr_addr[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[0] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [0]),
        .Q(wr_addr[0]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[10] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [10]),
        .Q(wr_addr[10]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[11] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [11]),
        .Q(wr_addr[11]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[12] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [12]),
        .Q(wr_addr[12]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[13] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [13]),
        .Q(wr_addr[13]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[14] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [14]),
        .Q(wr_addr[14]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[15] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [15]),
        .Q(wr_addr[15]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[16] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [16]),
        .Q(wr_addr[16]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[17] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [17]),
        .Q(wr_addr[17]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[18] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [18]),
        .Q(wr_addr[18]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[19] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [19]),
        .Q(wr_addr[19]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[1] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [1]),
        .Q(wr_addr[1]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[20] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [20]),
        .Q(wr_addr[20]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[21] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [21]),
        .Q(wr_addr[21]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[22] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [22]),
        .Q(wr_addr[22]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[23] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [23]),
        .Q(wr_addr[23]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[24] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [24]),
        .Q(wr_addr[24]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[25] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [25]),
        .Q(wr_addr[25]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[26] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [26]),
        .Q(wr_addr[26]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[27] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [27]),
        .Q(wr_addr[27]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[28] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [28]),
        .Q(wr_addr[28]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[29] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [29]),
        .Q(wr_addr[29]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[2] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [2]),
        .Q(wr_addr[2]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[30] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [30]),
        .Q(wr_addr[30]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[31] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [31]),
        .Q(wr_addr[31]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[3] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [3]),
        .Q(wr_addr[3]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[4] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [4]),
        .Q(wr_addr[4]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[5] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [5]),
        .Q(wr_addr[5]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[6] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [6]),
        .Q(wr_addr[6]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[7] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [7]),
        .Q(wr_addr[7]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[8] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [8]),
        .Q(wr_addr[8]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_addr_reg[9] 
       (.C(CLK),
        .CE(\wr_addr[31]_i_1_n_0 ),
        .D(\wr_addr_reg[31]_0 [9]),
        .Q(wr_addr[9]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[0] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [0]),
        .Q(\wr_data_reg[31]_0 [0]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[10] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [10]),
        .Q(\wr_data_reg[31]_0 [10]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[11] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [11]),
        .Q(\wr_data_reg[31]_0 [11]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[12] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [12]),
        .Q(\wr_data_reg[31]_0 [12]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[13] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [13]),
        .Q(\wr_data_reg[31]_0 [13]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[14] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [14]),
        .Q(\wr_data_reg[31]_0 [14]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[15] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [15]),
        .Q(\wr_data_reg[31]_0 [15]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[16] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [16]),
        .Q(\wr_data_reg[31]_0 [16]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[17] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [17]),
        .Q(\wr_data_reg[31]_0 [17]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[18] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [18]),
        .Q(\wr_data_reg[31]_0 [18]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[19] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [19]),
        .Q(\wr_data_reg[31]_0 [19]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[1] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [1]),
        .Q(\wr_data_reg[31]_0 [1]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[20] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [20]),
        .Q(\wr_data_reg[31]_0 [20]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[21] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [21]),
        .Q(\wr_data_reg[31]_0 [21]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[22] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [22]),
        .Q(\wr_data_reg[31]_0 [22]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[23] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [23]),
        .Q(\wr_data_reg[31]_0 [23]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[24] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [24]),
        .Q(\wr_data_reg[31]_0 [24]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[25] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [25]),
        .Q(\wr_data_reg[31]_0 [25]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[26] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [26]),
        .Q(\wr_data_reg[31]_0 [26]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[27] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [27]),
        .Q(\wr_data_reg[31]_0 [27]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[28] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [28]),
        .Q(\wr_data_reg[31]_0 [28]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[29] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [29]),
        .Q(\wr_data_reg[31]_0 [29]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[2] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [2]),
        .Q(\wr_data_reg[31]_0 [2]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[30] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [30]),
        .Q(\wr_data_reg[31]_0 [30]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[31] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [31]),
        .Q(\wr_data_reg[31]_0 [31]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[3] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [3]),
        .Q(\wr_data_reg[31]_0 [3]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[4] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [4]),
        .Q(\wr_data_reg[31]_0 [4]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[5] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [5]),
        .Q(\wr_data_reg[31]_0 [5]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[6] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [6]),
        .Q(\wr_data_reg[31]_0 [6]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[7] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [7]),
        .Q(\wr_data_reg[31]_0 [7]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[8] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [8]),
        .Q(\wr_data_reg[31]_0 [8]),
        .R(areset));
  FDRE #(
    .INIT(1'b0)) 
    \wr_data_reg[9] 
       (.C(CLK),
        .CE(wr_req_i_1_n_0),
        .D(\wr_data_reg[31]_1 [9]),
        .Q(\wr_data_reg[31]_0 [9]),
        .R(areset));
  LUT5 #(
    .INIT(32'hEEEEAAEA)) 
    wr_done_i_1
       (.I0(wr_done_reg),
        .I1(state__1),
        .I2(wr_done_i_4_n_0),
        .I3(wr_done_i_5_n_0),
        .I4(wr_done_i_6_n_0),
        .O(\FSM_sequential_state_reg[1]_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    wr_done_i_10
       (.I0(wr_addr[25]),
        .I1(wr_addr[24]),
        .I2(wr_addr[27]),
        .I3(wr_addr[26]),
        .O(wr_done_i_10_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    wr_done_i_11
       (.I0(wr_addr[17]),
        .I1(wr_addr[16]),
        .I2(wr_addr[19]),
        .I3(wr_addr[18]),
        .O(wr_done_i_11_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    wr_done_i_12
       (.I0(wr_addr[13]),
        .I1(wr_addr[12]),
        .I2(wr_addr[15]),
        .I3(wr_addr[14]),
        .O(wr_done_i_12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hE0)) 
    wr_done_i_4
       (.I0(wr_addr[1]),
        .I1(wr_addr[0]),
        .I2(wr_addr[9]),
        .O(wr_done_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hBFFF)) 
    wr_done_i_5
       (.I0(wr_done_i_7_n_0),
        .I1(wr_addr[2]),
        .I2(wr_addr[7]),
        .I3(wr_addr[8]),
        .O(wr_done_i_5_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    wr_done_i_6
       (.I0(wr_done_i_8_n_0),
        .I1(wr_done_i_9_n_0),
        .I2(wr_done_i_10_n_0),
        .I3(wr_done_i_11_n_0),
        .I4(wr_done_i_12_n_0),
        .O(wr_done_i_6_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    wr_done_i_7
       (.I0(wr_addr[4]),
        .I1(wr_addr[3]),
        .I2(wr_addr[6]),
        .I3(wr_addr[5]),
        .O(wr_done_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    wr_done_i_8
       (.I0(wr_addr[30]),
        .I1(wr_addr[31]),
        .I2(wr_addr[28]),
        .I3(wr_addr[29]),
        .I4(wr_addr[11]),
        .I5(wr_addr[10]),
        .O(wr_done_i_8_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    wr_done_i_9
       (.I0(wr_addr[21]),
        .I1(wr_addr[20]),
        .I2(wr_addr[23]),
        .I3(wr_addr[22]),
        .O(wr_done_i_9_n_0));
  LUT4 #(
    .INIT(16'h4000)) 
    wr_req_i_1
       (.I0(\FSM_sequential_wstate_reg_n_0_[0] ),
        .I1(s_axi_wvalid_IBUF),
        .I2(s_axi_wready_OBUF),
        .I3(\FSM_sequential_wstate_reg_n_0_[1] ),
        .O(wr_req_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    wr_req_reg
       (.C(CLK),
        .CE(1'b1),
        .D(wr_req_i_1_n_0),
        .Q(wr_req),
        .R(areset));
  LUT4 #(
    .INIT(16'h2F20)) 
    \wr_resp[1]_i_1 
       (.I0(wr_req),
        .I1(state__0[0]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(wr_resp),
        .O(wr_req_reg_2));
endmodule

(* AXI_ADDR_WIDTH = "32" *) (* DATA_WIDTH = "32" *) (* SRAM_ADDR_WIDTH = "8" *) 
(* NotValidForBitStream *)
module axi_sram_top
   (aclk,
    areset,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready);
  input aclk;
  input areset;
  input [31:0]s_axi_awaddr;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [31:0]s_axi_araddr;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;

  wire DUT_n_1;
  wire DUT_n_10;
  wire DUT_n_11;
  wire DUT_n_12;
  wire DUT_n_13;
  wire DUT_n_14;
  wire DUT_n_23;
  wire DUT_n_24;
  wire DUT_n_25;
  wire DUT_n_9;
  wire aclk;
  wire aclk_IBUF;
  wire aclk_IBUF_BUFG;
  wire areset;
  wire areset_IBUF;
  wire [7:0]p_1_in;
  wire [31:0]rd_data;
  wire [1:1]rd_resp;
  wire rd_valid;
  wire [31:0]rdata_out;
  wire [31:0]s_axi_araddr;
  wire [31:0]s_axi_araddr_IBUF;
  wire s_axi_arready;
  wire s_axi_arready_OBUF;
  wire s_axi_arvalid;
  wire s_axi_arvalid_IBUF;
  wire [31:0]s_axi_awaddr;
  wire [31:0]s_axi_awaddr_IBUF;
  wire s_axi_awready;
  wire s_axi_awready_OBUF;
  wire s_axi_awvalid;
  wire s_axi_awvalid_IBUF;
  wire s_axi_bready;
  wire s_axi_bready_IBUF;
  wire [1:0]s_axi_bresp;
  wire [0:0]s_axi_bresp_OBUF;
  wire s_axi_bvalid;
  wire s_axi_bvalid_OBUF;
  wire [31:0]s_axi_rdata;
  wire [31:0]s_axi_rdata_OBUF;
  wire s_axi_rready;
  wire s_axi_rready_IBUF;
  wire [1:0]s_axi_rresp;
  wire [0:0]s_axi_rresp_OBUF;
  wire s_axi_rvalid;
  wire s_axi_rvalid_OBUF;
  wire [31:0]s_axi_wdata;
  wire [31:0]s_axi_wdata_IBUF;
  wire s_axi_wready;
  wire s_axi_wready_OBUF;
  wire s_axi_wvalid;
  wire s_axi_wvalid_IBUF;
  wire [7:0]sram_addr;
  wire sram_cs;
  wire [31:0]sram_din;
  wire sram_en;
  wire [7:0]sram_pin_addr;
  wire sram_pin_wen;
  wire sram_ready;
  wire [31:0]sram_wdata;
  wire sram_wen;
  wire [1:0]state__0;
  wire [0:0]state__1;
  wire u_controller_n_10;
  wire u_controller_n_11;
  wire u_controller_n_12;
  wire u_controller_n_13;
  wire u_controller_n_9;
  wire u_sram_interface_n_1;
  wire u_sram_interface_n_4;
  wire [31:0]wr_data;
  wire wr_done;
  wire wr_req;
  wire [1:1]wr_resp;

initial begin
 $sdf_annotate("tb_axi_sram_top_time_synth.sdf",,,,"tool_control");
end
  axi_slave DUT
       (.CLK(aclk_IBUF_BUFG),
        .D(p_1_in),
        .E(DUT_n_12),
        .\FSM_sequential_state_reg[1] (DUT_n_13),
        .\FSM_sequential_state_reg[1]_0 (DUT_n_14),
        .Q(s_axi_rdata_OBUF),
        .areset(DUT_n_1),
        .areset_IBUF(areset_IBUF),
        .\rd_addr_reg[1]_0 (DUT_n_10),
        .\rd_addr_reg[31]_0 (s_axi_araddr_IBUF),
        .rd_req_reg_0(DUT_n_24),
        .rd_resp(rd_resp),
        .rd_valid(rd_valid),
        .s_axi_arready_OBUF(s_axi_arready_OBUF),
        .s_axi_arvalid_IBUF(s_axi_arvalid_IBUF),
        .s_axi_awready_OBUF(s_axi_awready_OBUF),
        .s_axi_awvalid_IBUF(s_axi_awvalid_IBUF),
        .s_axi_bready_IBUF(s_axi_bready_IBUF),
        .s_axi_bresp_OBUF(s_axi_bresp_OBUF),
        .s_axi_bvalid_OBUF(s_axi_bvalid_OBUF),
        .\s_axi_rdata_reg[31]_0 (rd_data),
        .s_axi_rready_IBUF(s_axi_rready_IBUF),
        .s_axi_rresp_OBUF(s_axi_rresp_OBUF),
        .s_axi_rvalid_OBUF(s_axi_rvalid_OBUF),
        .s_axi_wready_OBUF(s_axi_wready_OBUF),
        .s_axi_wvalid_IBUF(s_axi_wvalid_IBUF),
        .sram_ready(sram_ready),
        .state__0(state__0),
        .state__1(state__1),
        .\wr_addr_reg[31]_0 (s_axi_awaddr_IBUF),
        .\wr_data_reg[31]_0 (wr_data),
        .\wr_data_reg[31]_1 (s_axi_wdata_IBUF),
        .wr_done(wr_done),
        .wr_done_reg(u_controller_n_9),
        .wr_req(wr_req),
        .wr_req_reg_0(DUT_n_9),
        .wr_req_reg_1(DUT_n_11),
        .wr_req_reg_2(DUT_n_23),
        .wr_req_reg_3(DUT_n_25),
        .wr_resp(wr_resp));
  BUFG aclk_IBUF_BUFG_inst
       (.I(aclk_IBUF),
        .O(aclk_IBUF_BUFG));
  IBUF aclk_IBUF_inst
       (.I(aclk),
        .O(aclk_IBUF));
  IBUF areset_IBUF_inst
       (.I(areset),
        .O(areset_IBUF));
  IBUF \s_axi_araddr_IBUF[0]_inst 
       (.I(s_axi_araddr[0]),
        .O(s_axi_araddr_IBUF[0]));
  IBUF \s_axi_araddr_IBUF[10]_inst 
       (.I(s_axi_araddr[10]),
        .O(s_axi_araddr_IBUF[10]));
  IBUF \s_axi_araddr_IBUF[11]_inst 
       (.I(s_axi_araddr[11]),
        .O(s_axi_araddr_IBUF[11]));
  IBUF \s_axi_araddr_IBUF[12]_inst 
       (.I(s_axi_araddr[12]),
        .O(s_axi_araddr_IBUF[12]));
  IBUF \s_axi_araddr_IBUF[13]_inst 
       (.I(s_axi_araddr[13]),
        .O(s_axi_araddr_IBUF[13]));
  IBUF \s_axi_araddr_IBUF[14]_inst 
       (.I(s_axi_araddr[14]),
        .O(s_axi_araddr_IBUF[14]));
  IBUF \s_axi_araddr_IBUF[15]_inst 
       (.I(s_axi_araddr[15]),
        .O(s_axi_araddr_IBUF[15]));
  IBUF \s_axi_araddr_IBUF[16]_inst 
       (.I(s_axi_araddr[16]),
        .O(s_axi_araddr_IBUF[16]));
  IBUF \s_axi_araddr_IBUF[17]_inst 
       (.I(s_axi_araddr[17]),
        .O(s_axi_araddr_IBUF[17]));
  IBUF \s_axi_araddr_IBUF[18]_inst 
       (.I(s_axi_araddr[18]),
        .O(s_axi_araddr_IBUF[18]));
  IBUF \s_axi_araddr_IBUF[19]_inst 
       (.I(s_axi_araddr[19]),
        .O(s_axi_araddr_IBUF[19]));
  IBUF \s_axi_araddr_IBUF[1]_inst 
       (.I(s_axi_araddr[1]),
        .O(s_axi_araddr_IBUF[1]));
  IBUF \s_axi_araddr_IBUF[20]_inst 
       (.I(s_axi_araddr[20]),
        .O(s_axi_araddr_IBUF[20]));
  IBUF \s_axi_araddr_IBUF[21]_inst 
       (.I(s_axi_araddr[21]),
        .O(s_axi_araddr_IBUF[21]));
  IBUF \s_axi_araddr_IBUF[22]_inst 
       (.I(s_axi_araddr[22]),
        .O(s_axi_araddr_IBUF[22]));
  IBUF \s_axi_araddr_IBUF[23]_inst 
       (.I(s_axi_araddr[23]),
        .O(s_axi_araddr_IBUF[23]));
  IBUF \s_axi_araddr_IBUF[24]_inst 
       (.I(s_axi_araddr[24]),
        .O(s_axi_araddr_IBUF[24]));
  IBUF \s_axi_araddr_IBUF[25]_inst 
       (.I(s_axi_araddr[25]),
        .O(s_axi_araddr_IBUF[25]));
  IBUF \s_axi_araddr_IBUF[26]_inst 
       (.I(s_axi_araddr[26]),
        .O(s_axi_araddr_IBUF[26]));
  IBUF \s_axi_araddr_IBUF[27]_inst 
       (.I(s_axi_araddr[27]),
        .O(s_axi_araddr_IBUF[27]));
  IBUF \s_axi_araddr_IBUF[28]_inst 
       (.I(s_axi_araddr[28]),
        .O(s_axi_araddr_IBUF[28]));
  IBUF \s_axi_araddr_IBUF[29]_inst 
       (.I(s_axi_araddr[29]),
        .O(s_axi_araddr_IBUF[29]));
  IBUF \s_axi_araddr_IBUF[2]_inst 
       (.I(s_axi_araddr[2]),
        .O(s_axi_araddr_IBUF[2]));
  IBUF \s_axi_araddr_IBUF[30]_inst 
       (.I(s_axi_araddr[30]),
        .O(s_axi_araddr_IBUF[30]));
  IBUF \s_axi_araddr_IBUF[31]_inst 
       (.I(s_axi_araddr[31]),
        .O(s_axi_araddr_IBUF[31]));
  IBUF \s_axi_araddr_IBUF[3]_inst 
       (.I(s_axi_araddr[3]),
        .O(s_axi_araddr_IBUF[3]));
  IBUF \s_axi_araddr_IBUF[4]_inst 
       (.I(s_axi_araddr[4]),
        .O(s_axi_araddr_IBUF[4]));
  IBUF \s_axi_araddr_IBUF[5]_inst 
       (.I(s_axi_araddr[5]),
        .O(s_axi_araddr_IBUF[5]));
  IBUF \s_axi_araddr_IBUF[6]_inst 
       (.I(s_axi_araddr[6]),
        .O(s_axi_araddr_IBUF[6]));
  IBUF \s_axi_araddr_IBUF[7]_inst 
       (.I(s_axi_araddr[7]),
        .O(s_axi_araddr_IBUF[7]));
  IBUF \s_axi_araddr_IBUF[8]_inst 
       (.I(s_axi_araddr[8]),
        .O(s_axi_araddr_IBUF[8]));
  IBUF \s_axi_araddr_IBUF[9]_inst 
       (.I(s_axi_araddr[9]),
        .O(s_axi_araddr_IBUF[9]));
  OBUF s_axi_arready_OBUF_inst
       (.I(s_axi_arready_OBUF),
        .O(s_axi_arready));
  IBUF s_axi_arvalid_IBUF_inst
       (.I(s_axi_arvalid),
        .O(s_axi_arvalid_IBUF));
  IBUF \s_axi_awaddr_IBUF[0]_inst 
       (.I(s_axi_awaddr[0]),
        .O(s_axi_awaddr_IBUF[0]));
  IBUF \s_axi_awaddr_IBUF[10]_inst 
       (.I(s_axi_awaddr[10]),
        .O(s_axi_awaddr_IBUF[10]));
  IBUF \s_axi_awaddr_IBUF[11]_inst 
       (.I(s_axi_awaddr[11]),
        .O(s_axi_awaddr_IBUF[11]));
  IBUF \s_axi_awaddr_IBUF[12]_inst 
       (.I(s_axi_awaddr[12]),
        .O(s_axi_awaddr_IBUF[12]));
  IBUF \s_axi_awaddr_IBUF[13]_inst 
       (.I(s_axi_awaddr[13]),
        .O(s_axi_awaddr_IBUF[13]));
  IBUF \s_axi_awaddr_IBUF[14]_inst 
       (.I(s_axi_awaddr[14]),
        .O(s_axi_awaddr_IBUF[14]));
  IBUF \s_axi_awaddr_IBUF[15]_inst 
       (.I(s_axi_awaddr[15]),
        .O(s_axi_awaddr_IBUF[15]));
  IBUF \s_axi_awaddr_IBUF[16]_inst 
       (.I(s_axi_awaddr[16]),
        .O(s_axi_awaddr_IBUF[16]));
  IBUF \s_axi_awaddr_IBUF[17]_inst 
       (.I(s_axi_awaddr[17]),
        .O(s_axi_awaddr_IBUF[17]));
  IBUF \s_axi_awaddr_IBUF[18]_inst 
       (.I(s_axi_awaddr[18]),
        .O(s_axi_awaddr_IBUF[18]));
  IBUF \s_axi_awaddr_IBUF[19]_inst 
       (.I(s_axi_awaddr[19]),
        .O(s_axi_awaddr_IBUF[19]));
  IBUF \s_axi_awaddr_IBUF[1]_inst 
       (.I(s_axi_awaddr[1]),
        .O(s_axi_awaddr_IBUF[1]));
  IBUF \s_axi_awaddr_IBUF[20]_inst 
       (.I(s_axi_awaddr[20]),
        .O(s_axi_awaddr_IBUF[20]));
  IBUF \s_axi_awaddr_IBUF[21]_inst 
       (.I(s_axi_awaddr[21]),
        .O(s_axi_awaddr_IBUF[21]));
  IBUF \s_axi_awaddr_IBUF[22]_inst 
       (.I(s_axi_awaddr[22]),
        .O(s_axi_awaddr_IBUF[22]));
  IBUF \s_axi_awaddr_IBUF[23]_inst 
       (.I(s_axi_awaddr[23]),
        .O(s_axi_awaddr_IBUF[23]));
  IBUF \s_axi_awaddr_IBUF[24]_inst 
       (.I(s_axi_awaddr[24]),
        .O(s_axi_awaddr_IBUF[24]));
  IBUF \s_axi_awaddr_IBUF[25]_inst 
       (.I(s_axi_awaddr[25]),
        .O(s_axi_awaddr_IBUF[25]));
  IBUF \s_axi_awaddr_IBUF[26]_inst 
       (.I(s_axi_awaddr[26]),
        .O(s_axi_awaddr_IBUF[26]));
  IBUF \s_axi_awaddr_IBUF[27]_inst 
       (.I(s_axi_awaddr[27]),
        .O(s_axi_awaddr_IBUF[27]));
  IBUF \s_axi_awaddr_IBUF[28]_inst 
       (.I(s_axi_awaddr[28]),
        .O(s_axi_awaddr_IBUF[28]));
  IBUF \s_axi_awaddr_IBUF[29]_inst 
       (.I(s_axi_awaddr[29]),
        .O(s_axi_awaddr_IBUF[29]));
  IBUF \s_axi_awaddr_IBUF[2]_inst 
       (.I(s_axi_awaddr[2]),
        .O(s_axi_awaddr_IBUF[2]));
  IBUF \s_axi_awaddr_IBUF[30]_inst 
       (.I(s_axi_awaddr[30]),
        .O(s_axi_awaddr_IBUF[30]));
  IBUF \s_axi_awaddr_IBUF[31]_inst 
       (.I(s_axi_awaddr[31]),
        .O(s_axi_awaddr_IBUF[31]));
  IBUF \s_axi_awaddr_IBUF[3]_inst 
       (.I(s_axi_awaddr[3]),
        .O(s_axi_awaddr_IBUF[3]));
  IBUF \s_axi_awaddr_IBUF[4]_inst 
       (.I(s_axi_awaddr[4]),
        .O(s_axi_awaddr_IBUF[4]));
  IBUF \s_axi_awaddr_IBUF[5]_inst 
       (.I(s_axi_awaddr[5]),
        .O(s_axi_awaddr_IBUF[5]));
  IBUF \s_axi_awaddr_IBUF[6]_inst 
       (.I(s_axi_awaddr[6]),
        .O(s_axi_awaddr_IBUF[6]));
  IBUF \s_axi_awaddr_IBUF[7]_inst 
       (.I(s_axi_awaddr[7]),
        .O(s_axi_awaddr_IBUF[7]));
  IBUF \s_axi_awaddr_IBUF[8]_inst 
       (.I(s_axi_awaddr[8]),
        .O(s_axi_awaddr_IBUF[8]));
  IBUF \s_axi_awaddr_IBUF[9]_inst 
       (.I(s_axi_awaddr[9]),
        .O(s_axi_awaddr_IBUF[9]));
  OBUF s_axi_awready_OBUF_inst
       (.I(s_axi_awready_OBUF),
        .O(s_axi_awready));
  IBUF s_axi_awvalid_IBUF_inst
       (.I(s_axi_awvalid),
        .O(s_axi_awvalid_IBUF));
  IBUF s_axi_bready_IBUF_inst
       (.I(s_axi_bready),
        .O(s_axi_bready_IBUF));
  OBUF \s_axi_bresp_OBUF[0]_inst 
       (.I(s_axi_bresp_OBUF),
        .O(s_axi_bresp[0]));
  OBUF \s_axi_bresp_OBUF[1]_inst 
       (.I(s_axi_bresp_OBUF),
        .O(s_axi_bresp[1]));
  OBUF s_axi_bvalid_OBUF_inst
       (.I(s_axi_bvalid_OBUF),
        .O(s_axi_bvalid));
  OBUF \s_axi_rdata_OBUF[0]_inst 
       (.I(s_axi_rdata_OBUF[0]),
        .O(s_axi_rdata[0]));
  OBUF \s_axi_rdata_OBUF[10]_inst 
       (.I(s_axi_rdata_OBUF[10]),
        .O(s_axi_rdata[10]));
  OBUF \s_axi_rdata_OBUF[11]_inst 
       (.I(s_axi_rdata_OBUF[11]),
        .O(s_axi_rdata[11]));
  OBUF \s_axi_rdata_OBUF[12]_inst 
       (.I(s_axi_rdata_OBUF[12]),
        .O(s_axi_rdata[12]));
  OBUF \s_axi_rdata_OBUF[13]_inst 
       (.I(s_axi_rdata_OBUF[13]),
        .O(s_axi_rdata[13]));
  OBUF \s_axi_rdata_OBUF[14]_inst 
       (.I(s_axi_rdata_OBUF[14]),
        .O(s_axi_rdata[14]));
  OBUF \s_axi_rdata_OBUF[15]_inst 
       (.I(s_axi_rdata_OBUF[15]),
        .O(s_axi_rdata[15]));
  OBUF \s_axi_rdata_OBUF[16]_inst 
       (.I(s_axi_rdata_OBUF[16]),
        .O(s_axi_rdata[16]));
  OBUF \s_axi_rdata_OBUF[17]_inst 
       (.I(s_axi_rdata_OBUF[17]),
        .O(s_axi_rdata[17]));
  OBUF \s_axi_rdata_OBUF[18]_inst 
       (.I(s_axi_rdata_OBUF[18]),
        .O(s_axi_rdata[18]));
  OBUF \s_axi_rdata_OBUF[19]_inst 
       (.I(s_axi_rdata_OBUF[19]),
        .O(s_axi_rdata[19]));
  OBUF \s_axi_rdata_OBUF[1]_inst 
       (.I(s_axi_rdata_OBUF[1]),
        .O(s_axi_rdata[1]));
  OBUF \s_axi_rdata_OBUF[20]_inst 
       (.I(s_axi_rdata_OBUF[20]),
        .O(s_axi_rdata[20]));
  OBUF \s_axi_rdata_OBUF[21]_inst 
       (.I(s_axi_rdata_OBUF[21]),
        .O(s_axi_rdata[21]));
  OBUF \s_axi_rdata_OBUF[22]_inst 
       (.I(s_axi_rdata_OBUF[22]),
        .O(s_axi_rdata[22]));
  OBUF \s_axi_rdata_OBUF[23]_inst 
       (.I(s_axi_rdata_OBUF[23]),
        .O(s_axi_rdata[23]));
  OBUF \s_axi_rdata_OBUF[24]_inst 
       (.I(s_axi_rdata_OBUF[24]),
        .O(s_axi_rdata[24]));
  OBUF \s_axi_rdata_OBUF[25]_inst 
       (.I(s_axi_rdata_OBUF[25]),
        .O(s_axi_rdata[25]));
  OBUF \s_axi_rdata_OBUF[26]_inst 
       (.I(s_axi_rdata_OBUF[26]),
        .O(s_axi_rdata[26]));
  OBUF \s_axi_rdata_OBUF[27]_inst 
       (.I(s_axi_rdata_OBUF[27]),
        .O(s_axi_rdata[27]));
  OBUF \s_axi_rdata_OBUF[28]_inst 
       (.I(s_axi_rdata_OBUF[28]),
        .O(s_axi_rdata[28]));
  OBUF \s_axi_rdata_OBUF[29]_inst 
       (.I(s_axi_rdata_OBUF[29]),
        .O(s_axi_rdata[29]));
  OBUF \s_axi_rdata_OBUF[2]_inst 
       (.I(s_axi_rdata_OBUF[2]),
        .O(s_axi_rdata[2]));
  OBUF \s_axi_rdata_OBUF[30]_inst 
       (.I(s_axi_rdata_OBUF[30]),
        .O(s_axi_rdata[30]));
  OBUF \s_axi_rdata_OBUF[31]_inst 
       (.I(s_axi_rdata_OBUF[31]),
        .O(s_axi_rdata[31]));
  OBUF \s_axi_rdata_OBUF[3]_inst 
       (.I(s_axi_rdata_OBUF[3]),
        .O(s_axi_rdata[3]));
  OBUF \s_axi_rdata_OBUF[4]_inst 
       (.I(s_axi_rdata_OBUF[4]),
        .O(s_axi_rdata[4]));
  OBUF \s_axi_rdata_OBUF[5]_inst 
       (.I(s_axi_rdata_OBUF[5]),
        .O(s_axi_rdata[5]));
  OBUF \s_axi_rdata_OBUF[6]_inst 
       (.I(s_axi_rdata_OBUF[6]),
        .O(s_axi_rdata[6]));
  OBUF \s_axi_rdata_OBUF[7]_inst 
       (.I(s_axi_rdata_OBUF[7]),
        .O(s_axi_rdata[7]));
  OBUF \s_axi_rdata_OBUF[8]_inst 
       (.I(s_axi_rdata_OBUF[8]),
        .O(s_axi_rdata[8]));
  OBUF \s_axi_rdata_OBUF[9]_inst 
       (.I(s_axi_rdata_OBUF[9]),
        .O(s_axi_rdata[9]));
  IBUF s_axi_rready_IBUF_inst
       (.I(s_axi_rready),
        .O(s_axi_rready_IBUF));
  OBUF \s_axi_rresp_OBUF[0]_inst 
       (.I(s_axi_rresp_OBUF),
        .O(s_axi_rresp[0]));
  OBUF \s_axi_rresp_OBUF[1]_inst 
       (.I(s_axi_rresp_OBUF),
        .O(s_axi_rresp[1]));
  OBUF s_axi_rvalid_OBUF_inst
       (.I(s_axi_rvalid_OBUF),
        .O(s_axi_rvalid));
  IBUF \s_axi_wdata_IBUF[0]_inst 
       (.I(s_axi_wdata[0]),
        .O(s_axi_wdata_IBUF[0]));
  IBUF \s_axi_wdata_IBUF[10]_inst 
       (.I(s_axi_wdata[10]),
        .O(s_axi_wdata_IBUF[10]));
  IBUF \s_axi_wdata_IBUF[11]_inst 
       (.I(s_axi_wdata[11]),
        .O(s_axi_wdata_IBUF[11]));
  IBUF \s_axi_wdata_IBUF[12]_inst 
       (.I(s_axi_wdata[12]),
        .O(s_axi_wdata_IBUF[12]));
  IBUF \s_axi_wdata_IBUF[13]_inst 
       (.I(s_axi_wdata[13]),
        .O(s_axi_wdata_IBUF[13]));
  IBUF \s_axi_wdata_IBUF[14]_inst 
       (.I(s_axi_wdata[14]),
        .O(s_axi_wdata_IBUF[14]));
  IBUF \s_axi_wdata_IBUF[15]_inst 
       (.I(s_axi_wdata[15]),
        .O(s_axi_wdata_IBUF[15]));
  IBUF \s_axi_wdata_IBUF[16]_inst 
       (.I(s_axi_wdata[16]),
        .O(s_axi_wdata_IBUF[16]));
  IBUF \s_axi_wdata_IBUF[17]_inst 
       (.I(s_axi_wdata[17]),
        .O(s_axi_wdata_IBUF[17]));
  IBUF \s_axi_wdata_IBUF[18]_inst 
       (.I(s_axi_wdata[18]),
        .O(s_axi_wdata_IBUF[18]));
  IBUF \s_axi_wdata_IBUF[19]_inst 
       (.I(s_axi_wdata[19]),
        .O(s_axi_wdata_IBUF[19]));
  IBUF \s_axi_wdata_IBUF[1]_inst 
       (.I(s_axi_wdata[1]),
        .O(s_axi_wdata_IBUF[1]));
  IBUF \s_axi_wdata_IBUF[20]_inst 
       (.I(s_axi_wdata[20]),
        .O(s_axi_wdata_IBUF[20]));
  IBUF \s_axi_wdata_IBUF[21]_inst 
       (.I(s_axi_wdata[21]),
        .O(s_axi_wdata_IBUF[21]));
  IBUF \s_axi_wdata_IBUF[22]_inst 
       (.I(s_axi_wdata[22]),
        .O(s_axi_wdata_IBUF[22]));
  IBUF \s_axi_wdata_IBUF[23]_inst 
       (.I(s_axi_wdata[23]),
        .O(s_axi_wdata_IBUF[23]));
  IBUF \s_axi_wdata_IBUF[24]_inst 
       (.I(s_axi_wdata[24]),
        .O(s_axi_wdata_IBUF[24]));
  IBUF \s_axi_wdata_IBUF[25]_inst 
       (.I(s_axi_wdata[25]),
        .O(s_axi_wdata_IBUF[25]));
  IBUF \s_axi_wdata_IBUF[26]_inst 
       (.I(s_axi_wdata[26]),
        .O(s_axi_wdata_IBUF[26]));
  IBUF \s_axi_wdata_IBUF[27]_inst 
       (.I(s_axi_wdata[27]),
        .O(s_axi_wdata_IBUF[27]));
  IBUF \s_axi_wdata_IBUF[28]_inst 
       (.I(s_axi_wdata[28]),
        .O(s_axi_wdata_IBUF[28]));
  IBUF \s_axi_wdata_IBUF[29]_inst 
       (.I(s_axi_wdata[29]),
        .O(s_axi_wdata_IBUF[29]));
  IBUF \s_axi_wdata_IBUF[2]_inst 
       (.I(s_axi_wdata[2]),
        .O(s_axi_wdata_IBUF[2]));
  IBUF \s_axi_wdata_IBUF[30]_inst 
       (.I(s_axi_wdata[30]),
        .O(s_axi_wdata_IBUF[30]));
  IBUF \s_axi_wdata_IBUF[31]_inst 
       (.I(s_axi_wdata[31]),
        .O(s_axi_wdata_IBUF[31]));
  IBUF \s_axi_wdata_IBUF[3]_inst 
       (.I(s_axi_wdata[3]),
        .O(s_axi_wdata_IBUF[3]));
  IBUF \s_axi_wdata_IBUF[4]_inst 
       (.I(s_axi_wdata[4]),
        .O(s_axi_wdata_IBUF[4]));
  IBUF \s_axi_wdata_IBUF[5]_inst 
       (.I(s_axi_wdata[5]),
        .O(s_axi_wdata_IBUF[5]));
  IBUF \s_axi_wdata_IBUF[6]_inst 
       (.I(s_axi_wdata[6]),
        .O(s_axi_wdata_IBUF[6]));
  IBUF \s_axi_wdata_IBUF[7]_inst 
       (.I(s_axi_wdata[7]),
        .O(s_axi_wdata_IBUF[7]));
  IBUF \s_axi_wdata_IBUF[8]_inst 
       (.I(s_axi_wdata[8]),
        .O(s_axi_wdata_IBUF[8]));
  IBUF \s_axi_wdata_IBUF[9]_inst 
       (.I(s_axi_wdata[9]),
        .O(s_axi_wdata_IBUF[9]));
  OBUF s_axi_wready_OBUF_inst
       (.I(s_axi_wready_OBUF),
        .O(s_axi_wready));
  IBUF s_axi_wvalid_IBUF_inst
       (.I(s_axi_wvalid),
        .O(s_axi_wvalid_IBUF));
  sram_controller u_controller
       (.CLK(aclk_IBUF_BUFG),
        .D(p_1_in),
        .E(DUT_n_12),
        .\FSM_sequential_state_reg[0]_0 (DUT_n_11),
        .\FSM_sequential_state_reg[1]_0 (u_controller_n_9),
        .\FSM_sequential_state_reg[1]_1 (DUT_n_9),
        .Q(rd_data),
        .WEA(sram_pin_wen),
        .areset_IBUF(areset_IBUF),
        .rd_resp(rd_resp),
        .\rd_resp_reg[1]_0 (DUT_n_24),
        .rd_valid(rd_valid),
        .rdata_out(rdata_out),
        .\sram_addr_reg[0]_0 (DUT_n_10),
        .\sram_addr_reg[7]_0 (sram_addr),
        .sram_en(sram_en),
        .sram_en_reg_0(u_controller_n_10),
        .sram_en_reg_1(u_controller_n_13),
        .sram_en_reg_2(DUT_n_25),
        .sram_ready(sram_ready),
        .\sram_wdata_reg[0]_0 (DUT_n_1),
        .\sram_wdata_reg[0]_1 (DUT_n_13),
        .\sram_wdata_reg[31]_0 (sram_wdata),
        .\sram_wdata_reg[31]_1 (wr_data),
        .sram_wen(sram_wen),
        .sram_wen_reg_0(u_controller_n_11),
        .sram_wen_reg_1(u_controller_n_12),
        .state__0(state__0),
        .state__1(state__1),
        .state_reg(u_sram_interface_n_1),
        .wr_done(wr_done),
        .wr_done_reg_0(DUT_n_14),
        .wr_req(wr_req),
        .wr_resp(wr_resp),
        .\wr_resp_reg[1]_0 (DUT_n_23));
  single_port_sram u_sram
       (.CLK(aclk_IBUF_BUFG),
        .Q(sram_pin_addr),
        .WEA(sram_pin_wen),
        .mem_reg_0(u_sram_interface_n_4),
        .mem_reg_1(DUT_n_1),
        .mem_reg_2(sram_din),
        .rdata_out(rdata_out),
        .sram_cs(sram_cs));
  sram_interface u_sram_interface
       (.CLK(aclk_IBUF_BUFG),
        .D(sram_addr),
        .E(u_controller_n_13),
        .Q(sram_pin_addr),
        .SR(DUT_n_1),
        .WEA(sram_pin_wen),
        .sram_cs(sram_cs),
        .\sram_din_reg[0]_0 (u_controller_n_12),
        .\sram_din_reg[31]_0 (sram_din),
        .\sram_din_reg[31]_1 (sram_wdata),
        .sram_en(sram_en),
        .sram_ready(sram_ready),
        .sram_wen(sram_wen),
        .sram_wen_reg_0(u_controller_n_11),
        .state_reg_0(u_sram_interface_n_1),
        .state_reg_1(u_sram_interface_n_4),
        .state_reg_2(u_controller_n_10));
endmodule

module single_port_sram
   (rdata_out,
    CLK,
    sram_cs,
    mem_reg_0,
    mem_reg_1,
    Q,
    mem_reg_2,
    WEA);
  output [31:0]rdata_out;
  input CLK;
  input sram_cs;
  input mem_reg_0;
  input mem_reg_1;
  input [7:0]Q;
  input [31:0]mem_reg_2;
  input [0:0]WEA;

  wire CLK;
  wire [7:0]Q;
  wire [0:0]WEA;
  wire mem_reg_0;
  wire mem_reg_1;
  wire [31:0]mem_reg_2;
  wire [31:0]rdata_out;
  wire sram_cs;
  wire [15:14]NLW_mem_reg_DOBDO_UNCONNECTED;
  wire [1:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;

  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p2_d16" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d14" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "8192" *) 
  (* RTL_RAM_NAME = "axi_sram_top/u_sram/mem_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_ext_slice_begin = "18" *) 
  (* ram_ext_slice_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "17" *) 
  RAMB18E1 #(
    .DOA_REG(1),
    .DOB_REG(1),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(18),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("NO_CHANGE"),
    .WRITE_MODE_B("NO_CHANGE"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(18)) 
    mem_reg
       (.ADDRARDADDR({1'b0,1'b0,Q,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b0,Q,1'b0,1'b0,1'b0,1'b0}),
        .CLKARDCLK(CLK),
        .CLKBWRCLK(CLK),
        .DIADI(mem_reg_2[15:0]),
        .DIBDI({1'b1,1'b1,mem_reg_2[31:18]}),
        .DIPADIP(mem_reg_2[17:16]),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO(rdata_out[15:0]),
        .DOBDO({NLW_mem_reg_DOBDO_UNCONNECTED[15:14],rdata_out[31:18]}),
        .DOPADOP(rdata_out[17:16]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(sram_cs),
        .ENBWREN(sram_cs),
        .REGCEAREGCE(mem_reg_0),
        .REGCEB(mem_reg_0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(mem_reg_1),
        .RSTREGB(mem_reg_1),
        .WEA({WEA,WEA}),
        .WEBWE({1'b0,1'b0,WEA,WEA}));
endmodule

module sram_controller
   (state__0,
    rd_resp,
    wr_done,
    rd_valid,
    sram_wen,
    sram_en,
    wr_resp,
    state__1,
    \FSM_sequential_state_reg[1]_0 ,
    sram_en_reg_0,
    sram_wen_reg_0,
    sram_wen_reg_1,
    sram_en_reg_1,
    Q,
    \sram_addr_reg[7]_0 ,
    \sram_wdata_reg[31]_0 ,
    \sram_wdata_reg[0]_0 ,
    \FSM_sequential_state_reg[1]_1 ,
    CLK,
    \FSM_sequential_state_reg[0]_0 ,
    E,
    \rd_resp_reg[1]_0 ,
    wr_done_reg_0,
    \sram_wdata_reg[0]_1 ,
    \sram_addr_reg[0]_0 ,
    sram_en_reg_2,
    \wr_resp_reg[1]_0 ,
    wr_req,
    sram_ready,
    rdata_out,
    areset_IBUF,
    state_reg,
    WEA,
    D,
    \sram_wdata_reg[31]_1 );
  output [1:0]state__0;
  output [0:0]rd_resp;
  output wr_done;
  output rd_valid;
  output sram_wen;
  output sram_en;
  output [0:0]wr_resp;
  output [0:0]state__1;
  output \FSM_sequential_state_reg[1]_0 ;
  output sram_en_reg_0;
  output sram_wen_reg_0;
  output [0:0]sram_wen_reg_1;
  output [0:0]sram_en_reg_1;
  output [31:0]Q;
  output [7:0]\sram_addr_reg[7]_0 ;
  output [31:0]\sram_wdata_reg[31]_0 ;
  input \sram_wdata_reg[0]_0 ;
  input \FSM_sequential_state_reg[1]_1 ;
  input CLK;
  input \FSM_sequential_state_reg[0]_0 ;
  input [0:0]E;
  input \rd_resp_reg[1]_0 ;
  input wr_done_reg_0;
  input [0:0]\sram_wdata_reg[0]_1 ;
  input [0:0]\sram_addr_reg[0]_0 ;
  input sram_en_reg_2;
  input \wr_resp_reg[1]_0 ;
  input wr_req;
  input sram_ready;
  input [31:0]rdata_out;
  input areset_IBUF;
  input state_reg;
  input [0:0]WEA;
  input [7:0]D;
  input [31:0]\sram_wdata_reg[31]_1 ;

  wire CLK;
  wire [7:0]D;
  wire [0:0]E;
  wire \FSM_sequential_state_reg[0]_0 ;
  wire \FSM_sequential_state_reg[1]_0 ;
  wire \FSM_sequential_state_reg[1]_1 ;
  wire [31:0]Q;
  wire [0:0]WEA;
  wire areset_IBUF;
  wire [31:0]rd_data1_in;
  wire [0:0]rd_resp;
  wire \rd_resp_reg[1]_0 ;
  wire rd_valid;
  wire [31:0]rdata_out;
  wire [0:0]\sram_addr_reg[0]_0 ;
  wire [7:0]\sram_addr_reg[7]_0 ;
  wire sram_en;
  wire sram_en_reg_0;
  wire [0:0]sram_en_reg_1;
  wire sram_en_reg_2;
  wire sram_ready;
  wire \sram_wdata_reg[0]_0 ;
  wire [0:0]\sram_wdata_reg[0]_1 ;
  wire [31:0]\sram_wdata_reg[31]_0 ;
  wire [31:0]\sram_wdata_reg[31]_1 ;
  wire sram_wen;
  wire sram_wen_reg_0;
  wire [0:0]sram_wen_reg_1;
  wire [1:0]state__0;
  wire [0:0]state__1;
  wire state_reg;
  wire wr_done;
  wire wr_done_reg_0;
  wire wr_req;
  wire [0:0]wr_resp;
  wire \wr_resp_reg[1]_0 ;

  (* FSM_ENCODED_STATES = "S_IDEL:00,S_RD_WAIT:10,S_WR_WAIT:01" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\FSM_sequential_state_reg[0]_0 ),
        .Q(state__0[0]),
        .R(\sram_wdata_reg[0]_0 ));
  (* FSM_ENCODED_STATES = "S_IDEL:00,S_RD_WAIT:10,S_WR_WAIT:01" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\FSM_sequential_state_reg[1]_1 ),
        .Q(state__0[1]),
        .R(\sram_wdata_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[0]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[0]),
        .O(rd_data1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[10]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[10]),
        .O(rd_data1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[11]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[11]),
        .O(rd_data1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[12]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[12]),
        .O(rd_data1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[13]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[13]),
        .O(rd_data1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[14]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[14]),
        .O(rd_data1_in[14]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[15]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[15]),
        .O(rd_data1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[16]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[16]),
        .O(rd_data1_in[16]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[17]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[17]),
        .O(rd_data1_in[17]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[18]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[18]),
        .O(rd_data1_in[18]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[19]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[19]),
        .O(rd_data1_in[19]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[1]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[1]),
        .O(rd_data1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[20]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[20]),
        .O(rd_data1_in[20]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[21]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[21]),
        .O(rd_data1_in[21]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[22]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[22]),
        .O(rd_data1_in[22]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[23]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[23]),
        .O(rd_data1_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[24]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[24]),
        .O(rd_data1_in[24]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[25]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[25]),
        .O(rd_data1_in[25]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[26]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[26]),
        .O(rd_data1_in[26]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[27]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[27]),
        .O(rd_data1_in[27]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[28]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[28]),
        .O(rd_data1_in[28]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[29]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[29]),
        .O(rd_data1_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[2]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[2]),
        .O(rd_data1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[30]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[30]),
        .O(rd_data1_in[30]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[31]_i_2 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[31]),
        .O(rd_data1_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[3]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[3]),
        .O(rd_data1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[4]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[4]),
        .O(rd_data1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[5]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[5]),
        .O(rd_data1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[6]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[6]),
        .O(rd_data1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[7]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[7]),
        .O(rd_data1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[8]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[8]),
        .O(rd_data1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rd_data[9]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(rdata_out[9]),
        .O(rd_data1_in[9]));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[0] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[0]),
        .Q(Q[0]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[10] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[10]),
        .Q(Q[10]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[11] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[11]),
        .Q(Q[11]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[12] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[12]),
        .Q(Q[12]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[13] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[13]),
        .Q(Q[13]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[14] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[14]),
        .Q(Q[14]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[15] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[15]),
        .Q(Q[15]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[16] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[16]),
        .Q(Q[16]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[17] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[17]),
        .Q(Q[17]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[18] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[18]),
        .Q(Q[18]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[19] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[19]),
        .Q(Q[19]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[1] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[1]),
        .Q(Q[1]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[20] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[20]),
        .Q(Q[20]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[21] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[21]),
        .Q(Q[21]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[22] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[22]),
        .Q(Q[22]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[23] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[23]),
        .Q(Q[23]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[24] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[24]),
        .Q(Q[24]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[25] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[25]),
        .Q(Q[25]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[26] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[26]),
        .Q(Q[26]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[27] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[27]),
        .Q(Q[27]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[28] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[28]),
        .Q(Q[28]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[29] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[29]),
        .Q(Q[29]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[2] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[2]),
        .Q(Q[2]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[30] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[30]),
        .Q(Q[30]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[31] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[31]),
        .Q(Q[31]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[3] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[3]),
        .Q(Q[3]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[4] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[4]),
        .Q(Q[4]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[5] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[5]),
        .Q(Q[5]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[6] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[6]),
        .Q(Q[6]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[7] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[7]),
        .Q(Q[7]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[8] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[8]),
        .Q(Q[8]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_data_reg[9] 
       (.C(CLK),
        .CE(E),
        .D(rd_data1_in[9]),
        .Q(Q[9]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_resp_reg[1] 
       (.C(CLK),
        .CE(E),
        .D(\rd_resp_reg[1]_0 ),
        .Q(rd_resp),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    rd_valid_reg
       (.C(CLK),
        .CE(1'b1),
        .D(E),
        .Q(rd_valid),
        .R(\sram_wdata_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \sram_addr[7]_i_1__0 
       (.I0(sram_en),
        .I1(state_reg),
        .O(sram_en_reg_1));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[0] 
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(D[0]),
        .Q(\sram_addr_reg[7]_0 [0]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[1] 
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(D[1]),
        .Q(\sram_addr_reg[7]_0 [1]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[2] 
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(D[2]),
        .Q(\sram_addr_reg[7]_0 [2]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[3] 
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(D[3]),
        .Q(\sram_addr_reg[7]_0 [3]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[4] 
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(D[4]),
        .Q(\sram_addr_reg[7]_0 [4]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[5] 
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(D[5]),
        .Q(\sram_addr_reg[7]_0 [5]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[6] 
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(D[6]),
        .Q(\sram_addr_reg[7]_0 [6]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[7] 
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(D[7]),
        .Q(\sram_addr_reg[7]_0 [7]),
        .R(\sram_wdata_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sram_din[31]_i_1 
       (.I0(sram_wen),
        .I1(sram_en),
        .I2(state_reg),
        .O(sram_wen_reg_1));
  FDRE #(
    .INIT(1'b0)) 
    sram_en_reg
       (.C(CLK),
        .CE(\sram_addr_reg[0]_0 ),
        .D(sram_en_reg_2),
        .Q(sram_en),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[0] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [0]),
        .Q(\sram_wdata_reg[31]_0 [0]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[10] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [10]),
        .Q(\sram_wdata_reg[31]_0 [10]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[11] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [11]),
        .Q(\sram_wdata_reg[31]_0 [11]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[12] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [12]),
        .Q(\sram_wdata_reg[31]_0 [12]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[13] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [13]),
        .Q(\sram_wdata_reg[31]_0 [13]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[14] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [14]),
        .Q(\sram_wdata_reg[31]_0 [14]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[15] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [15]),
        .Q(\sram_wdata_reg[31]_0 [15]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[16] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [16]),
        .Q(\sram_wdata_reg[31]_0 [16]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[17] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [17]),
        .Q(\sram_wdata_reg[31]_0 [17]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[18] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [18]),
        .Q(\sram_wdata_reg[31]_0 [18]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[19] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [19]),
        .Q(\sram_wdata_reg[31]_0 [19]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[1] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [1]),
        .Q(\sram_wdata_reg[31]_0 [1]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[20] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [20]),
        .Q(\sram_wdata_reg[31]_0 [20]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[21] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [21]),
        .Q(\sram_wdata_reg[31]_0 [21]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[22] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [22]),
        .Q(\sram_wdata_reg[31]_0 [22]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[23] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [23]),
        .Q(\sram_wdata_reg[31]_0 [23]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[24] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [24]),
        .Q(\sram_wdata_reg[31]_0 [24]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[25] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [25]),
        .Q(\sram_wdata_reg[31]_0 [25]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[26] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [26]),
        .Q(\sram_wdata_reg[31]_0 [26]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[27] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [27]),
        .Q(\sram_wdata_reg[31]_0 [27]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[28] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [28]),
        .Q(\sram_wdata_reg[31]_0 [28]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[29] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [29]),
        .Q(\sram_wdata_reg[31]_0 [29]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[2] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [2]),
        .Q(\sram_wdata_reg[31]_0 [2]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[30] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [30]),
        .Q(\sram_wdata_reg[31]_0 [30]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[31] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [31]),
        .Q(\sram_wdata_reg[31]_0 [31]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[3] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [3]),
        .Q(\sram_wdata_reg[31]_0 [3]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[4] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [4]),
        .Q(\sram_wdata_reg[31]_0 [4]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[5] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [5]),
        .Q(\sram_wdata_reg[31]_0 [5]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[6] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [6]),
        .Q(\sram_wdata_reg[31]_0 [6]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[7] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [7]),
        .Q(\sram_wdata_reg[31]_0 [7]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[8] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [8]),
        .Q(\sram_wdata_reg[31]_0 [8]),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sram_wdata_reg[9] 
       (.C(CLK),
        .CE(\sram_wdata_reg[0]_1 ),
        .D(\sram_wdata_reg[31]_1 [9]),
        .Q(\sram_wdata_reg[31]_0 [9]),
        .R(\sram_wdata_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h2320)) 
    sram_wen_i_1__0
       (.I0(sram_wen),
        .I1(state_reg),
        .I2(sram_en),
        .I3(WEA),
        .O(sram_wen_reg_0));
  FDRE #(
    .INIT(1'b0)) 
    sram_wen_reg
       (.C(CLK),
        .CE(1'b1),
        .D(\sram_wdata_reg[0]_1 ),
        .Q(sram_wen),
        .R(\sram_wdata_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h58)) 
    state_i_1
       (.I0(areset_IBUF),
        .I1(sram_en),
        .I2(state_reg),
        .O(sram_en_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h40)) 
    wr_done_i_2
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(sram_ready),
        .O(\FSM_sequential_state_reg[1]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h10)) 
    wr_done_i_3
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(wr_req),
        .O(state__1));
  FDRE #(
    .INIT(1'b0)) 
    wr_done_reg
       (.C(CLK),
        .CE(1'b1),
        .D(wr_done_reg_0),
        .Q(wr_done),
        .R(\sram_wdata_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_resp_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\wr_resp_reg[1]_0 ),
        .Q(wr_resp),
        .R(\sram_wdata_reg[0]_0 ));
endmodule

module sram_interface
   (sram_ready,
    state_reg_0,
    sram_cs,
    WEA,
    state_reg_1,
    Q,
    \sram_din_reg[31]_0 ,
    SR,
    CLK,
    state_reg_2,
    sram_wen_reg_0,
    sram_en,
    sram_wen,
    E,
    D,
    \sram_din_reg[0]_0 ,
    \sram_din_reg[31]_1 );
  output sram_ready;
  output state_reg_0;
  output sram_cs;
  output [0:0]WEA;
  output state_reg_1;
  output [7:0]Q;
  output [31:0]\sram_din_reg[31]_0 ;
  input [0:0]SR;
  input CLK;
  input state_reg_2;
  input sram_wen_reg_0;
  input sram_en;
  input sram_wen;
  input [0:0]E;
  input [7:0]D;
  input [0:0]\sram_din_reg[0]_0 ;
  input [31:0]\sram_din_reg[31]_1 ;

  wire CLK;
  wire [7:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [0:0]SR;
  wire [0:0]WEA;
  wire sram_cs;
  wire sram_cs_i_1_n_0;
  wire [0:0]\sram_din_reg[0]_0 ;
  wire [31:0]\sram_din_reg[31]_0 ;
  wire [31:0]\sram_din_reg[31]_1 ;
  wire sram_en;
  wire sram_ready;
  wire sram_wen;
  wire sram_wen_reg_0;
  wire state_reg_0;
  wire state_reg_1;
  wire state_reg_2;

  LUT2 #(
    .INIT(4'h2)) 
    mem_reg_i_1
       (.I0(state_reg_0),
        .I1(sram_wen),
        .O(state_reg_1));
  FDRE #(
    .INIT(1'b0)) 
    ready_out_reg
       (.C(CLK),
        .CE(1'b1),
        .D(state_reg_0),
        .Q(sram_ready),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[0] 
       (.C(CLK),
        .CE(E),
        .D(D[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[1] 
       (.C(CLK),
        .CE(E),
        .D(D[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[2] 
       (.C(CLK),
        .CE(E),
        .D(D[2]),
        .Q(Q[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[3] 
       (.C(CLK),
        .CE(E),
        .D(D[3]),
        .Q(Q[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[4] 
       (.C(CLK),
        .CE(E),
        .D(D[4]),
        .Q(Q[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[5] 
       (.C(CLK),
        .CE(E),
        .D(D[5]),
        .Q(Q[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[6] 
       (.C(CLK),
        .CE(E),
        .D(D[6]),
        .Q(Q[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_addr_reg[7] 
       (.C(CLK),
        .CE(E),
        .D(D[7]),
        .Q(Q[7]),
        .R(SR));
  LUT3 #(
    .INIT(8'h54)) 
    sram_cs_i_1
       (.I0(state_reg_0),
        .I1(sram_en),
        .I2(sram_cs),
        .O(sram_cs_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    sram_cs_reg
       (.C(CLK),
        .CE(1'b1),
        .D(sram_cs_i_1_n_0),
        .Q(sram_cs),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[0] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [0]),
        .Q(\sram_din_reg[31]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[10] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [10]),
        .Q(\sram_din_reg[31]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[11] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [11]),
        .Q(\sram_din_reg[31]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[12] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [12]),
        .Q(\sram_din_reg[31]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[13] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [13]),
        .Q(\sram_din_reg[31]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[14] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [14]),
        .Q(\sram_din_reg[31]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[15] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [15]),
        .Q(\sram_din_reg[31]_0 [15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[16] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [16]),
        .Q(\sram_din_reg[31]_0 [16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[17] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [17]),
        .Q(\sram_din_reg[31]_0 [17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[18] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [18]),
        .Q(\sram_din_reg[31]_0 [18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[19] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [19]),
        .Q(\sram_din_reg[31]_0 [19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[1] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [1]),
        .Q(\sram_din_reg[31]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[20] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [20]),
        .Q(\sram_din_reg[31]_0 [20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[21] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [21]),
        .Q(\sram_din_reg[31]_0 [21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[22] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [22]),
        .Q(\sram_din_reg[31]_0 [22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[23] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [23]),
        .Q(\sram_din_reg[31]_0 [23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[24] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [24]),
        .Q(\sram_din_reg[31]_0 [24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[25] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [25]),
        .Q(\sram_din_reg[31]_0 [25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[26] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [26]),
        .Q(\sram_din_reg[31]_0 [26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[27] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [27]),
        .Q(\sram_din_reg[31]_0 [27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[28] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [28]),
        .Q(\sram_din_reg[31]_0 [28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[29] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [29]),
        .Q(\sram_din_reg[31]_0 [29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[2] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [2]),
        .Q(\sram_din_reg[31]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[30] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [30]),
        .Q(\sram_din_reg[31]_0 [30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[31] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [31]),
        .Q(\sram_din_reg[31]_0 [31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[3] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [3]),
        .Q(\sram_din_reg[31]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[4] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [4]),
        .Q(\sram_din_reg[31]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[5] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [5]),
        .Q(\sram_din_reg[31]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[6] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [6]),
        .Q(\sram_din_reg[31]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[7] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [7]),
        .Q(\sram_din_reg[31]_0 [7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[8] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [8]),
        .Q(\sram_din_reg[31]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \sram_din_reg[9] 
       (.C(CLK),
        .CE(\sram_din_reg[0]_0 ),
        .D(\sram_din_reg[31]_1 [9]),
        .Q(\sram_din_reg[31]_0 [9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    sram_wen_reg
       (.C(CLK),
        .CE(1'b1),
        .D(sram_wen_reg_0),
        .Q(WEA),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    state_reg
       (.C(CLK),
        .CE(1'b1),
        .D(state_reg_2),
        .Q(state_reg_0),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
