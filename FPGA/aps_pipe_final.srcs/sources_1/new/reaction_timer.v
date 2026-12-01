    module reaction_timer (
        input clk,
        input reset,
        input triplet_ready,
        input decision_valid,
        output reg [31:0] reaction_cycles
    );
        reg [31:0] free_counter;
        reg [31:0] start_cycle;
    
        always @(posedge clk or posedge reset) begin
            if (reset)
                free_counter <= 0;
            else
                free_counter <= free_counter + 1;
        end
    
        always @(posedge clk or posedge reset) begin
            if (reset) begin
                start_cycle <= 0;
                reaction_cycles <= 0;
            end else begin
                if (triplet_ready)
                    start_cycle <= free_counter;
                if (decision_valid)
                    reaction_cycles <= free_counter - start_cycle;
            end
        end
    endmodule