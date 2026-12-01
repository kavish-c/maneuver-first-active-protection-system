//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Mon Sep  7 15:45:48 2026
//Host        : LAPTOP-OKDAEC1L running 64-bit major release  (build 9200)
//Command     : generate_target aps_pipeline_bd_wrapper.bd
//Design      : aps_pipeline_bd_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module aps_pipeline_bd_wrapper
   (clk_reset,
    ext_reset,
    rx_uart,
    speed_sel,
    sys_clk,
    tx_final);
  input clk_reset;
  input ext_reset;
  input rx_uart;
  input [1:0]speed_sel;
  input sys_clk;
  output tx_final;

  wire clk_reset;
  wire ext_reset;
  wire rx_uart;
  wire [1:0]speed_sel;
  wire sys_clk;
  wire tx_final;

  aps_pipeline_bd aps_pipeline_bd_i
       (.clk_reset(clk_reset),
        .ext_reset(ext_reset),
        .rx_uart(rx_uart),
        .speed_sel(speed_sel),
        .sys_clk(sys_clk),
        .tx_final(tx_final));
endmodule
