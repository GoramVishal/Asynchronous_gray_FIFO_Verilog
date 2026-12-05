`timescale 1ns/1ps

module fifo_tb;

reg write_clk;
reg read_clk;
reg reset;
reg write_en;
reg read_en;

reg [127:0] data_in;
wire [127:0] data_out;
wire fifo_full;
wire fifo_empty;

// DUT
fifo async_fifo (
    .write_clk(write_clk),
    .read_clk(read_clk),
    .reset(reset),
    .write_en(write_en),
    .read_en(read_en),
    .data_in(data_in),
    .data_out(data_out),
    .fifo_full(fifo_full),
    .fifo_empty(fifo_empty)
);

// Write clock: 50 MHz
initial write_clk = 0;
always #10 write_clk = ~write_clk;

// Read clock: 25 MHz
initial read_clk = 0;
always #20 read_clk = ~read_clk;

// Reset
initial begin
    reset    = 1;
    write_en = 0;
    read_en  = 0;
    data_in  = 0;

    #50;
    reset = 0;
end

// Writer
initial begin
    wait(reset == 0);

    @(negedge write_clk);
    write_en = 1;
    data_in = 128'd10;

    @(negedge write_clk); data_in = 128'd20;
    @(negedge write_clk); data_in = 128'd30;
    @(negedge write_clk); data_in = 128'd40;
    @(negedge write_clk); data_in = 128'd50;
    @(negedge write_clk); data_in = 128'd60;
    @(negedge write_clk); data_in = 128'd70;
    @(negedge write_clk); data_in = 128'd80;
    @(negedge write_clk); data_in = 128'd90;
    @(negedge write_clk); data_in = 128'd100;
    @(negedge write_clk); data_in = 128'd110;
    @(negedge write_clk); data_in = 128'd120;
    @(negedge write_clk); data_in = 128'd130;
    @(negedge write_clk); data_in = 128'd140;
    @(negedge write_clk); data_in = 128'd150;
    @(negedge write_clk); data_in = 128'd160;
    @(negedge write_clk); data_in = 128'd170;
    @(negedge write_clk); data_in = 128'd180;
    @(negedge write_clk); data_in = 128'd190;
    @(negedge write_clk); data_in = 128'd200;

    @(negedge write_clk); data_in = 128'd40;
    @(negedge write_clk); data_in = 128'd50;
    @(negedge write_clk); data_in = 128'd60;
    @(negedge write_clk); data_in = 128'd70;
    @(negedge write_clk); data_in = 128'd80;
    @(negedge write_clk); data_in = 128'd90;
    @(negedge write_clk); data_in = 128'd100;
    @(negedge write_clk); data_in = 128'd110;
    @(negedge write_clk); data_in = 128'd120;
    @(negedge write_clk); data_in = 128'd130;
    @(negedge write_clk); data_in = 128'd140;
    @(negedge write_clk); data_in = 128'd150;
    @(negedge write_clk); data_in = 128'd160;
    @(negedge write_clk); data_in = 128'd170;
    @(negedge write_clk); data_in = 128'd180;
    @(negedge write_clk); data_in = 128'd190;
    @(negedge write_clk); data_in = 128'd200;

    @(negedge write_clk);
    write_en = 0;
end

// Continuous reader
initial begin
    wait(reset == 0);

    forever begin
        @(negedge read_clk);

        if (!fifo_empty)
            read_en = 1;
        else
            read_en = 0;

        @(posedge read_clk);
        #1;

        if (read_en && !fifo_empty)
            $display("TIME=%0t READ DATA=%0d",
                     $time, data_out);
    end
end

// Simulation stop
initial begin
    #3000000;

    write_en = 0;
    read_en  = 0;

    $display("\n----- SIMULATION COMPLETED -----");
    $finish;
end

endmodule
