module class_hold (
    input clk,
    input reset,
    input [2:0] threat_class_in,
    input capture,              // pulse when a new classification is valid
    output reg [2:0] threat_class_held
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            threat_class_held <= 0;
        else if (capture)
            threat_class_held <= threat_class_in;
    end
endmodule