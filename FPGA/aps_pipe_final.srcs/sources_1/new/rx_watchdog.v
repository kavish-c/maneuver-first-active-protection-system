module rx_watchdog #(
    parameter CLK_FREQ_HZ = 100000000,
    parameter TIMEOUT_MS = 5
)(
    input clk,
    input reset,
    input triplet_ready,
    output reg watchdog_reset
);
    localparam TIMEOUT_CYCLES = (CLK_FREQ_HZ / 1000) * TIMEOUT_MS;
    reg [31:0] counter;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 0;
            watchdog_reset <= 0;
        end else begin
            watchdog_reset <= 0;
            if (triplet_ready) begin
                counter <= 0;   // real data arrived, reset the watchdog timer
            end else if (counter < TIMEOUT_CYCLES - 1) begin
                counter <= counter + 1;
            end else begin
                counter <= 0;
                watchdog_reset <= 1;   // timed out -- pulse a reset
            end
        end
    end
endmodule