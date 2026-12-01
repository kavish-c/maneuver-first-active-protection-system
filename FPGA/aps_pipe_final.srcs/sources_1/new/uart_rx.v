module uart_rx #(
    parameter CLK_FREQ_HZ = 100000000,
    parameter BAUD_RATE = 921600
)(
    input clk,
    input reset,
    input rx,
    output reg [31:0] data_out,
    output reg data_ready
);
    localparam CYCLES_PER_BIT = CLK_FREQ_HZ / BAUD_RATE;
    localparam IDLE=0, START_BIT=1, DATA_BITS=2, STOP_BIT=3;
    reg [2:0] state = IDLE;
    reg [15:0] clk_count = 0;
    reg [2:0] byte_index = 0;
    reg [2:0] bit_index = 0;
    reg [7:0] shift_reg;
    reg [31:0] assembled_data;

    // 2-stage synchronizer for the asynchronous rx input
    reg rx_sync1, rx_sync2;
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            rx_sync1 <= 1'b1;
            rx_sync2 <= 1'b1;
        end else begin
            rx_sync1 <= rx;
            rx_sync2 <= rx_sync1;
        end
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE; clk_count <= 0; byte_index <= 0; bit_index <= 0;
            data_ready <= 0;
        end else begin
            data_ready <= 0;
            case (state)
                IDLE: begin
                    if (rx_sync2 == 0) begin
                        state <= START_BIT;
                        clk_count <= 0;
                    end
                end
                START_BIT: begin
                    if (clk_count < (CYCLES_PER_BIT/2)-1) begin
                        clk_count <= clk_count + 1;
                    end else begin
                        clk_count <= 0;
                        bit_index <= 0;
                        state <= DATA_BITS;
                    end
                end
                DATA_BITS: begin
                    if (clk_count < CYCLES_PER_BIT-1) begin
                        clk_count <= clk_count + 1;
                    end else begin
                        clk_count <= 0;
                        shift_reg[bit_index] <= rx_sync2;
                        if (bit_index < 7) begin
                            bit_index <= bit_index + 1;
                        end else begin
                            state <= STOP_BIT;
                        end
                    end
                end
                STOP_BIT: begin
                    if (clk_count < CYCLES_PER_BIT-1) begin
                        clk_count <= clk_count + 1;
                    end else begin
                        clk_count <= 0;
                        assembled_data[byte_index*8 +: 8] <= shift_reg;
                        if (byte_index < 3) begin
                            byte_index <= byte_index + 1;
                            state <= IDLE;
                        end else begin
                            data_out <= {assembled_data[23:0], shift_reg};
                            data_ready <= 1;
                            byte_index <= 0;
                            state <= IDLE;
                        end
                    end
                end
            endcase
        end
    end
endmodule