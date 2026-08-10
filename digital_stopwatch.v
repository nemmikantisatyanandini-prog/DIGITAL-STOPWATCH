// Digital Stopwatch (00–59 seconds)

module digital_stopwatch(
    input wire clk,
    input wire reset,
    input wire start,
    output reg [5:0] seconds
);

always @(posedge clk) begin
    if (reset)
        seconds <= 6'd0;
    else if (start) begin
        if (seconds == 6'd59)
            seconds <= 6'd0;
        else
            seconds <= seconds + 1'b1;
    end
end

endmodule