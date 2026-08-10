`timescale 1ns/1ps

module digital_stopwatch_tb;

reg clk;
reg reset;
reg start;
wire [5:0] seconds;

// Instantiate stopwatch
digital_stopwatch uut(
    .clk(clk),
    .reset(reset),
    .start(start),
    .seconds(seconds)
);

// Clock generation
always #5 clk = ~clk;

// Waveform
initial begin
    $dumpfile("digital_stopwatch.vcd");
    $dumpvars(0, digital_stopwatch_tb);
end

// Test sequence
initial begin
    clk = 0;
    reset = 1;
    start = 0;

    // Reset
    #10 reset = 0;

    // Start counting
    #10 start = 1;

    // Count for 10 cycles
    #100;

    // Pause
    start = 0;
    #30;

    // Resume
    start = 1;
    #50;

    // Reset
    reset = 1;
    #10;
    reset = 0;

    #30;
    $finish;
end

// Display output
initial begin
    $monitor("Time=%0t | Start=%b | Reset=%b | Seconds=%02d",
              $time,start,reset,seconds);
end

endmodule