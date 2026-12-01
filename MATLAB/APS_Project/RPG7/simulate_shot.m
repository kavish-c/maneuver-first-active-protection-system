function y_final = simulate_shot(theta0, u, v_boost_end, engagement_range, k, g)
    vx0 = u*cos(theta0);
    vy0 = u*sin(theta0);

    % Phase 1: coast (thrust=0), duration = 10m / u
    t1_dur = 10/u;
    [~, state1] = ode45(@(t,s) flight_dynamics(t,s,0,k,g), [0 t1_dur], [0;0;vx0;vy0]);
    s1_end = state1(end,:);

    % Phase 2: boost, duration 0.3s, calibrated thrust accel
    t2_dur = 0.3;
    thrust_accel = (v_boost_end - u)/t2_dur;
    [~, state2] = ode45(@(t,s) flight_dynamics(t,s,thrust_accel,k,g), [0 t2_dur], s1_end');
    s2_end = state2(end,:);

    % Phase 3: glide (thrust=0), run until x reaches engagement_range
    [~, state3] = ode45(@(t,s) flight_dynamics(t,s,0,k,g), [0 10], s2_end');

    x3 = state3(:,1);
    y3 = state3(:,2);
    y_final = interp1(x3, y3, engagement_range);   % y at the moment x = target range
end