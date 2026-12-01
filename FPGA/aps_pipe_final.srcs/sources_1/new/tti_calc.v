module tti_calc (
    input clk,
    input reset,
    input [31:0] range_word,
    input [31:0] velocity_word,
    input class_valid,
    output reg [31:0] tti_word,
    output reg tti_valid
);
    wire [47:0] dividend_calc = {range_word, 16'b0};
    wire [79:0] dout_tdata;
    wire dout_tvalid;

    div_gen_0 div_inst (
        .aclk(clk),
        .s_axis_divisor_tdata(velocity_word),
        .s_axis_divisor_tvalid(class_valid),
        .s_axis_dividend_tdata(dividend_calc),
        .s_axis_dividend_tvalid(class_valid),
        .m_axis_dout_tdata(dout_tdata),
        .m_axis_dout_tvalid(dout_tvalid)
    );

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            tti_valid <= 0;
        end else begin
            tti_valid <= dout_tvalid;
            if (dout_tvalid)
                tti_word <= dout_tdata[63:32];
        end
    end
endmodule