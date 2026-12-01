%% Setup
rho = 1.225; g = 9.81;
rpg7.mass = 2.2; rpg7.dia = 0.085; rpg7.Cd = 0.4;
rpg7.A = pi*(rpg7.dia/2)^2;
rpg7.u = 115; rpg7.v_boost_end = 300;
rpg7.engagement_range = 400;
k = 0.5*rho*rpg7.Cd*rpg7.A/rpg7.mass;

target_drop = -(1.83 - 0.91);   % negative = below launch point

%% Solve for launch angle
theta0 = fzero(@(th) simulate_shot(th, rpg7.u, rpg7.v_boost_end, rpg7.engagement_range, k, g) - target_drop, 0.001);


%% Re-run with solved angle, capturing full trajectory for plotting
vx0 = rpg7.u*cos(theta0); vy0 = rpg7.u*sin(theta0);
t1_dur = 10/rpg7.u;
[t1, state1] = ode45(@(t,s) flight_dynamics(t,s,0,k,g), [0 t1_dur], [0;0;vx0;vy0]);

t2_dur = 0.3;
thrust_accel = (rpg7.v_boost_end - rpg7.u)/t2_dur;
[t2, state2] = ode45(@(t,s) flight_dynamics(t,s,thrust_accel,k,g), [0 t2_dur], state1(end,:)');

[t3, state3] = ode45(@(t,s) flight_dynamics(t,s,0,k,g), [0 10], state2(end,:)');
idx = find(state3(:,1) >= rpg7.engagement_range, 1);
t3 = t3(1:idx); state3 = state3(1:idx,:);

t_all = [t1; t2(2:end)+t1(end); t3(2:end)+t1(end)+t2(end)];
x_all = [state1(:,1); state2(2:end,1); state3(2:end,1)];
y_all = [state1(:,2); state2(2:end,2); state3(2:end,2)];
v_all = sqrt([state1(:,3);state2(2:end,3);state3(2:end,3)].^2 + [state1(:,4);state2(2:end,4);state3(2:end,4)].^2);

t_uniform = 0:0.001:t_all(end);   % 1ms steps, matching your intended update rate
range_uniform = interp1(t_all, x_all, t_uniform);
v_uniform = interp1(t_all, v_all, t_uniform);

closing_range = rpg7.engagement_range - range_uniform;
closing_range(closing_range < 0) = 0;

export_coe(closing_range, 'rpg7_range.coe', 16, 32);
export_coe(v_uniform, 'rpg7_velocity.coe', 16, 32);
range_target = rpg7.engagement_range;

fprintf('Launch angle: %.5f rad (%.4f deg)\n', theta0, rad2deg(theta0));
fprintf('Closing_range: %.2f\n', closing_range(1));

% interpolate exact impact point at x = range_target
x3 = state3(:,1);
y3 = state3(:,2);
t3_full = t3;

y_impact = interp1(x3, y3, range_target);
t_impact = interp1(x3, t3_full, range_target);
v_impact = interp1(x3, sqrt(state3(:,3).^2+state3(:,4).^2), range_target);


TTI = t_all(end);
fprintf('Time to impact: %.4f s\n', TTI);

closing_range_full = rpg7.engagement_range - x_all;
closing_range_full(closing_range_full < 0) = 0;

vx_all = [state1(:,3); state2(2:end,3); state3(2:end,3)];

figure;
plot(t_all, vx_all, 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Horizontal Velocity (m/s)');
title('Horizontal Velocity vs Time');
grid on;

figure;
subplot(2,1,1); plot(t_all, closing_range_full); xlabel('Time (s)'); ylabel('Closing Range (m)'); title('Closing Range vs Time'); grid on;
subplot(2,1,2); plot(t_all, v_all); xlabel('Time (s)'); ylabel('Speed (m/s)'); title('Speed vs Time'); grid on;

%% Plot Results

TTI = t_all(end);

closing_range_full = rpg7.engagement_range - x_all;
closing_range_full(closing_range_full < 0) = 0;

figure;

subplot(2,1,1);
plot(t_all, closing_range_full, 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Closing Range (m)');
title('Closing Range vs Time');
grid on;

subplot(2,1,2);
plot(t_all, v_all, 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Speed vs Time');
grid on;