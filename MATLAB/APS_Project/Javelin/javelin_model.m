%% Setup
rho = 1.225; g = 9.81;
jav.mass = 22.1; jav.dia = 0.127; jav.Cd = 0.4;
jav.A = pi*(jav.dia/2)^2;
jav.u_eject = 15;
jav.ignition_delay = 0.3;
jav.boost_dur = 1.5;
jav.v_boost_end = 300;
jav.engagement_range = 1500;
jav.apex_height = 155;
jav.apex_fraction = 0.5;
k = 0.5*rho*jav.Cd*jav.A/jav.mass;
target_drop = -(1.83 - 0.91);
Kp = 25; Kd = 8;
%% Phase 1: ejection coast (0 to ignition_delay, at u_eject)
t1 = 0:0.001:jav.ignition_delay;
vx1 = jav.u_eject*ones(size(t1));
vy1 = zeros(size(t1));
x1 = jav.u_eject.*t1;
y1 = zeros(size(t1));
%% Phase 2: boost (thrust ramps velocity from u_eject to v_boost_end over boost_dur)
thrust_accel = (jav.v_boost_end - jav.u_eject)/jav.boost_dur;
state0 = [x1(end); y1(end); vx1(end); vy1(end)];
[t2, state2] = ode45(@(t,s) javelin_flight_dynamics(t,s,thrust_accel,k,g,jav.apex_height,jav.apex_fraction,jav.engagement_range,target_drop,Kp,Kd), [0 jav.boost_dur], state0);
%% Phase 3: glide (no thrust) until engagement range
[t3, state3] = ode45(@(t,s) javelin_flight_dynamics(t,s,0,k,g,jav.apex_height,jav.apex_fraction,jav.engagement_range,target_drop,Kp,Kd), [0 30], state2(end,:)');
idx = find(state3(:,1) >= jav.engagement_range, 1);
t3 = t3(1:idx); state3 = state3(1:idx,:);
%% Combine
t_all = [t1'; t2(2:end)+t1(end); t3(2:end)+t2(end)+t1(end)];
x_all = [x1'; state2(2:end,1); state3(2:end,1)];
y_all = [y1'; state2(2:end,2); state3(2:end,2)];
v_all = [sqrt(vx1'.^2+vy1'.^2); sqrt(state2(2:end,3).^2+state2(2:end,4).^2); sqrt(state3(2:end,3).^2+state3(2:end,4).^2)];
t_uniform = 0:0.001:t_all(end);
range_uniform = interp1(t_all, x_all, t_uniform);
v_uniform = interp1(t_all, v_all, t_uniform);
closing_range = jav.engagement_range - range_uniform;
closing_range(closing_range < 0) = 0;
export_coe(closing_range, 'javelin_range.coe', 16, 32);
export_coe(v_uniform, 'javelin_velocity.coe', 16, 32);
fprintf('Closing_range: %.2f\n', closing_range(1));
TTI = t_all(end);
fprintf('Time to impact: %.4f s\n', TTI);
closing_range_full = jav.engagement_range - x_all;
closing_range_full(closing_range_full < 0) = 0;
%% Plot
figure;
subplot(2,1,1); plot(t_all, closing_range_full); xlabel('Time (s)'); ylabel('Closing Range (m)'); title('Closing Range vs Time'); grid on;
subplot(2,1,2); plot(t_all, v_all); xlabel('Time (s)'); ylabel('Speed (m/s)'); title('Speed vs Time'); grid on;