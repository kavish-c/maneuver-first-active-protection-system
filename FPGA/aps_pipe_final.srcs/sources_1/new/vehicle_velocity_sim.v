module vehicle_velocity_sim (
    input [1:0] speed_sel,
    output reg [31:0] vehicle_velocity
);
    always @(*) begin
        case (speed_sel)
            2'd0: vehicle_velocity = 32'd145636;   // 2.22 m/s, 8 km/h
            2'd1: vehicle_velocity = 32'd436907;   // 6.67 m/s, 24 km/h
            2'd2: vehicle_velocity = 32'd728177;   // 11.11 m/s, 40 km/h
            2'd3: vehicle_velocity = 32'd1820444;  // 27.78 m/s, 100 km/h
            default: vehicle_velocity = 32'd436907;
        endcase
    end
endmodule