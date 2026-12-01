module escape_check (
    input clk,
    input reset,
    input [31:0] vehicle_velocity,
    input [31:0] tti_word,
    input [31:0] splash_radius_m,
    input tti_valid,
    output reg escape_feasible,
    output reg [31:0] escape_distance,
    output reg escape_valid
);
    reg signed [63:0] mult_result_reg;
    reg [31:0] splash_radius_reg;
    reg valid_stage1;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            mult_result_reg <= 0;
            splash_radius_reg <= 0;
            valid_stage1 <= 0;
        end else begin
            mult_result_reg <= $signed(vehicle_velocity) * $signed(tti_word);
            splash_radius_reg <= splash_radius_m;
            valid_stage1 <= tti_valid;
        end
    end

    wire signed [31:0] escape_dist_comb = mult_result_reg[47:16];

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            escape_valid <= 0;
            escape_feasible <= 0;
            escape_distance <= 0;
        end else begin
            escape_valid <= valid_stage1;
            if (valid_stage1) begin
                escape_feasible <= (escape_dist_comb > $signed(splash_radius_reg));
                escape_distance <= escape_dist_comb;
            end
        end
    end
endmodule