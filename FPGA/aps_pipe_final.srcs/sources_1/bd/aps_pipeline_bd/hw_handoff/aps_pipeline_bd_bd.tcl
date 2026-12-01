
################################################################
# This is a generated script based on design: aps_pipeline_bd
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2018.3
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_msg_id "BD_TCL-109" "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source aps_pipeline_bd_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# class_hold, dividend_concat, escape_check, fusion_classifier, pc_tx_sequencer, reaction_engine, reaction_timer, rx_sequencer, splash_lookup, tti_register, uart_rx, uart_tx, vehicle_velocity_sim

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7s50csga324-1
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name aps_pipeline_bd

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_msg_id "BD_TCL-001" "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_msg_id "BD_TCL-002" "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_msg_id "BD_TCL-003" "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_msg_id "BD_TCL-004" "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_msg_id "BD_TCL-005" "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_msg_id "BD_TCL-114" "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set clk_reset [ create_bd_port -dir I -type rst clk_reset ]
  set_property -dict [ list \
   CONFIG.POLARITY {ACTIVE_HIGH} \
 ] $clk_reset
  set ext_reset [ create_bd_port -dir I -type rst ext_reset ]
  set rx_uart [ create_bd_port -dir I rx_uart ]
  set speed_sel [ create_bd_port -dir I -from 1 -to 0 speed_sel ]
  set sys_clk [ create_bd_port -dir I -type clk sys_clk ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {100000000} \
 ] $sys_clk
  set tx_final [ create_bd_port -dir O tx_final ]

  # Create instance: class_hold_0, and set properties
  set block_name class_hold
  set block_cell_name class_hold_0
  if { [catch {set class_hold_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $class_hold_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: clk_wiz_0, and set properties
  set clk_wiz_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clk_wiz_0 ]

  # Create instance: div_gen_0, and set properties
  set div_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:div_gen:5.1 div_gen_0 ]
  set_property -dict [ list \
   CONFIG.dividend_and_quotient_width {48} \
   CONFIG.divisor_width {32} \
   CONFIG.fractional_width {32} \
   CONFIG.latency {52} \
   CONFIG.remainder_type {Remainder} \
 ] $div_gen_0

  # Create instance: dividend_concat_0, and set properties
  set block_name dividend_concat
  set block_cell_name dividend_concat_0
  if { [catch {set dividend_concat_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $dividend_concat_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: escape_check_0, and set properties
  set block_name escape_check
  set block_cell_name escape_check_0
  if { [catch {set escape_check_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $escape_check_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: fusion_classifier_0, and set properties
  set block_name fusion_classifier
  set block_cell_name fusion_classifier_0
  if { [catch {set fusion_classifier_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $fusion_classifier_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: pc_tx_sequencer_0, and set properties
  set block_name pc_tx_sequencer
  set block_cell_name pc_tx_sequencer_0
  if { [catch {set pc_tx_sequencer_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $pc_tx_sequencer_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: proc_sys_reset_0, and set properties
  set proc_sys_reset_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 proc_sys_reset_0 ]

  # Create instance: reaction_engine_0, and set properties
  set block_name reaction_engine
  set block_cell_name reaction_engine_0
  if { [catch {set reaction_engine_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reaction_engine_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: reaction_timer_0, and set properties
  set block_name reaction_timer
  set block_cell_name reaction_timer_0
  if { [catch {set reaction_timer_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reaction_timer_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: rx_sequencer_0, and set properties
  set block_name rx_sequencer
  set block_cell_name rx_sequencer_0
  if { [catch {set rx_sequencer_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $rx_sequencer_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: splash_lookup_0, and set properties
  set block_name splash_lookup
  set block_cell_name splash_lookup_0
  if { [catch {set splash_lookup_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $splash_lookup_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: tti_register_0, and set properties
  set block_name tti_register
  set block_cell_name tti_register_0
  if { [catch {set tti_register_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $tti_register_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: uart_rx_0, and set properties
  set block_name uart_rx
  set block_cell_name uart_rx_0
  if { [catch {set uart_rx_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $uart_rx_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.BAUD_RATE {921600} \
 ] $uart_rx_0

  # Create instance: uart_tx_0, and set properties
  set block_name uart_tx
  set block_cell_name uart_tx_0
  if { [catch {set uart_tx_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $uart_tx_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.BAUD_RATE {921600} \
 ] $uart_tx_0

  # Create instance: vehicle_velocity_sim_0, and set properties
  set block_name vehicle_velocity_sim
  set block_cell_name vehicle_velocity_sim_0
  if { [catch {set vehicle_velocity_sim_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $vehicle_velocity_sim_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create port connections
  connect_bd_net -net Net [get_bd_pins escape_check_0/tti_valid] [get_bd_pins tti_register_0/tti_valid]
  connect_bd_net -net class_hold_0_threat_class_held [get_bd_pins class_hold_0/threat_class_held] [get_bd_pins pc_tx_sequencer_0/threat_class_in] [get_bd_pins reaction_engine_0/threat_class] [get_bd_pins splash_lookup_0/threat_class]
  connect_bd_net -net clk_reset_1 [get_bd_ports clk_reset] [get_bd_pins clk_wiz_0/reset]
  connect_bd_net -net clk_wiz_0_clk_out1 [get_bd_pins class_hold_0/clk] [get_bd_pins clk_wiz_0/clk_out1] [get_bd_pins div_gen_0/aclk] [get_bd_pins escape_check_0/clk] [get_bd_pins fusion_classifier_0/clk] [get_bd_pins pc_tx_sequencer_0/clk] [get_bd_pins proc_sys_reset_0/slowest_sync_clk] [get_bd_pins reaction_engine_0/clk] [get_bd_pins reaction_timer_0/clk] [get_bd_pins rx_sequencer_0/clk] [get_bd_pins tti_register_0/clk] [get_bd_pins uart_rx_0/clk] [get_bd_pins uart_tx_0/clk]
  connect_bd_net -net clk_wiz_0_locked [get_bd_pins clk_wiz_0/locked] [get_bd_pins proc_sys_reset_0/dcm_locked]
  connect_bd_net -net div_gen_0_m_axis_dout_tdata [get_bd_pins div_gen_0/m_axis_dout_tdata] [get_bd_pins tti_register_0/dout_tdata]
  connect_bd_net -net div_gen_0_m_axis_dout_tvalid [get_bd_pins div_gen_0/m_axis_dout_tvalid] [get_bd_pins tti_register_0/dout_tvalid]
  connect_bd_net -net dividend_concat_0_dividend_out [get_bd_pins div_gen_0/s_axis_dividend_tdata] [get_bd_pins dividend_concat_0/dividend_out]
  connect_bd_net -net escape_check_0_escape_distance [get_bd_pins escape_check_0/escape_distance] [get_bd_pins pc_tx_sequencer_0/escape_distance_in]
  connect_bd_net -net escape_check_0_escape_feasible [get_bd_pins escape_check_0/escape_feasible] [get_bd_pins reaction_engine_0/escape_feasible]
  connect_bd_net -net escape_check_0_escape_valid [get_bd_pins escape_check_0/escape_valid] [get_bd_pins reaction_engine_0/escape_valid]
  connect_bd_net -net ext_reset_1 [get_bd_ports ext_reset] [get_bd_pins proc_sys_reset_0/ext_reset_in]
  connect_bd_net -net fusion_classifier_0_class_valid [get_bd_pins class_hold_0/capture] [get_bd_pins fusion_classifier_0/class_valid]
  connect_bd_net -net fusion_classifier_0_is_guided [get_bd_pins fusion_classifier_0/is_guided] [get_bd_pins reaction_engine_0/is_guided]
  connect_bd_net -net fusion_classifier_0_threat_class [get_bd_pins class_hold_0/threat_class_in] [get_bd_pins fusion_classifier_0/threat_class]
  connect_bd_net -net pc_tx_sequencer_0_data_out [get_bd_pins pc_tx_sequencer_0/data_out] [get_bd_pins uart_tx_0/data_in]
  connect_bd_net -net pc_tx_sequencer_0_start [get_bd_pins pc_tx_sequencer_0/start] [get_bd_pins uart_tx_0/start]
  connect_bd_net -net proc_sys_reset_0_mb_reset [get_bd_pins class_hold_0/reset] [get_bd_pins escape_check_0/reset] [get_bd_pins fusion_classifier_0/reset] [get_bd_pins pc_tx_sequencer_0/reset] [get_bd_pins proc_sys_reset_0/mb_reset] [get_bd_pins reaction_engine_0/reset] [get_bd_pins reaction_timer_0/reset] [get_bd_pins rx_sequencer_0/reset] [get_bd_pins tti_register_0/reset] [get_bd_pins uart_rx_0/reset] [get_bd_pins uart_tx_0/reset]
  connect_bd_net -net reaction_engine_0_decision_valid [get_bd_pins pc_tx_sequencer_0/trigger] [get_bd_pins reaction_engine_0/decision_valid] [get_bd_pins reaction_timer_0/decision_valid]
  connect_bd_net -net reaction_engine_0_measure [get_bd_pins pc_tx_sequencer_0/measure_in] [get_bd_pins reaction_engine_0/measure]
  connect_bd_net -net reaction_timer_0_reaction_cycles [get_bd_pins pc_tx_sequencer_0/reaction_cycles_in] [get_bd_pins reaction_timer_0/reaction_cycles]
  connect_bd_net -net rx_sequencer_0_range_word [get_bd_pins dividend_concat_0/range_word] [get_bd_pins pc_tx_sequencer_0/range_in] [get_bd_pins rx_sequencer_0/range_word]
  connect_bd_net -net rx_sequencer_0_status_word [get_bd_pins fusion_classifier_0/status_word] [get_bd_pins rx_sequencer_0/status_word]
  connect_bd_net -net rx_sequencer_0_triplet_ready [get_bd_pins div_gen_0/s_axis_dividend_tvalid] [get_bd_pins div_gen_0/s_axis_divisor_tvalid] [get_bd_pins fusion_classifier_0/triplet_ready] [get_bd_pins reaction_timer_0/triplet_ready] [get_bd_pins rx_sequencer_0/triplet_ready]
  connect_bd_net -net rx_sequencer_0_velocity_word [get_bd_pins div_gen_0/s_axis_divisor_tdata] [get_bd_pins fusion_classifier_0/velocity_word] [get_bd_pins pc_tx_sequencer_0/velocity_in] [get_bd_pins rx_sequencer_0/velocity_word]
  connect_bd_net -net rx_uart_1 [get_bd_ports rx_uart] [get_bd_pins uart_rx_0/rx]
  connect_bd_net -net speed_sel_1 [get_bd_ports speed_sel] [get_bd_pins vehicle_velocity_sim_0/speed_sel]
  connect_bd_net -net splash_lookup_0_splash_radius_m [get_bd_pins escape_check_0/splash_radius_m] [get_bd_pins pc_tx_sequencer_0/splash_radius_in] [get_bd_pins splash_lookup_0/splash_radius_m]
  connect_bd_net -net sys_clk_1 [get_bd_ports sys_clk] [get_bd_pins clk_wiz_0/clk_in1]
  connect_bd_net -net tti_calc_0_tti_word [get_bd_pins escape_check_0/tti_word] [get_bd_pins pc_tx_sequencer_0/tti_in] [get_bd_pins tti_register_0/tti_word]
  connect_bd_net -net uart_rx_0_data_out [get_bd_pins rx_sequencer_0/rx_data] [get_bd_pins uart_rx_0/data_out]
  connect_bd_net -net uart_rx_0_data_ready [get_bd_pins rx_sequencer_0/rx_data_ready] [get_bd_pins uart_rx_0/data_ready]
  connect_bd_net -net uart_tx_0_busy [get_bd_pins pc_tx_sequencer_0/uart_busy] [get_bd_pins uart_tx_0/busy]
  connect_bd_net -net uart_tx_0_tx [get_bd_ports tx_final] [get_bd_pins uart_tx_0/tx]
  connect_bd_net -net vehicle_velocity_sim_0_vehicle_velocity [get_bd_pins escape_check_0/vehicle_velocity] [get_bd_pins pc_tx_sequencer_0/vehicle_velocity_in] [get_bd_pins vehicle_velocity_sim_0/vehicle_velocity]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


