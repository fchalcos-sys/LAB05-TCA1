%% navio.m
% Analisis temporal y frecuencial del sistema

clear;
clc;
close all;

%% Funcion de transferencia
num = -0.0184*[1 0.0068];
den = conv([1 0],conv([1 0.2647],[1 0.0063]));

G = tf(num,den);

disp('Funcion de transferencia:')
G

%% ===========================
% RESPUESTA TEMPORAL
% ============================

figure;
step(G)
grid on
title('Respuesta al escalon')

% Caracteristicas de la respuesta
info = stepinfo(G);

fprintf('\nCARACTERISTICAS DE LA RESPUESTA\n');
fprintf('Tiempo de subida      = %.4f s\n',info.RiseTime);
fprintf('Tiempo pico           = %.4f s\n',info.PeakTime);
fprintf('Tiempo de asentamiento= %.4f s\n',info.SettlingTime);
fprintf('Sobreimpulso          = %.2f %%\n',info.Overshoot);

% Error en estado estacionario
Kp = dcgain(G);

if isinf(Kp)
    ess = 0;
else
    ess = 1/(1+Kp);
end

fprintf('Error en estado estacionario = %.6f\n',ess);

%% ===========================
% RESPUESTA EN FRECUENCIA
% ============================

% Diagrama de Bode
figure;
margin(G);
grid on
title('Diagrama de Bode con margenes')

% Obtener margenes
[Gm,Pm,Wcg,Wcp] = margin(G);

fprintf('\nMARGENES DE ESTABILIDAD\n');

fprintf('Margen de ganancia = %.4f\n',Gm);
fprintf('Margen de ganancia (dB) = %.2f dB\n',20*log10(Gm));
fprintf('Margen de fase = %.2f grados\n',Pm);
fprintf('Frecuencia cruce de ganancia = %.4f rad/s\n',Wcp);
fprintf('Frecuencia cruce de fase = %.4f rad/s\n',Wcg);

%% Nyquist

figure;
nyquist(G)
grid on
title('Diagrama de Nyquist')