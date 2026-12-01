function y_final = simulate_shot_tank(theta0, u, engagement_range, k, g)
    vx0 = u*cos(theta0);
    vy0 = u*sin(theta0);

    [~, state] = ode45(@(t,s) flight_dynamics(t,s,0,k,g), [0 2], [0;0;vx0;vy0]);

    x = state(:,1);
    y = state(:,2);
    y_final = interp1(x, y, engagement_range);
end