Embedded Software

LiDAR Application

The main C application runs on the ARM Cortex-A9 processor and communicates with the FPGA through AXI GPIO.

Configures obstacle detection thresholds.
Reads raw and filtered distance measurements.
Displays signal strength and obstacle status.
Provides continuous serial terminal output at 115,200 baud.
ARM Software Benchmark

The benchmark evaluates software processing performance using 100,000 synthetic LiDAR frames.

Parameter

Result

Iterations

100,000

Valid frames

100,000

Total execution time

50,823.329 µs

Average processing time

508.233 ns

Development environment: Xilinx Vitis 2023.1.

