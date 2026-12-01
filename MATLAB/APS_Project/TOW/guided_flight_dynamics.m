function dstate = guided_flight_dynamics(t, state, thrust_accel, k, g, target_drop, engagement_range, Kp, Kd)
    x = state(1); y = state(2);
    vx = state(3); vy = state(4);
    speed = sqrt(vx^2 + vy^2);

    drag_ax = -k*speed*vx;
    drag_ay = -k*speed*vy;

    % thrust acts purely horizontally (along line of sight), not redirected by vertical correction
    ax = thrust_accel + drag_ax;

    % vertical motion driven by gravity, drag, and beam-riding correction only
    y_beam = target_drop * (x/engagement_range);
    correction_ay = Kp*(y_beam - y) - Kd*vy;

    ay = drag_ay - g + correction_ay;

    dstate = [vx; vy; ax; ay];
end