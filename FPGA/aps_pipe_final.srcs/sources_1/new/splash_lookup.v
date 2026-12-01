module splash_lookup (
    input [2:0] threat_class,
    output reg [31:0] splash_radius_m
);
    always @(*) begin
        case (threat_class)
            3'd1: splash_radius_m = 32'd327680;   // RPG-7: 5m
            3'd2: splash_radius_m = 32'd98304;    // Tank round: 1.5m
            3'd3: splash_radius_m = 32'd655360;   // TOW: 10m
            3'd4: splash_radius_m = 32'd655360;   // Javelin: 10m
            default: splash_radius_m = 32'd0;
        endcase
    end
endmodule