# Project_LiDAR_FPGA
FPGA-Based Real-Time LiDAR Obstacle Detection System

Project Overview

This project implements a real-time LiDAR obstacle detection system using the Zybo Z7-10 FPGA development board and the TFmini Plus LiDAR sensor. The system receives distance measurements through UART communication, processes the incoming data, and classifies obstacles into four severity levels.

The FPGA performs data decoding, moving average filtering, and obstacle detection, while the ARM processor displays the measurements through a serial terminal.

Hardware

Zybo Z7-10 development board
TFmini Plus LiDAR sensor
Raspberry Pi 5 (5V power supply for the LiDAR)
Onboard LEDs
Jumper wires
Software and Development Tools

Xilinx Vivado 2023.1
Xilinx Vitis 2023.1
Verilog HDL
C programming
System Features

Real-time UART communication at 115,200 bps
LiDAR frame decoding and checksum verification
Four-sample moving average filter
Configurable obstacle detection thresholds
AXI GPIO hardware-software communication
Real-time serial terminal output
Visual obstacle indication using onboard LEDs
Obstacle Detection Levels

Status

Distance

LED Output

Safe

Above 200 cm

0001

Caution

101–200 cm

0010

Warning

51–100 cm

0100

Critical

50 cm or below

1000

Simulation Results

Test Distance

Expected Status

Result

250 cm

Safe

PASS

150 cm

Caution

PASS

75 cm

Warning

PASS

25 cm

Critical

PASS

All four behavioral simulation test cases passed successfully.

Hardware Verification

The system was successfully tested using a physical TFmini Plus LiDAR sensor. Real-time distance measurements, filtered distance, signal strength, obstacle classification, and LED responses were demonstrated.

ECE 520/L — System-on-Chip Design with Lab
California State University, Northridge
Fall 2026
Author

Christian Casarrubias

References

Digilent, Zybo Z7 Reference Manual.
Digilent, Zybo Z7 Master XDC Constraints.
Benewake, TFmini Plus LiDAR — Manufacturer Documentation.
AMD Xilinx, Zynq-7000 SoC Technical Reference Manual (UG585).
AMD Xilinx, AXI GPIO Product Guide (PG144).
AMD Xilinx, Vivado Design Suite Documentation.
AMD Xilinx, Vitis Embedded Software Development Documentation.
Raspberry Pi, Raspberry Pi Hardware and GPIO Documentation.
California State University, Northridge, ECE 520/L — System-on-Chip Design with Lab: Final Project Guidelines, Fall 2026.
