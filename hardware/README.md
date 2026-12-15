Hardware Design

The hardware architecture was developed in Vivado 2023.1 using the Zybo Z7-10 development board.

Block Design Components

ZYNQ7 Processing System
AXI Interconnect
Three AXI GPIO peripherals
Two Slice IP blocks
Processor System Reset
Custom LiDAR RTL module
Hardware Specifications

FPGA: Xilinx Zynq-7010
System clock: 100 MHz
UART baud rate: 115,200 bps
Distance data width: 16 bits
LED output width: 4 bits
Files

lidar_system.tcl — Vivado block design recreation script.
lidar_system_wrapper.xsa — Exported hardware platform for Vitis.
The design demonstrates hardware/software co-design by combining FPGA-based LiDAR processing with ARM-based configuration and monitoring.

