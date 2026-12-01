# Maneuver-First Active Protection System for Unmanned Ground Vehicles

An FPGA-based Active Protection System (APS) prototype designed to assess incoming threats in real time and arbitrate between evasive maneuvers and hard-kill countermeasures.

## Project Overview

This project implements a real-time threat assessment and response arbitration pipeline using two Xilinx Spartan-7 FPGA boards.

The system processes simulated multi-sensor inputs, classifies incoming threats, estimates Time-to-Impact (TTI), evaluates maneuver feasibility, and selects an appropriate response.

The architecture follows a **maneuver-first approach**: evasive action is prioritized when feasible, while hard-kill engagement is reserved for situations where maneuvering is insufficient.

## System Architecture

The implementation is distributed across two FPGA boards:

- **Stimulus Generation Board:** Generates sensor stimulus corresponding to selected projectile trajectories.
- **APS Processing Board:** Performs threat classification, TTI estimation, maneuver feasibility assessment, and response arbitration.

Both boards operate at 100 MHz and communicate over UART.

## Technical Implementation

### FPGA Design

- Target device: Xilinx Spartan-7 XC7S50
- RTL implementation using Verilog
- Fixed-point arithmetic (Q16.16)
- Multi-sensor threat classification and fusion
- Velocity band-gating
- Time-to-Impact estimation
- Maneuver feasibility assessment
- Response arbitration and sequencing
- UART-based inter-board communication
- Block RAM-based stimulus storage

### Sensor Inputs

The system models four sensor modalities:

- Radar
- Laser Warning Receiver (LWR)
- Acoustic
- IR/UV

### Threat Scenarios

The stimulus generation pipeline models four threat types:

- RPG-7
- Tank kinetic-energy round
- TOW
- Javelin

### MATLAB Simulation

MATLAB is used to model projectile trajectories and generate sensor stimulus.

The simulation includes:
- Projectile flight dynamics
- Gravitational effects
- Quadratic aerodynamic drag
- Proportional-derivative (PD) beam-riding guidance for guided threats

Simulation outputs are converted into fixed-point data and exported as COE files for FPGA BRAM initialization.

## Performance

The current hardware implementation demonstrates:

- 100% threat classification accuracy across the tested threat scenarios
- 53 clock cycles (0.53 µs at 100 MHz) of internal processing latency
- 14 out of 16 tested scenarios resolved through maneuver-based responses

The internal processing latency is distinct from the complete sensor-to-decision latency, which also includes communication and stimulus-update delays.

## Repository Structure

```text
APS_GitHub/
├── FPGA/
│   ├── aps_pipe_final.xpr
│   └── aps_pipe_final.srcs/
│       ├── constrs_1/
│       └── sources_1/
│           ├── new/
│           └── bd/
├── MATLAB/
│   └── APS_Project/
│       ├── common/
│       ├── Javelin/
│       ├── RPG7/
│       ├── TankRound/
│       └── TOW/
└── Documentation/
    ├── Architecture/
    ├── Flowchart/
    └── Simulation_Results/
```

## Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- MATLAB
- FPGA-based digital system design
- Fixed-point arithmetic
- UART communication

## Project Status

The FPGA implementation and MATLAB simulation models are maintained in this repository. Architecture diagrams, response flowcharts, and simulation results will be added to the documentation as they are organized.

## Notes

This repository contains the project implementation and supporting simulation files. The associated research manuscript is maintained separately.