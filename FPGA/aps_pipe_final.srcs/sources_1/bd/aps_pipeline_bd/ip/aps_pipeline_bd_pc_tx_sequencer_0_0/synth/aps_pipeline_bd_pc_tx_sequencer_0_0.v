// (c) Copyright 1995-2026 Xilinx, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:pc_tx_sequencer:1.0
// IP Revision: 1

(* X_CORE_INFO = "pc_tx_sequencer,Vivado 2018.3" *)
(* CHECK_LICENSE_TYPE = "aps_pipeline_bd_pc_tx_sequencer_0_0,pc_tx_sequencer,{}" *)
(* CORE_GENERATION_INFO = "aps_pipeline_bd_pc_tx_sequencer_0_0,pc_tx_sequencer,{x_ipProduct=Vivado 2018.3,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=pc_tx_sequencer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module aps_pipeline_bd_pc_tx_sequencer_0_0 (
  clk,
  reset,
  trigger,
  uart_busy,
  range_in,
  velocity_in,
  threat_class_in,
  tti_in,
  splash_radius_in,
  vehicle_velocity_in,
  measure_in,
  escape_distance_in,
  reaction_cycles_in,
  data_out,
  start
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
input wire clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *)
input wire reset;
input wire trigger;
input wire uart_busy;
input wire [31 : 0] range_in;
input wire [31 : 0] velocity_in;
input wire [2 : 0] threat_class_in;
input wire [31 : 0] tti_in;
input wire [31 : 0] splash_radius_in;
input wire [31 : 0] vehicle_velocity_in;
input wire [1 : 0] measure_in;
input wire [31 : 0] escape_distance_in;
input wire [31 : 0] reaction_cycles_in;
output wire [31 : 0] data_out;
output wire start;

  pc_tx_sequencer inst (
    .clk(clk),
    .reset(reset),
    .trigger(trigger),
    .uart_busy(uart_busy),
    .range_in(range_in),
    .velocity_in(velocity_in),
    .threat_class_in(threat_class_in),
    .tti_in(tti_in),
    .splash_radius_in(splash_radius_in),
    .vehicle_velocity_in(vehicle_velocity_in),
    .measure_in(measure_in),
    .escape_distance_in(escape_distance_in),
    .reaction_cycles_in(reaction_cycles_in),
    .data_out(data_out),
    .start(start)
  );
endmodule
