clc;
clear;
close all;

%% Planta
s = tf('s');

G = (-0.0184*(s+0.0068))/(s*(s+0.2647)*(s+0.0063));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% MODIFICAR SOLO ESTOS DOS VALORES
Kp = -8;
Ki = -0.0504;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Controlador PI
K = Kp*(s + Ki/Kp)/s;

%% Lazo abierto
L = G*K;

%% Márgenes de estabilidad
figure;
margin(L);
grid on;
title('Diagrama de Bode de L(s)');

[GM,PM,Wcg,Wcp] = margin(L);

if isinf(GM)
    GM_dB = inf;
else
    GM_dB = 20*log10(GM);
end

fprintf('\n==============================\n');
fprintf('RESULTADOS LAZO ABIERTO\n');
fprintf('==============================\n');
fprintf('GM = %.2f dB\n',GM_dB);
fprintf('PM = %.2f grados\n',PM);
fprintf('Wcg = %.4f rad/s\n',Wcg);
fprintf('Wcp = %.4f rad/s\n',Wcp);

%% Respuesta al escalón de L(s)
figure;
step(L);
grid on;
title('Respuesta al escalón de L(s)');

%% Sistema en lazo cerrado
T = feedback(L,1);

figure;
step(T);
grid on;
title('Respuesta al escalón de T(s)');

%% Parámetros temporales
info = stepinfo(T);

fprintf('\n==============================\n');
fprintf('RESPUESTA TEMPORAL T(s)\n');
fprintf('==============================\n');
fprintf('Tiempo de subida = %.4f s\n',info.RiseTime);
fprintf('Tiempo pico = %.4f s\n',info.PeakTime);
fprintf('Tiempo de asentamiento = %.4f s\n',info.SettlingTime);
fprintf('Sobreseñal = %.2f %%\n',info.Overshoot);
fprintf('Valor pico = %.4f\n',info.Peak);