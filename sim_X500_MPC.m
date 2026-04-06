% waypoint_control_script.m

clear,warning off
Ts=0.001;  % Sampling Time (Fixed Step Size)
X500_data

% Trim data (u0, x0)
% load trim_V0
motorRpm0 =[5648 5648 5648 5648];
u0 = [0.48514; 0; 0; 0];

% load MPC_05_27_1.mat
% load MPC_05_27_2.mat
% load MPC_noPosition.mat
% load MPC_setting_1.mat
% mpc1 = MPCDesignerSession.AppData.Controllers.MPC;
% load trim_V5
% load trim_V10

% Initial Gain values
Kp_theta=5;   Kd_theta=1;
Kp_u =0.2;    Ki_u =0.02;
Kp_vs=0.1;    Ki_vs=0.01;
Kp_h =0.1;    Ki_h =0;
Kp_r=0.15;
Kp_psi=1.6;   Ki_psi=0;

%% Waypoint Reference Command
% Waypoint Command
% wp_east  = [0   400 500 500   0];
% wp_north = [100 100 300 500 300];
% wp_alt   = [100 120 150  80  80];
% wp_u     = [  3   5   5   4   3];

% Hovering
% wp_east  = [0   0   50];
% wp_north = [0   50  50];
% wp_alt   = [100 100 100];
% wp_u     = [0   1   1];

wp_east  = [0];
wp_north = [0];
wp_alt   = [100];
wp_u     = [0];
LPF = 50;
t_final=200;
% tout=sim('X500_MPC',t_final);
% tout=sim('X500_MPC_no_Position',t_final);
% tout=sim('X500_MPC_phi_setting',t_final);
tout=sim('X500_MPC_phi_INDI',t_final);
% tout=sim('X500_MPC_p_setting',t_final);

% plot
x=y_out;

% 위치 데이터 (East, North, Altitude)
East = x(:,11);
North = x(:,10);
Alt = -x(:,12); % 음수로 표현되어 있음

% Waypoint 위치
wpE = wp_east;
wpN = wp_north;
wpA = wp_alt;

%% plot
% figure 1 : animation
figure(1)
hold on
grid on
axis equal
xlabel('East (m)')
ylabel('North (m)')
zlabel('Altitude (m)')
title('3D Trajectory Animation')


plot3(wpE, wpN, wpA, 'rx', 'MarkerSize', 12, 'LineWidth', 2) % Waypoint 고정 표시
axis([min(East)-10 max(East)+10 min(North)-10 max(North)+10 min(Alt)-10 max(Alt)+10])

hTraj = plot3(NaN, NaN, NaN, 'b-', 'LineWidth', 1.5); % 비행 궤적
view([40 25]); % 시야각 조정 (원하는 각도)
for i = 1:200:length(East)
    % 궤적 업데이트
    set(hTraj, 'XData', East(1:i), 'YData', North(1:i), 'ZData', Alt(1:i));
    drawnow
    pause(0.01)
end
hold off
pause(0.01);


% figure2
figure(2)
plot(x(:,11),x(:,10), 'Linewidth',1.5), hold on
plot(wp_east,wp_north,'x','Linewidth',1.5), hold off
xlabel('East(m)'), ylabel('North(m)'), grid, shg
axis(axis*1.1), shg

% figure(2)
% subplot(311), plot(tout,57.3*[psi_cmd x(:,9)],'Linewidth',1.5), grid, xlabel('time'),ylabel('psi(deg)'),shg
% legend('psi_{ref}','psi')
% subplot(312), plot(tout,[u_cmd x(:,1)],'Linewidth',1.5), grid, xlabel('time'),ylabel('U(m/sec)'),shg
% legend('u_{ref}','u')
% subplot(313), plot(tout,[alt_cmd -x(:,12)],'Linewidth',1.5), grid, xlabel('time'),ylabel('Altitude(m)'),shg
% legend('h_{ref}','h')

%figure3
figure(3)
plot3(x(:,11), x(:,10), -x(:,12), 'LineWidth', 1.5); hold on;
plot3(wp_east, wp_north, wp_alt, 'rx', 'MarkerSize', 12, 'LineWidth', 2); % Waypoint 표시
hold off
xlabel('East (m)');
ylabel('North (m)');
zlabel('Altitude (m)');
grid on;
axis equal;
axis([-10 10 -10 10 90 150]);  % <-- x, y, z축 범위 설정
title('3D Trajectory (Hovering)');
view([40 25]); % 시야각 조정 (원하는 각도)

