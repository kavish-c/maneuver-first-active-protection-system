%% Setup
rho = 1.225; g = 9.81;
tow.mass = 22.65; tow.dia = 0.149; tow.Cd = 0.4;
tow.A = pi*(tow.dia/2)^2;
tow.v_boost_end = 290;
tow.boost_dur = 1.6;
tow.engagement_range = 1500;
k = 0.5*rho*tow.Cd*tow.A/tow.mass;
target_drop = -(1.83 - 0.91);
Kp = 25; Kd = 8;   % guidance gains, may need tuning
%% Full trajectory (no angle-solving needed -- guidance handles path)
seed_v = 1;
thrust_accel = tow.v_boost_end / tow.boost_dur;
[t1, state1] = ode45(@(t,s) guided_flight_dynamics(t,s,thrust_accel,k,g,target_drop,tow.engagement_range,Kp,Kd), [0 tow.boost_dur], [0;0;seed_v;0]);
[t2, state2] = ode45(@(t,s) guided_flight_dynamics(t,s,0,k,g,target_drop,tow.engagement_range,Kp,Kd), [0 30], state1(end,:)');
idx = find(state2(:,1) >= tow.engagement_range, 1);
t2 = t2(1:idx); state2 = state2(1:idx,:);
t_all = [t1; t2(2:end)+t1(end)];
x_all = [state1(:,1); state2(2:end,1)];
y_all = [state1(:,2); state2(2:end,2)];
v_all = sqrt([state1(:,3);state2(2:end,3)].^2 + [state1(:,4);state2(2:end,4)].^2);
t_uniform = 0:0.001:t_all(end);
range_uniform = interp1(t_all, x_all, t_uniform);
v_uniform = interp1(t_all, v_all, t_uniform);
closing_range = tow.engagement_range - range_uniform;
closing_range(closing_range < 0) = 0;
export_coe(closing_range, 'tow_range.coe', 16, 32);
export_coe(v_uniform, 'tow_velocity.coe', 16, 32);
fprintf('Closing_range: %.2f\n', closing_range(1));
TTI = t_all(end);
fprintf('Time to impact: %.4f s\n', TTI);
closing_range_full = tow.engagement_range - x_all;
closing_range_full(closing_range_full < 0) = 0;
%% Plot
figure;
subplot(2,1,1); plot(t_all, closing_range_full); xlabel('Time (s)'); ylabel('Closing Range (m)'); title('Closing Range vs Time'); grid on;
subplot(2,1,2); plot(t_all, v_all); xlabel('Time (s)'); ylabel('Speed (m/s)'); title('Speed vs Time'); grid on;