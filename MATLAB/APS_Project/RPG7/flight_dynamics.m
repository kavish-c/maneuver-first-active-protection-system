function dstate = flight_dynamics(t, state, thrust_accel, k, g)
    % state = [x; y; vx; vy]
    vx = state(3);
    vy = state(4);
    speed = sqrt(vx^2 + vy^2);

    drag_ax = -k*speed*vx;
    drag_ay = -k*speed*vy;

    if speed > 0
        thrust_ax = thrust_accel*(vx/speed);
        thrust_ay = thrust_accel*(vy/speed);
    else
        thrust_ax = 0; thrust_ay = 0;
    end

    ax = thrust_ax + drag_ax;
    ay = thrust_ay + drag_ay - g;

    dstate = [vx; vy; ax; ay];
end