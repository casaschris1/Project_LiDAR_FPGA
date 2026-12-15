`timescale 1ns / 1ps
module moving_average(
    input wire clk,
    input wire rst,
    input wire [15:0] distance,
    input wire distance_valid,
    output reg [15:0] filtered_distance,
    output reg filtered_valid
);
    reg [15:0] sample1;
    reg [15:0] sample2;
    reg [15:0] sample3;
    reg [2:0] sample_count;
    wire [17:0] sum;
    
    assign sum = {2'b00, distance}
               + {2'b00, sample1}
               + {2'b00, sample2}
               + {2'b00, sample3};
    always @(posedge clk) begin
        if (rst) begin
            sample1 <= 0;
            sample2 <= 0;
            sample3 <= 0;
            sample_count <= 0;
            filtered_distance <= 0;
            filtered_valid <= 0;
        end else begin
            filtered_valid <= 0;
            if (distance_valid) begin
                sample3 <= sample2;
                sample2 <= sample1;
                sample1 <= distance;
                if (sample_count < 3) begin
                    sample_count <= sample_count + 1;
                end else begin
                    filtered_distance <= sum[17:2];
                    filtered_valid <= 1;
                end  
            end
        end
    end                      
endmodule
