`timescale 1ns / 1ps

module lidar_decoder(
    input wire clk,
    input wire rst,
    input wire [7:0] rx_data,
    input wire rx_valid,
    output reg [15:0] distance,
    output reg [15:0] strength,
    output reg distance_valid
    );
        reg [3:0] byte_index;
        reg [7:0] checksum;
        reg [7:0] dist_low;
        reg [7:0] dist_high;
        reg [7:0] strength_low;
        reg [7:0] strength_high;
        always @(posedge clk) begin
            if (rst) begin
                byte_index <= 0;
                checksum <= 0;
                distance <= 0;
                strength <= 0;
                distance_valid <= 0;
                dist_low <= 0;
                dist_high <= 0;
                strength_low <= 0;
                strength_high <= 0;
            end else begin
                distance_valid <= 0;
                if (rx_valid) begin 
                    case (byte_index)
                    0: begin
                        if (rx_data == 8'h59) begin
                            checksum <= rx_data;
                            byte_index <= 1;
                        end 
                     end 
                     1: begin
                        if (rx_data == 8'h59) begin
                            checksum <= checksum + rx_data;
                            byte_index <= 2;
                         end else begin 
                            byte_index <= 0;
                         end 
                     end 
                     2: begin 
                        dist_low <= rx_data;
                        checksum <= checksum + rx_data;
                        byte_index <= 3;
                     end 
                     3: begin 
                        dist_high <= rx_data;
                        checksum <= checksum + rx_data;
                        byte_index <= 4;
                     end 
                     4: begin
                        strength_low <= rx_data;
                        checksum <= checksum + rx_data;
                        byte_index <= 5;
                     end 
                     5: begin
                        strength_high <= rx_data;
                        checksum <= checksum + rx_data;
                        byte_index <= 6;
                     end 
                     6: begin 
                        checksum <= checksum + rx_data;
                        byte_index <= 7;
                     end 
                     7: begin 
                        checksum <= checksum + rx_data;
                        byte_index <= 8;
                     end 
                     8: begin
                        // $display("DECODER: Distance=%d Calculated=%h Received=%h",
                                 // {dist_high, dist_low}, checksum, rx_data);
                                 // Removed because only needed for troubleshooting 
                        if (checksum == rx_data) begin
                        
                            distance <= {dist_high, dist_low};
                            strength <= {strength_high,
                                         strength_low};
                            distance_valid <= 1;
                        end    
                        byte_index <= 0;
                        checksum <= 0;
                     end                 
                     default: byte_index <= 0;
                 endcase
             end
         end
     end          
endmodule
