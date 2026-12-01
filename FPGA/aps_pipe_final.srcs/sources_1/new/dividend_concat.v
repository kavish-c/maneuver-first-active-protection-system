module dividend_concat (
    input [31:0] range_word,
    output [47:0] dividend_out
);
    assign dividend_out = {range_word, 16'b0};
endmodule