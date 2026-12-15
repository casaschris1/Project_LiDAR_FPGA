`timescale 1ns / 1ps
module lidar_tb;
    reg clk = 0;
    reg rst = 1;
    reg lidar_rx;
    reg [15:0] caution_threshold = 200;
    reg [15:0] warning_threshold = 100;
    reg [15:0] critical_threshold = 50;
    wire [15:0] distance;
    wire [15:0] strength;
    wire [15:0] filtered_distance;
    wire distance_valid;
    wire filtered_valid;
    wire [3:0] led;
    wire [1:0] obstacle_level;
    localparam BIT_PERIOD = 8680;
    integer errors = 0;
    // 100 MHz clock
    always #5 clk = ~clk;
    // Device under test
    lidar_top dut (
        .clk(clk),
        .rst(rst),
        .lidar_rx(lidar_rx),
        .caution_threshold(caution_threshold),
        .warning_threshold(warning_threshold),
        .critical_threshold(critical_threshold),
        .distance(distance),
        .signal_strength(strength),
        .filtered_distance(filtered_distance),
        .distance_valid(distance_valid),
        .filtered_valid(filtered_valid),
        .led(led),
        .obstacle_level(obstacle_level)
    );
    // Transmit one UART byte
    task send_byte;
        input [7:0] data;
        integer i;
        begin
            lidar_rx = 0;
            #BIT_PERIOD;
            for (i = 0; i < 8; i = i + 1) begin
                lidar_rx = data[i];
                #BIT_PERIOD;
            end
                lidar_rx = 1;
                #BIT_PERIOD;
        end  
    endtask
    // Transmit a complete LiDAR frame
    task send_frame;
        input [15:0] dist;
        reg [7:0] checksum;
        begin
            checksum = 8'h59 + 8'h59
                     + dist[7:0] + dist[15:8]
                     + 8'h64 + 8'h00
                     + 8'h00 + 8'h00;
            send_byte(8'h59);
            send_byte(8'h59);
            send_byte(dist[7:0]);
            send_byte(dist[15:8]);
            send_byte(8'h64);
            send_byte(8'h00);
            send_byte(8'h00);
            send_byte(8'h00);
            send_byte(checksum);
            #1000;
        end 
    endtask
    // Check the hardware outputs
    task check_result;
        input [15:0] expected_distance;
        input [3:0] expected_led;
        input [1:0] expected_level;
        begin 
            if ((distance !== expected_distance) ||
                (filtered_distance !== expected_distance) ||
                (led !== expected_led) ||
                (obstacle_level !== expected_level)) begin
                errors = errors + 1;
                $display("FAIL: Expected distance=%d LED=%b Level=%b", 
                         expected_distance, expected_led, expected_level);
                $display("ACTUAL: Distance=%d Filtered=%d LED=%b Level=%b",
                         distance, filtered_distance, led, obstacle_level);        
            end else begin
                $display("PASS: Distance=%d cm LED=%b", 
                     filtered_distance, led);
            end 
        end
    endtask
    initial begin
        #100;
        rst = 0;
        #100;
        // Test 1: Safe
        repeat (4) send_frame(16'd250);
        check_result(16'd250, 4'b0001, 2'b00);
        // Test 2: Caution
        repeat (4) send_frame(16'd150);
        check_result(16'd150, 4'b0010, 2'b01);
        // Test 3: Warning
        repeat (4) send_frame(16'd75);
        check_result(16'd75, 4'b0100, 2'b10);
        // Test 4: Critical
        repeat (4) send_frame(16'd25);
        check_result(16'd25, 4'b1000, 2'b11);
        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TEST FAILED: %d errors", errors);
        $finish;
    end                                 
endmodule
        