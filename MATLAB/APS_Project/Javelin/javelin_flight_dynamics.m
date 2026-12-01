function dstate = javelin_flight_dynamics(t, state, thrust_accel, k, g, apex_height, apex_fraction, engagement_range, target_drop, Kp, Kd)
    x = state(1); y = state(2);
    vx = state(3); vy = state(4);
    speed = sqrt(vx^2 + vy^2);

    drag_ax = -k*speed*vx;
    drag_ay = -k*speed*vy;

    ax = thrust_accel + drag_ax;

    y_beam = javelin_beam_profile(x, apex_height, apex_fraction, engagement_range, target_drop);
    correction_ay = Kp*(y_beam - y) - Kd*vy;

    ay = drag_ay - g + correction_ay;

    dstate = [vx; vy; ax; ay];
end