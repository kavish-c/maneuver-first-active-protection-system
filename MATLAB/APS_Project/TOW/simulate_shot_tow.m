function y_final = simulate_shot_tow(v_boost_end, boost_dur, engagement_range, k, g, target_drop, Kp, Kd)
    seed_v = 1;
    vx0 = seed_v; vy0 = 0;

    thrust_accel = v_boost_end / boost_dur;

    [~, state1] = ode45(@(t,s) guided_flight_dynamics(t,s,thrust_accel,k,g,target_drop,engagement_range,Kp,Kd), [0 boost_dur], [0;0;vx0;vy0]);
    [~, state2] = ode45(@(t,s) guided_flight_dynamics(t,s,0,k,g,target_drop,engagement_range,Kp,Kd), [0 30], state1(end,:)');

    x2 = state2(:,1);
    y2 = state2(:,2);
    y_final = interp1(x2, y2, engagement_range);
end