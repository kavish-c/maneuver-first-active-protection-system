module rx_sequencer (
    input clk,
    input reset,
    input [31:0] rx_data,
    input rx_data_ready,
    output reg [31:0] range_word,
    output reg [31:0] velocity_word,
    output reg [31:0] status_word,
    output reg triplet_ready
);
    localparam WAIT_RANGE=0, WAIT_VEL=1, WAIT_STATUS=2;
    reg [1:0] state = WAIT_RANGE;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= WAIT_RANGE;
            triplet_ready <= 0;
        end else begin
            triplet_ready <= 0;
            if (rx_data_ready) begin
                case (state)
                    WAIT_RANGE: begin range_word <= rx_data; state <= WAIT_VEL; end
                    WAIT_VEL:   begin velocity_word <= rx_data; state <= WAIT_STATUS; end
                    WAIT_STATUS:begin status_word <= rx_data; triplet_ready <= 1; state <= WAIT_RANGE; end
                endcase
            end
        end
    end
endmodule