module rx_reset_combine (
    input manual_reset,
    input watchdog_reset,
    output combined_reset
);
    assign combined_reset = manual_reset | watchdog_reset;
endmodule