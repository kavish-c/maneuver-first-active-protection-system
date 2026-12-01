//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Mon Sep  7 15:45:48 2026
//Host        : LAPTOP-OKDAEC1L running 64-bit major release  (build 9200)
//Command     : generate_target aps_pipeline_bd.bd
//Design      : aps_pipeline_bd
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "aps_pipeline_bd,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=aps_pipeline_bd,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=16,numReposBlks=16,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=13,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "aps_pipeline_bd.hwdef" *) 
module aps_pipeline_bd
   (clk_reset,
    ext_reset,
    rx_uart,
    speed_sel,
    sys_clk,
    tx_final);
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.CLK_RESET RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.CLK_RESET, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input clk_reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.EXT_RESET RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.EXT_RESET, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input ext_reset;
  input rx_uart;
  input [1:0]speed_sel;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.SYS_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.SYS_CLK, CLK_DOMAIN aps_pipeline_bd_sys_clk, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input sys_clk;
  output tx_final;

  wire Net;
  wire [2:0]class_hold_0_threat_class_held;
  wire clk_reset_1;
  wire clk_wiz_0_clk_out1;
  wire clk_wiz_0_locked;
  wire [79:0]div_gen_0_m_axis_dout_tdata;
  wire div_gen_0_m_axis_dout_tvalid;
  wire [47:0]dividend_concat_0_dividend_out;
  wire [31:0]escape_check_0_escape_distance;
  wire escape_check_0_escape_feasible;
  wire escape_check_0_escape_valid;
  wire ext_reset_1;
  wire fusion_classifier_0_class_valid;
  wire fusion_classifier_0_is_guided;
  wire [2:0]fusion_classifier_0_threat_class;
  wire [31:0]pc_tx_sequencer_0_data_out;
  wire pc_tx_sequencer_0_start;
  wire proc_sys_reset_0_mb_reset;
  wire reaction_engine_0_decision_valid;
  wire [1:0]reaction_engine_0_measure;
  wire [31:0]reaction_timer_0_reaction_cycles;
  wire [31:0]rx_sequencer_0_range_word;
  wire [31:0]rx_sequencer_0_status_word;
  wire rx_sequencer_0_triplet_ready;
  wire [31:0]rx_sequencer_0_velocity_word;
  wire rx_uart_1;
  wire [1:0]speed_sel_1;
  wire [31:0]splash_lookup_0_splash_radius_m;
  wire sys_clk_1;
  wire [31:0]tti_calc_0_tti_word;
  wire [31:0]uart_rx_0_data_out;
  wire uart_rx_0_data_ready;
  wire uart_tx_0_busy;
  wire uart_tx_0_tx;
  wire [31:0]vehicle_velocity_sim_0_vehicle_velocity;

  assign clk_reset_1 = clk_reset;
  assign ext_reset_1 = ext_reset;
  assign rx_uart_1 = rx_uart;
  assign speed_sel_1 = speed_sel[1:0];
  assign sys_clk_1 = sys_clk;
  assign tx_final = uart_tx_0_tx;
  aps_pipeline_bd_class_hold_0_0 class_hold_0
       (.capture(fusion_classifier_0_class_valid),
        .clk(clk_wiz_0_clk_out1),
        .reset(proc_sys_reset_0_mb_reset),
        .threat_class_held(class_hold_0_threat_class_held),
        .threat_class_in(fusion_classifier_0_threat_class));
  aps_pipeline_bd_clk_wiz_0_0 clk_wiz_0
       (.clk_in1(sys_clk_1),
        .clk_out1(clk_wiz_0_clk_out1),
        .locked(clk_wiz_0_locked),
        .reset(clk_reset_1));
  aps_pipeline_bd_div_gen_0_0 div_gen_0
       (.aclk(clk_wiz_0_clk_out1),
        .m_axis_dout_tdata(div_gen_0_m_axis_dout_tdata),
        .m_axis_dout_tvalid(div_gen_0_m_axis_dout_tvalid),
        .s_axis_dividend_tdata(dividend_concat_0_dividend_out),
        .s_axis_dividend_tvalid(rx_sequencer_0_triplet_ready),
        .s_axis_divisor_tdata(rx_sequencer_0_velocity_word),
        .s_axis_divisor_tvalid(rx_sequencer_0_triplet_ready));
  aps_pipeline_bd_dividend_concat_0_0 dividend_concat_0
       (.dividend_out(dividend_concat_0_dividend_out),
        .range_word(rx_sequencer_0_range_word));
  aps_pipeline_bd_escape_check_0_0 escape_check_0
       (.clk(clk_wiz_0_clk_out1),
        .escape_distance(escape_check_0_escape_distance),
        .escape_feasible(escape_check_0_escape_feasible),
        .escape_valid(escape_check_0_escape_valid),
        .reset(proc_sys_reset_0_mb_reset),
        .splash_radius_m(splash_lookup_0_splash_radius_m),
        .tti_valid(Net),
        .tti_word(tti_calc_0_tti_word),
        .vehicle_velocity(vehicle_velocity_sim_0_vehicle_velocity));
  aps_pipeline_bd_fusion_classifier_0_0 fusion_classifier_0
       (.class_valid(fusion_classifier_0_class_valid),
        .clk(clk_wiz_0_clk_out1),
        .is_guided(fusion_classifier_0_is_guided),
        .reset(proc_sys_reset_0_mb_reset),
        .status_word(rx_sequencer_0_status_word),
        .threat_class(fusion_classifier_0_threat_class),
        .triplet_ready(rx_sequencer_0_triplet_ready),
        .velocity_word(rx_sequencer_0_velocity_word));
  aps_pipeline_bd_pc_tx_sequencer_0_0 pc_tx_sequencer_0
       (.clk(clk_wiz_0_clk_out1),
        .data_out(pc_tx_sequencer_0_data_out),
        .escape_distance_in(escape_check_0_escape_distance),
        .measure_in(reaction_engine_0_measure),
        .range_in(rx_sequencer_0_range_word),
        .reaction_cycles_in(reaction_timer_0_reaction_cycles),
        .reset(proc_sys_reset_0_mb_reset),
        .splash_radius_in(splash_lookup_0_splash_radius_m),
        .start(pc_tx_sequencer_0_start),
        .threat_class_in(class_hold_0_threat_class_held),
        .trigger(reaction_engine_0_decision_valid),
        .tti_in(tti_calc_0_tti_word),
        .uart_busy(uart_tx_0_busy),
        .vehicle_velocity_in(vehicle_velocity_sim_0_vehicle_velocity),
        .velocity_in(rx_sequencer_0_velocity_word));
  aps_pipeline_bd_proc_sys_reset_0_0 proc_sys_reset_0
       (.aux_reset_in(1'b1),
        .dcm_locked(clk_wiz_0_locked),
        .ext_reset_in(ext_reset_1),
        .mb_debug_sys_rst(1'b0),
        .mb_reset(proc_sys_reset_0_mb_reset),
        .slowest_sync_clk(clk_wiz_0_clk_out1));
  aps_pipeline_bd_reaction_engine_0_0 reaction_engine_0
       (.clk(clk_wiz_0_clk_out1),
        .decision_valid(reaction_engine_0_decision_valid),
        .escape_feasible(escape_check_0_escape_feasible),
        .escape_valid(escape_check_0_escape_valid),
        .is_guided(fusion_classifier_0_is_guided),
        .measure(reaction_engine_0_measure),
        .reset(proc_sys_reset_0_mb_reset),
        .threat_class(class_hold_0_threat_class_held));
  aps_pipeline_bd_reaction_timer_0_0 reaction_timer_0
       (.clk(clk_wiz_0_clk_out1),
        .decision_valid(reaction_engine_0_decision_valid),
        .reaction_cycles(reaction_timer_0_reaction_cycles),
        .reset(proc_sys_reset_0_mb_reset),
        .triplet_ready(rx_sequencer_0_triplet_ready));
  aps_pipeline_bd_rx_sequencer_0_0 rx_sequencer_0
       (.clk(clk_wiz_0_clk_out1),
        .range_word(rx_sequencer_0_range_word),
        .reset(proc_sys_reset_0_mb_reset),
        .rx_data(uart_rx_0_data_out),
        .rx_data_ready(uart_rx_0_data_ready),
        .status_word(rx_sequencer_0_status_word),
        .triplet_ready(rx_sequencer_0_triplet_ready),
        .velocity_word(rx_sequencer_0_velocity_word));
  aps_pipeline_bd_splash_lookup_0_0 splash_lookup_0
       (.splash_radius_m(splash_lookup_0_splash_radius_m),
        .threat_class(class_hold_0_threat_class_held));
  aps_pipeline_bd_tti_register_0_0 tti_register_0
       (.clk(clk_wiz_0_clk_out1),
        .dout_tdata(div_gen_0_m_axis_dout_tdata),
        .dout_tvalid(div_gen_0_m_axis_dout_tvalid),
        .reset(proc_sys_reset_0_mb_reset),
        .tti_valid(Net),
        .tti_word(tti_calc_0_tti_word));
  aps_pipeline_bd_uart_rx_0_0 uart_rx_0
       (.clk(clk_wiz_0_clk_out1),
        .data_out(uart_rx_0_data_out),
        .data_ready(uart_rx_0_data_ready),
        .reset(proc_sys_reset_0_mb_reset),
        .rx(rx_uart_1));
  aps_pipeline_bd_uart_tx_0_0 uart_tx_0
       (.busy(uart_tx_0_busy),
        .clk(clk_wiz_0_clk_out1),
        .data_in(pc_tx_sequencer_0_data_out),
        .reset(proc_sys_reset_0_mb_reset),
        .start(pc_tx_sequencer_0_start),
        .tx(uart_tx_0_tx));
  aps_pipeline_bd_vehicle_velocity_sim_0_0 vehicle_velocity_sim_0
       (.speed_sel(speed_sel_1),
        .vehicle_velocity(vehicle_velocity_sim_0_vehicle_velocity));
endmodule
