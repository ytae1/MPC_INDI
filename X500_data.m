% Devkopter_data.m

d2r=pi/180;
r2d=180/pi;

%% X500 모터 모델링
% 추력, 토크, RPM에 대한 2차 다항식 계수
p_thrust = [1.8269e-06, 0.0025517, -3.9236];
p_torque = [2.0697e-08, 9.6603e-05, 0.072424];
p_rpm    = [-0.0050394, 24.2848, -19303.6949];


% Add by ETKIM % ----------------------------------------------------
motorCr = 645.09; %Motor throttle-speed curve slope(rad/s) devcopter 최대 RPM Limit의 선형 기울기
motorWb = 87.94;  %Motor speed-throttle curve constant term(rad/s) Throttle 0일 때 0 RPM으로 가정
motorTm = 0.15;  %Motor inertia time constant(s) 가정

motorJm = 0.0001287;    %Moment of inertia of motor rotor + propeller(kg.m^2) 기본값

rotorCm = 1.84064e-06; % from CAMRAD
rotorCt = 8.78253e-05; % from CAMRAD
% rotorCm = 1.779e-07;    %Rotor torque coefficient(kg.m^2) %M=Cm*w^2
% rotorCt = 1.105e-05;    %Rotor thrust coefficient(kg.m^2) %T=Ct**w^2


g=9.8;      %Gravity acceleration(m/s^2)

%% Devkopter
% Mass = 5.831; %Mass of devCopter(kg)
% Jxx = 0.2232;
% Jyy = 0.2225;
% Jzz = 0.3949;

%% X500
Mass = 1.59; % Mass of X500(kg)

% % 회조형
% Jxx = 0.006;
% Jyy = 0.008;
% Jzz = 0.009;

% 백섭이형
Jxx = 0.0168;
Jyy = 0.0174;
Jzz = 0.0290;

Inertia_indi = [0.0168, 0, 0;...
    0, 0.0174, 0;...
    0, 0, 0.0290];

Inertia = [Jxx, 0, 0;...
    0, Jyy, 0;...
    0, 0, Jzz];

Inertia_inv=inv(Inertia);



S_scale = 1.609; % devkopter
% S_scale = 1;     % X500
d_prop = 0.250;   %Body radius(m)
Cd  = 0.055;      %Damping coefficient(N/(m/s)^2)
Cmd = [0.0035 0.0039 0.0034]; %Damping moment coefficient vector(N/(m/s)^2)
dzcg = 0.12;

% ----------------------------------------------------
% Initial Condition

Alt_ground = 0;  % altidude ground

% Wind ---------------------------------------------------

NoWind=0;
if NoWind==1;
    Wind_Strength=0;   
    Wind_Direc=0;      
    Wind_GustStrength =0;       
    Wind_GustDirec  = 0;      
    Wind_DiscreteGustAmp = [0 0 0];
else
    Wind_Strength=1;  % Wind speed at 6 m (m/sec)
    Wind_Direc=60;   %  Gust Wind directin at 6m (degree clockwise from north)
    Wind_GustStrength =1;      % Gust Wind speed at 6m (m/sec)
    Wind_GustDirec  = 0;         % Gust Wind directin at 6m  
    Wind_DiscreteGustAmp = [1.5 1.5 1.0]; % Gust Amplitue (m/sec)
end

% Initial data
motorRpm0 =[5648 5648 5648 5648];
x0=[0 0 0 0 0 0 0 0 0 0 0 -10];
u_ref = 3;
motorRpm0 =[5648 5648 5648 5648];
u0 = [0.48514; 0; 0; 0];

wp_east  = [0];
wp_north = [0];
wp_alt   = [100];
wp_u     = [0];
LPF = 50;

Kp_theta=5;   Kd_theta=1;
Kp_u =0.2;    Ki_u =0.02;
Kp_vs=0.1;    Ki_vs=0.01;
Kp_h =0.1;    Ki_h =0;
Kp_r=0.15;
Kp_psi=1.6;   Ki_psi=0;