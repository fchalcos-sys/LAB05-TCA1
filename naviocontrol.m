% --- 1. DEFINICIÓN DE LA PLANTA ---
s = tf('s');
num_G = -0.0184 * (s + 0.0068);
den_G = s * (s + 0.2647) * (s + 0.0063);
G = num_G / den_G;

% --- 2. DISEÑO DEL CONTROLADOR K(s) ---
Kp = -5; 
Ki= -0.0315;
K = Kp * (s + Ki/Kp) / s;

% --- 3. FUNCIONES DE TRANSFERENCIA DEL SISTEMA ---
L = G * K;             % Lazo abierto
T = feedback(L, 1);    % Lazo cerrado: T(s) = L(s) / (1 + L(s))

% Mostrar funciones en la ventana de comandos
disp('Lazo abierto L(s) = G(s)K(s):');
tf(L)
disp('Lazo cerrado T(s) = L(s) / (1 + L(s)):');
tf(T)
% --- 4. CÁLCULO DE MÁRGENES DE ESTABILIDAD ---
[Gm, Pm, Wcg, Wcp] = margin(L);
Gm_dB = 20 * log10(Gm);

fprintf('\n================ MÁRGENES DE ESTABILIDAD ================\n');
fprintf('Margen de Amplitud (Gain Margin): %.2f dB (en %.4f rad/s)\n', Gm_dB, Wcg);
fprintf('Margen de Fase (Phase Margin):    %.2f grados (en %.4f rad/s)\n', Pm, Wcp);
fprintf('=========================================================\n');

% --- 5. GRÁFICOS ---

% Figura 1: Respuesta en Frecuencia (Bode) con Márgenes
figure(1);
margin(L); 
grid on;
title('Diagrama de Bode de L(s) con Margenes de Estabilidad');

% Figura 2: Respuesta al Escalón en Lazo Abierto L(s)
figure(2);
step(L);
grid on;
title('Respuesta al Escalon en Lazo Abierto - L(s)');
xlabel('Tiempo (segundos)');
ylabel('Amplitud');

% Figura 3: Respuesta al Escalón en Lazo Cerrado T(s)
figure(3);
step(T);
grid on;
title('Respuesta al Escalon en Lazo Cerrado - T(s)');
xlabel('Tiempo (segundos)');
ylabel('Amplitud');