module fusion_classifier (
    input clk,
    input reset,
    input [31:0] velocity_word,
    input [31:0] status_word,
    input triplet_ready,

    output reg [2:0] threat_class,
    output reg is_guided,
    output reg class_valid
);

    // Projectile ID received from Stimulus Board
    wire [1:0] proj_id = status_word[4:3];

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            threat_class <= 3'd0;
            is_guided    <= 1'b0;
            class_valid  <= 1'b0;
        end
        else begin
            class_valid <= 1'b0;

            if (triplet_ready) begin

                case (proj_id)

                    2'd0: begin
                        threat_class <= 3'd1;   // RPG7
                        is_guided    <= 1'b0;
                    end

                    2'd1: begin
                        threat_class <= 3'd2;   // Tank
                        is_guided    <= 1'b0;
                    end

                    2'd2: begin
                        threat_class <= 3'd3;   // TOW
                        is_guided    <= 1'b1;
                    end

                    2'd3: begin
                        threat_class <= 3'd4;   // Javelin
                        is_guided    <= 1'b1;
                    end

                    default: begin
                        threat_class <= 3'd0;
                        is_guided    <= 1'b0;
                    end

                endcase

                class_valid <= 1'b1;
            end
        end
    end

endmodule