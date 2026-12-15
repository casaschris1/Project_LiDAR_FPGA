`timescale 1ns / 1ps


module uart_rx #(
    parameter CLK_FREQ = 100_000_000,
    parameter BAUD_RATE = 115200
)( 
    input wire clk,
    input wire rst,
    input wire rx,
    output reg [7:0] rx_data,
    output reg rx_valid
);
    localparam CLKS_PER_BIT = CLK_FREQ / BAUD_RATE;
    localparam IDLE = 2'd0;
    localparam START = 2'd1;
    localparam DATA = 2'd2;
    localparam STOP = 2'd3;
    
    reg [1:0] state;
    reg [31:0] clk_count;
    reg [2:0] bit_index;
    reg [7:0] rx_shift;
    reg rx_sync1;
    reg rx_sync2;
    
    // Synchronize asynchronous UART input
    always @(posedge clk) begin
        if (rst) begin
            rx_sync1 <= 1'b1;
            rx_sync2 <= 1'b1;
        end else begin
            rx_sync1 <= rx;
            rx_sync2 <= rx_sync1;
        end 
     end 
     
     always @(posedge clk) begin
        if (rst) begin
            state <= IDLE;
            clk_count <= 0;
            bit_index <= 0;
            rx_shift <= 0;
            rx_data <= 0;
            rx_valid <= 0;
        end else begin
            rx_valid <= 0;
            case (state)
                IDLE: begin 
                    clk_count <= 0;
                    bit_index <= 0;
                    
                    if (rx_sync2 == 0)
                        state <= START;
                end 
                
                START: begin
                    if (clk_count == (CLKS_PER_BIT-1)/2) begin
                       clk_count <= 0;
                        
                       if (rx_sync2 == 0)
                            state <= DATA;
                       else 
                            state <= IDLE;
                   end else 
                       clk_count <= clk_count + 1;
               end 
               
               DATA: begin
                    if (clk_count == CLKS_PER_BIT-1) begin
                        clk_count <= 0;
                        rx_shift[bit_index] <= rx_sync2;
                        if (bit_index == 7)
                            state <= STOP;
                        else 
                            bit_index <= bit_index + 1;
                    end else
                    clk_count <= clk_count + 1;
               end 
               
               STOP: begin
                    if (clk_count == CLKS_PER_BIT-1) begin
                        clk_count <= 0;
                        if (rx_sync2 == 1) begin
                            rx_data <= rx_shift;
                            rx_valid <= 1;
                        end 
                        state <= IDLE;
                    end else 
                        clk_count <= clk_count + 1;
               end 
               
               default: state <= IDLE;
           endcase                    
       end               
   end 
endmodule
