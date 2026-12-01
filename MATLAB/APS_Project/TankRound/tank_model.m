%% Setup
rho = 1.225; g = 9.81;
tank.mass = 4.6; tank.dia = 0.027; tank.Cd = 0.25;
tank.A = pi*(tank.dia/2)^2;
tank.u = 1600;              % muzzle velocity, single phase (no boost)
tank.engagement_range = 800;
k = 0.5*rho*tank.Cd*tank.A/tank.mass;
target_drop = -(1.83 - 0.91);
%% Solve for launch angle
theta0 = fzero(@(th) simulate_shot_tank(th, tank.u, tank.engagement_range, k, g) - target_drop, 0.0001);
%% Re-run with solved angle, full trajectory
vx0 = tank.u*cos(theta0); vy0 = tank.u*sin(theta0);
[t_all, state_all] = ode45(@(t,s) flight_dynamics(t,s,0,k,g), [0 2], [0;0;vx0;vy0]);
x_all = state_all(:,1);
y_all = state_all(:,2);
v_all = sqrt(state_all(:,3).^2 + state_all(:,4).^2);
idx = find(x_all >= tank.engagement_range, 1);
t_all = t_all(1:idx); x_all = x_all(1:idx); y_all = y_all(1:idx); v_all = v_all(1:idx);
t_uniform = 0:0.0001:t_all(end);   % finer resolution given very short flight time
range_uniform = interp1(t_all, x_all, t_uniform);
v_uniform = interp1(t_all, v_all, t_uniform);
closing_range = tank.engagement_range - range_uniform;
closing_range(closing_range < 0) = 0;
export_coe(closing_range, 'tank_range.coe', 16, 32);
export_coe(v_uniform, 'tank_velocity.coe', 16, 32);
fprintf('Launch angle: %.6f rad (%.5f deg)\n', theta0, rad2deg(theta0));
fprintf('Closing_range: %.2f\n', closing_range(1));
%% Exact-range check (interpolated, not nearest-sample)
y_exact = interp1(x_all, y_all, tank.engagement_range);
t_exact = interp1(x_all, t_all, tank.engagement_range);
v_exact = interp1(x_all, v_all, tank.engagement_range);

TTI = t_all(end);
fprintf('Time to impact: %.4f s\n', TTI);
closing_range_full = tank.engagement_range - x_all;
closing_range_full(closing_range_full < 0) = 0;
%% Plot
figure;
subplot(2,1,1); plot(t_all, closing_range_full); xlabel('Time (s)'); ylabel('Closing Range (m)'); title('Closing Range vs Time'); grid on;
subplot(2,1,2); plot(t_all, v_all); xlabel('Time (s)'); ylabel('Speed (m/s)'); title('Speed vs Time'); grid on;