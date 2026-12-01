module uart_tx #(
    parameter CLK_FREQ_HZ = 100000000,
    parameter BAUD_RATE = 115200
)(
    input clk,
    input reset,
    input [31:0] data_in,
    input start,
    output reg tx,
    output reg busy
);
    localparam CYCLES_PER_BIT = CLK_FREQ_HZ / BAUD_RATE;
    localparam IDLE=0, START_BIT=1, DATA_BITS=2, STOP_BIT=3;

    reg [2:0] state = IDLE;
    reg [15:0] clk_count = 0;
    reg [2:0] byte_index = 0;
    reg [2:0] bit_index = 0;
    reg [7:0] shift_reg;
    reg [31:0] latched_data;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE; tx <= 1; busy <= 0; clk_count <= 0;
            byte_index <= 0; bit_index <= 0;
        end else begin
            case (state)
                IDLE: begin
                    tx <= 1;
                    if (start) begin
                        latched_data <= data_in;
                        byte_index <= 0;
                        busy <= 1;
                        state <= START_BIT;
                        clk_count <= 0;
                    end
                end
                START_BIT: begin
                    tx <= 0;
                    if (clk_count < CYCLES_PER_BIT-1)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        shift_reg <= latched_data[byte_index*8 +: 8];
                        bit_index <= 0;
                        state <= DATA_BITS;
                    end
                end
                DATA_BITS: begin
                    tx <= shift_reg[bit_index];
                    if (clk_count < CYCLES_PER_BIT-1)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        if (bit_index < 7)
                            bit_index <= bit_index + 1;
                        else
                            state <= STOP_BIT;
                    end
                end
                STOP_BIT: begin
                    tx <= 1;
                    if (clk_count < CYCLES_PER_BIT-1)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        if (byte_index < 3) begin
                            byte_index <= byte_index + 1;
                            state <= START_BIT;
                        end else begin
                            busy <= 0;
                            state <= IDLE;
                        end
                    end
                end
            endcase
        end
    end
endmodule