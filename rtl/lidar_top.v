`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 10:26:21 PM
// Design Name: 
// Module Name: lidar_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module lidar_top(
    input wire clk,
    input wire rst,
    input wire lidar_rx,
    input wire [15:0] caution_threshold,
    input wire [15:0] warning_threshold,
    input wire [15:0] critical_threshold,
    output wire [15:0] distance,
    output wire [15:0] signal_strength,
    output wire [15:0] filtered_distance,
    output wire distance_valid,
    output wire filtered_valid,
    output wire [3:0] led,
    output wire [1:0] obstacle_level
);
    wire [7:0] rx_data;
    wire rx_valid;
    // UART Receiver
    uart_rx #(
        .CLK_FREQ(100_000_000),
        .BAUD_RATE(115200)
    ) uart_inst (
        .clk(clk),
        .rst(rst),
        .rx(lidar_rx),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );
    // LiDAR Frame Decoder
    lidar_decoder decoder_inst (
        .clk(clk),
        .rst(rst),
        .rx_data(rx_data),
        .rx_valid(rx_valid),
        .distance(distance),
        .strength(signal_strength),
        .distance_valid(distance_valid)
    );
    // Moving Average Filter
    moving_average filter_inst (
        .clk(clk),
        .rst(rst),
        .distance(distance),
        .distance_valid(distance_valid),
        .filtered_valid(filtered_valid),
        .filtered_distance(filtered_distance)
    );
    // Obstacle Detector
    obstacle_detector obstacle_inst (
        .clk(clk),
        .rst(rst),
        .filtered_distance(filtered_distance),
        .filtered_valid(filtered_valid),
        .caution_threshold(caution_threshold),
        .warning_threshold(warning_threshold),
        .critical_threshold(critical_threshold),
        .led(led),
        .obstacle_level(obstacle_level)
     );
endmodule
