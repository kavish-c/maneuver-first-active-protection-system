module pc_tx_sequencer (
    input clk,
    input reset,
    input trigger,
    input uart_busy,
    input [31:0] range_in,
    input [31:0] velocity_in,
    input [2:0]  threat_class_in,
    input [31:0] tti_in,
    input [31:0] splash_radius_in,
    input [31:0] vehicle_velocity_in,
    input [1:0]  measure_in,
    input [31:0] escape_distance_in,
    input [31:0] reaction_cycles_in,
    output reg [31:0] data_out,
    output reg start
);
    localparam [31:0] SYNC_WORD = 32'hA5A5C3C3;
    localparam WAIT=0, S0=1, W0=2, S1=3, W1=4, S2=5, W2=6, S3=7, W3=8,
               S4=9, W4=10, S5=11, W5=12, S6=13, W6=14, S7=15, W7=16, S8=17, W8=18;
    reg [4:0] state = WAIT;

    reg [31:0] range_l, vel_l, tclass_l, tti_l, splash_l, vvel_l, measure_l, escdist_l, rxncyc_l;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= WAIT; start <= 0;
        end else begin
            start <= 0;
            case (state)
                WAIT: if (trigger) begin
                    range_l   <= range_in;
                    vel_l     <= velocity_in;
                    tclass_l  <= {29'b0, threat_class_in};
                    tti_l     <= tti_in;
                    splash_l  <= splash_radius_in;
                    vvel_l    <= vehicle_velocity_in;
                    measure_l <= {30'b0, measure_in};
                    escdist_l <= escape_distance_in;
                    rxncyc_l  <= reaction_cycles_in;
                    data_out <= SYNC_WORD; start <= 1; state <= W0;
                end
                W0: if (uart_busy) state <= S0;
                S0: if (!uart_busy) begin data_out<=range_l;   start<=1; state<=W1; end
                W1: if (uart_busy) state <= S1;
                S1: if (!uart_busy) begin data_out<=vel_l;     start<=1; state<=W2; end
                W2: if (uart_busy) state <= S2;
                S2: if (!uart_busy) begin data_out<=tclass_l;  start<=1; state<=W3; end
                W3: if (uart_busy) state <= S3;
                S3: if (!uart_busy) begin data_out<=tti_l;     start<=1; state<=W4; end
                W4: if (uart_busy) state <= S4;
                S4: if (!uart_busy) begin data_out<=splash_l;  start<=1; state<=W5; end
                W5: if (uart_busy) state <= S5;
                S5: if (!uart_busy) begin data_out<=vvel_l;    start<=1; state<=W6; end
                W6: if (uart_busy) state <= S6;
                S6: if (!uart_busy) begin data_out<=measure_l; start<=1; state<=W7; end
                W7: if (uart_busy) state <= S7;
                S7: if (!uart_busy) begin data_out<=escdist_l; start<=1; state<=W8; end
                W8: if (uart_busy) state <= S8;
                S8: if (!uart_busy) begin data_out<=rxncyc_l;  start<=1; state<=WAIT; end
            endcase
        end
    end
endmodule