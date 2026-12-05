`timescale 1ns / 1ps
 
module fifo (
    input wire write_clk,
    input wire read_clk,
    input wire reset,

    input wire write_en,
    input wire read_en,

    input wire [127:0] data_in,
    output reg [127:0] data_out,

    output wire fifo_full,
    output wire fifo_empty
);

    parameter DATA_WIDTH = 128;
    parameter ADDR_WIDTH = 4;
    parameter DEPTH = 16;

    // Memory
    reg [DATA_WIDTH-1:0] memory [0:DEPTH-1];

    // Binary and Gray-code pointers
    reg [ADDR_WIDTH:0] write_bin;
    reg [ADDR_WIDTH:0] write_gray;

    reg [ADDR_WIDTH:0] read_bin;
    reg [ADDR_WIDTH:0] read_gray;

    // Synchronized Gray pointers
    reg [ADDR_WIDTH:0] read_gray_sync1;
    reg [ADDR_WIDTH:0] read_gray_sync2;

    reg [ADDR_WIDTH:0] write_gray_sync1;
    reg [ADDR_WIDTH:0] write_gray_sync2;

    // Next pointer values
    wire [ADDR_WIDTH:0] write_bin_next;
    wire [ADDR_WIDTH:0] write_gray_next;

    wire [ADDR_WIDTH:0] read_bin_next;
    wire [ADDR_WIDTH:0] read_gray_next;

    wire write_accept;
    wire read_accept;

    reg full_reg;
    reg empty_reg;

    assign fifo_full  = full_reg;
    assign fifo_empty = empty_reg;

    // Accept operations only when allowed
    assign write_accept = write_en && !fifo_full;
    assign read_accept  = read_en && !fifo_empty;

    // Calculate next write pointer
    assign write_bin_next =
        write_bin + write_accept;

    assign write_gray_next =
        (write_bin_next >> 1) ^ write_bin_next;

    // Calculate next read pointer
    assign read_bin_next =
        read_bin + read_accept;

    assign read_gray_next =
        (read_bin_next >> 1) ^ read_bin_next;

    // Write pointer
    always @(posedge write_clk or posedge reset) begin
        if (reset) begin
            write_bin  <= 0;
            write_gray <= 0;
        end
        else begin
            write_bin  <= write_bin_next;
            write_gray <= write_gray_next;
        end
    end

    // Read pointer
    always @(posedge read_clk or posedge reset) begin
        if (reset) begin
            read_bin  <= 0;
            read_gray <= 0;
        end
        else begin
            read_bin  <= read_bin_next;
            read_gray <= read_gray_next;
        end
    end

    // Synchronize read pointer into write clock domain
    always @(posedge write_clk or posedge reset) begin
        if (reset) begin
            read_gray_sync1 <= 0;
            read_gray_sync2 <= 0;
        end
        else begin
            read_gray_sync1 <= read_gray;
            read_gray_sync2 <= read_gray_sync1;
        end
    end

    // Synchronize write pointer into read clock domain
    always @(posedge read_clk or posedge reset) begin
        if (reset) begin
            write_gray_sync1 <= 0;
            write_gray_sync2 <= 0;
        end
        else begin
            write_gray_sync1 <= write_gray;
            write_gray_sync2 <= write_gray_sync1;
        end
    end

    // Full flag
    always @(posedge write_clk or posedge reset) begin
        if (reset) begin
            full_reg <= 1'b0;
        end
        else begin
            full_reg <=
                (write_gray_next ==
                {~read_gray_sync2[ADDR_WIDTH:ADDR_WIDTH-1],
                  read_gray_sync2[ADDR_WIDTH-2:0]});
        end
    end

    // Empty flag
    always @(posedge read_clk or posedge reset) begin
        if (reset) begin
            empty_reg <= 1'b1;
        end
        else begin
            empty_reg <=
                (read_gray_next == write_gray_sync2);
        end
    end

    // Write data into the circular memory
    always @(posedge write_clk) begin
        if (!reset && write_accept) begin
            memory[write_bin[ADDR_WIDTH-1:0]] <= data_in;
        end
    end

    // Read data from memory
    always @(posedge read_clk) begin
        if (!reset && read_accept) begin
            data_out <= memory[read_bin[ADDR_WIDTH-1:0]];
        end
    end

endmodule 
