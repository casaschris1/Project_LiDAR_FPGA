Project Running Instructions

1. Required Hardware

Zybo Z7-10 development board
TFmini Plus LiDAR sensor
Raspberry Pi 5 with power supply
USB JTAG/UART cable
Jumper wires
2. Required Software

Vivado 2023.1
Vitis 2023.1
Serial terminal
3. Download the Project

Download the complete Vivado and Vitis project archives from the Releases section of this repository. Extract both archives before opening the projects.

4. Vivado Hardware Setup

Open the Vivado project.
Open the lidar_system block design.
Validate the block design.
Run synthesis and implementation.
Generate the bitstream.
Export the hardware as an XSA file with the bitstream included.
5. Behavioral Simulation

Set lidar_tb.v as the simulation top module.
Select Run Behavioral Simulation.
Enter run all in the Tcl Console.
Verify that all four obstacle detection test cases pass.
6. Physical Hardware Connections

The Raspberry Pi 5 is used exclusively to supply power to the LiDAR sensor.

Connection

Destination

LiDAR VCC

Raspberry Pi physical pin 2 (5V)

LiDAR GND

Raspberry Pi physical pin 6 (GND)

LiDAR TX

Zybo Pmod JA pin 1

LiDAR RX

Not connected

Raspberry Pi physical pin 9

Zybo Pmod GND

Power off both boards before connecting the hardware. Verify the sensor pinout, cable mapping, and voltage compatibility before applying power. Do not connect 5V directly to a Zybo Pmod signal pin.

7. Vitis Software Setup

Open Vitis 2023.1.
Import the archived Vitis projects.
Update the hardware specification using the exported XSA file if necessary.
Build lidar_platform.
Build lidar_app.
Connect the Zybo board to the computer.
Launch lidar_app on the hardware.
8. Serial Terminal Configuration

Setting

Value

Baud Rate

115200

Data Bits

8

Stop Bits

1

Parity

None

Flow Control

None

Select the COM port associated with the Zybo board.

9. Observe the Results

Place an object in front of the LiDAR sensor and gradually change its distance. The terminal displays the raw distance, filtered distance, signal strength, and obstacle status.

Filtered Distance

Status

LED

Above 200 cm

Safe

LD0

100–200 cm

Caution

LD1

50–99 cm

Warning

LD2

Below 50 cm

Critical

LD3

Example terminal output:

Raw: 150 cm | Filtered: 150 cm | Strength: 450 | Status: CAUTION

The signal strength varies depending on the object and environmental conditions.

Zero or stale readings should not be interpreted as confirmation that the surroundings are safe.

10. Optional ARM Performance Benchmark

Build and launch lidar_benchmark in Vitis to measure the software processing time for 100,000 synthetic LiDAR frames.

11. Demonstration

A video of the successful physical implementation is available in the demo directory.

