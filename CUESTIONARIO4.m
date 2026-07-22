clc;
clear;
close all;

%% Variable de Laplace
s = tf('s');

%% Planta (Motor DC)
G = 1/(0.5*s + 1);

%% Controlador PI
Kp = 2;
Ki = 1;

K = Kp + Ki/s;

%% Función de transferencia en lazo abierto
L = G*K;

%% Diagrama de Bode con márgenes de estabilidad
figure;
margin(L);
grid on;
title('Lazo abierto L(s) - Motor DC');

%% Obtener márgenes
[GM,PM,Wcg,Wcp] = margin(L);

if isinf(GM)
    GM_dB = inf;
else
    GM_dB = 20*log10(GM);
end

fprintf('Margen de amplitud (MA): %.2f dB\n',GM_dB);
fprintf('Margen de fase (MF): %.2f°\n',PM);

%% Sistema en lazo cerrado
T = feedback(L,1);

%% Respuesta temporal
figure;
step(T);
grid on;
title('Respuesta al escalón del sistema en lazo cerrado');

%% Parámetros de la respuesta
info = stepinfo(T);

fprintf('\nTiempo de subida: %.2f s\n',info.RiseTime);
fprintf('Tiempo pico: %.2f s\n',info.PeakTime);
fprintf('Tiempo de asentamiento: %.2f s\n',info.SettlingTime);
fprintf('Sobreseñal: %.2f %%\n',info.Overshoot);