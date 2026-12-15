`timescale 1ns / 1ps

module obstacle_detector(
    input wire clk,
    input wire rst,
    input wire [15:0] filtered_distance,
    input wire filtered_valid,
    input wire [15:0] caution_threshold,
    input wire [15:0] warning_threshold,
    input wire [15:0] critical_threshold,
    output reg [3:0] led,
    output reg [1:0] obstacle_level
);
    always @(posedge clk) begin
        if (rst) begin
            led <= 4'b0000;
            obstacle_level <= 2'b00;
        end else if (filtered_valid) begin
            if (filtered_distance < critical_threshold) begin
                led <= 4'b1000;
                obstacle_level <= 2'b11;
            end else if (filtered_distance < warning_threshold) begin
                led <= 4'b0100;
                obstacle_level <= 2'b10;
            end else if (filtered_distance <= caution_threshold) begin
                led <= 4'b0010;
                obstacle_level <= 2'b01;
            end else begin
                led <= 4'b0001;
                obstacle_level <= 2'b00;
            end
        end
    end                  
endmodule
