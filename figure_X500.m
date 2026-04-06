% 새로운 폴더 만들기 및 이동
% new_folder = 'KSAS_simulation_results';
% mkdir(new_folder);
% cd(new_folder);

% FontSize = 30;
% fontsize2 = 15;

FontSize = 25;
fontsize2 = 20;

fontsize = FontSize;
line_width = 3;
linewidth = line_width;

% 새로운 figure
figure('Position', [0, 0, 2000, 2000]); % 창의 위치와 크기 설정 (왼쪽 아래 모서리 x, y, 너비, 높이)

%% 시간에 따른 x의 변화량
subplot(4,4,1);
plot(out.simout_X.Time, out.simout_X.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: h
hold on
grid on;
% ylim([-1 1])
% ylim([40 65])
% ylim([0 55]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{X \, (m)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 고도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{X_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
xline(5, '--r', 'Fault', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 y의 변화량
subplot(4,4,2);
plot(out.simout_Y.Time, out.simout_Y.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: h
hold on
grid on;
% ylim([-1 1])
% ylim([-10 100])
% ylim([40 65])
% ylim([0 55]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{Y \, (m)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 고도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Y_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 고도의 변화량
subplot(4,4,3);
plot(out.simout_h.Time, out.simout_h.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: h
hold on
plot(out.simout_h.Time, out.simout_h_ref.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: h_ref
grid on;
% ylim([8 15]);
% ylim([40 65])
% ylim([0 55]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{h \, (m)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 고도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{h_{state}}$', '$\mathbf{h_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 phi
subplot(4,4,5);
plot(out.simout_phi.Time, out.simout_phi.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_phi.Time, out.simout_phi_ref.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
ylim([-20 20]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{\phi \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{\phi_{state}}$', '$\mathbf{\phi_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 theta
subplot(4,4,6);
plot(out.simout_theta.Time, out.simout_theta.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_theta.Time, out.simout_theta_ref.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
ylim([-20 20]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{\theta \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{\theta_{state}}$', '$\mathbf{\theta_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 psi
subplot(4,4,7);
plot(out.simout_psi.Time, out.simout_psi.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_psi.Time, out.simout_psi_ref.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
% ylim([-20 20]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{\psi \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{\psi_{state}}$', '$\mathbf{\psi_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 p
subplot(4,4,9);
plot(out.simout_p.Time, out.simout_p.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
% plot(out.simout_p.Time, out.simout_p.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
% ylim([-20 20]); % 전방 사용
% ylim([-50 50]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 90]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{p (deg/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{p_{state}}$', '$\mathbf{p_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{p_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 q
subplot(4,4,10);
plot(out.simout_q.Time, out.simout_q.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
% plot(out.simout_theta.Time, out.simout_q.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
% ylim([-20 20]); % 전방 사용
% ylim([-50 50]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 90]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{q (deg/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{q_{state}}$', '$\mathbf{q_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{q_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 r
subplot(4,4,11);
plot(out.simout_r.Time, out.simout_r.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
% plot(out.simout_r.Time, out.simout_r.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
% ylim([-20 20]); % 전방 사용
% ylim([-100 100]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 90]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{r (deg/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{r_{state}}$', '$\mathbf{r_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{r_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% svave
% saveas(gcf, '비선형텀프INDI_Sensor_1.jpg');

%% new figure
% figure('Position', [100, 100, 1500, 2000]); % 창의 위치와 크기 설정 (왼쪽 아래 모서리 x, y, 너비, 높이)

%% u
subplot(4,4,13);
plot(out.simout_u.Time, out.simout_u.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: airspeed
hold on
% plot(out.simout_Vt.Time, out.simout_Vt.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: airspeed_ref
grid on;
ylim([-10 10])
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{V_{a} \, (m/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{u \, (m/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 속도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Airspeed_{state}}$', '$\mathbf{Airspeed_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{u_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% v
subplot(4,4,14);
plot(out.simout_v.Time, out.simout_v.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
hold on
% plot(out.simout_frontLcmd.Time, out.simout_frontLcmd.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--');
grid on;
ylim([-10 10]) % 전방 사용
% ylim([-1 1]) % 전방 미사용
% ylim([-1 1]) % PID용
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{T_{f_{L}}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{v \, (m/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Front\ L}$', '$\mathbf{Front\ L_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{v_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% w
subplot(4,4,15);
plot(out.simout_w.Time, out.simout_w.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
hold on
% plot(out.simout_frontRcmd.Time, out.simout_frontRcmd.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--');
grid on;
ylim([-10 10]) % 전방 사용
% ylim([-1 1]) % 전방 미사용
% ylim([-1 1]) % PID용
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{T_{f_{R}}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{w \, (m/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Front\ R}$', '$\mathbf{Front\ R_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{w_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% u1
subplot(4,4,4);
% plot(out.simout_INDI_u1.Time, out.simout_INDI_u1.Data(:,1), 'g', 'LineWidth', linewidth, 'LineStyle', '-.');
hold on
plot(out.simout_u1.Time, out.simout_u1.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
plot(out.simout_MPC_u1.Time, out.simout_MPC_u1.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
grid on;
ylim([0.3 0.9]) % 전방 사용
ylim([0 1]) % 전방 사용
% ylim([-0.1 0.8])  % 전방 미사용
% ylim([0.5 1]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{u_{1}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{u_{1}}$', '$\mathbf{u_{MPC_{1}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{u_{1}}$', '$\mathbf{u_{MPC_{1}}}$', '$\mathbf{u_{MPC+INDI_{1}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{u_{1}}$', '$\mathbf{u_{MPC+INDI_{1}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% u2
subplot(4,4,8);
% plot(out.simout_INDI_u2.Time, out.simout_INDI_u2.Data(:,1), 'g', 'LineWidth', linewidth, 'LineStyle', '--');
hold on
plot(out.simout_u2.Time, out.simout_u2.Data, 'r', 'LineWidth', linewidth);
plot(out.simout_MPC_u2.Time, out.simout_MPC_u2.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
grid on;
ylim([0.3 0.9]) % 전방 사용
ylim([0 1]) % 전방 사용
% ylim([-0.1 0.8])  % 전방 미사용
% ylim([0.5 1]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{T_{r_{R}}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{u_{2}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{u_{2}}$', '$\mathbf{u_{MPC_{2}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{u_{2}}$', '$\mathbf{u_{MPC_{2}}}$', '$\mathbf{u_{MPC+INDI_{2}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{u_{2}}$', '$\mathbf{u_{MPC+INDI_{2}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% u3
subplot(4,4,12);
% plot(out.simout_INDI_u3.Time, out.simout_INDI_u3.Data(:,1), 'g', 'LineWidth', linewidth, 'LineStyle', '--');
hold on
plot(out.simout_u3.Time, out.simout_u3.Data, 'r', 'LineWidth', linewidth);
plot(out.simout_MPC_u3.Time, out.simout_MPC_u3.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');

grid on;
% ylim([-15 10]) % 전방 사용
% ylim([-30 5]) % 전방 미사용
ylim([0.3 0.9]) % 전방 사용
ylim([0 1]) % 전방 사용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{u_{3}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{u_{3}}$', '$\mathbf{u_{MPC_{3}}}$', '$\mathbf{u_{MPC+INDI_{3}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{u_{3}}$', '$\mathbf{u_{MPC+INDI_{3}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% u4
subplot(4,4,16);
% plot(out.simout_INDI_u4.Time, out.simout_INDI_u4.Data(:,1), 'g', 'LineWidth', linewidth, 'LineStyle', '--');
hold on
plot(out.simout_u4.Time, out.simout_u4.Data, 'r', 'LineWidth', linewidth);
plot(out.simout_MPC_u4.Time, out.simout_MPC_u4.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');

grid on;
% ylim([-15 10]) % 전방 사용
% ylim([-30 5]) % 전방 미사용
ylim([0.3 0.9]) % 전방 사용
ylim([0 1]) % 전방 사용
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{u_{4}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{u_{4}}$', '$\mathbf{u_{MPC_{4}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{u_{4}}$', '$\mathbf{u_{MPC_{4}}}$', '$\mathbf{u_{MPC+INDI_{4}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% legend({'$\mathbf{u_{4}}$', '$\mathbf{u_{MPC+INDI_{4}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
xline(5, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

% %% 틸트각
% subplot(3,3,8);
% plot(out.simout_zeta_L.Time, out.simout_zeta_L.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
% hold on
% plot(out.simout_zeta_Lcmd.Time, out.simout_zeta_Lcmd.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
% grid on;
% % ylim([0 15]) % 전방 사용
% % ylim([-30 5]) % 전방 미사용
% ylim([-10 90]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{\zeta_{L} \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Tilt angle_{state_{L}}}$', '$\mathbf{Tilt angle_{cmd_{L}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% % xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off
% 
% %% 틸트각
% subplot(3,3,9);
% plot(out.simout_zeta_R.Time, out.simout_zeta_R.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
% hold on
% plot(out.simout_zeta_Rcmd.Time, out.simout_zeta_Rcmd.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
% grid on;
% % ylim([0 15]) % 전방 사용
% % ylim([-30 5]) % 전방 미사용
% ylim([-10 90]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{\zeta_{R} \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Tilt angle_{state}}$', '$\mathbf{Tilt angle_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off

%% 저장
% saveas(gcf, '월간회의9_17_4.emf');

%% 위에서 내려다본 비행 궤적 (Top-down trajectory)
figure('Position',[10,10,1200,1000]);
hold on; grid on; axis equal; box on;
    
% 비행 경로
plot(out.simout_X.Data(:,1), out.simout_Y.Data(:,1), ...
     'Color',[0.8500,0.3250,0.0980], 'LineWidth',3);

% (선택) Waypoint 표시 — 만약 경로점 데이터가 있다면
if exist('waypoints','var')
    plot(waypoints(:,1), waypoints(:,2), 'bo', ...
         'MarkerSize',10, 'LineWidth',2, ...
         'DisplayName','Waypoints');
end

set(gca, 'FontSize', 30);  % 이 값을 수정하여 글씨 크기를 조정

xlabel('$\mathbf{X\,(m)}$', 'FontSize',40, 'Interpreter','latex');
ylabel('$\mathbf{Y\,(m)}$', 'FontSize',40, 'Interpreter','latex');
title('Top-down Flight Trajectory', ...
      'FontSize',50, 'FontWeight','bold', 'Interpreter','none');
% 좌표축 눈금 글씨 크기 설정
% legend({'Flight path','Waypoints'}, ...
%         'FontSize',15, 'Interpreter','latex','Location','best');


quiver(out.simout_X.Data(1:500:end,1), ...
       out.simout_Y.Data(1:500:end,1), ...
       cosd(out.simout_psi.Data(1:500:end,1)), ...
       sind(out.simout_psi.Data(1:500:end,1)), ...
       0.2, 'k','LineWidth',1.5);

figure;
plot3(out.simout_X.Data(:,1), out.simout_Y.Data(:,1), out.simout_h.Data(:,1), ...
      'LineWidth',3);
grid on; xlabel('X (m)'); ylabel('Y (m)'); zlabel('Altitude (m)');
title('3D Flight Path'); axis equal;

