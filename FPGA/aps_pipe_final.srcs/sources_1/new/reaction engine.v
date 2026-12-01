module reaction_engine (
    input clk,
    input reset,
    input [2:0] threat_class,       // now fed from class_hold
    input is_guided,
    input escape_feasible,
    input escape_valid,
    output reg [1:0] measure,       // 0=none, 1=maneuver only, 2=maneuver+softkill, 3=hardkill cue
    output reg decision_valid
);
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            measure <= 0;
            decision_valid <= 0;
        end else begin
            decision_valid <= escape_valid;
            if (escape_valid) begin
                if (threat_class == 3'd0)
                    measure <= 2'd0;
                else if (!escape_feasible)
                    measure <= 2'd3;
                else if (is_guided)
                    measure <= 2'd2;
                else
                    measure <= 2'd1;
            end
        end
    end
endmodule