module tti_register (
    input clk,
    input reset,
    input [79:0] dout_tdata,
    input dout_tvalid,
    output reg [31:0] tti_word,
    output reg tti_valid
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