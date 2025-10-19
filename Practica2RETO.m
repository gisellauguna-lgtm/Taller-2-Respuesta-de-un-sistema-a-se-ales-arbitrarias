clc; clear; close all;

%**************************** Universidad de Cuenca***********************
% ***************************Facultad de Ingeniería***********************
% Carrera: Telecomunicaciones
% Nombre: Gisella Uguña
% Teoría de Control - Práctica 2: Respuesta de un sistema a señales
%arbitrarias
%************************************************************************

% -------------------- Definición del sistema --------------------
num = [3];
den = [1 2 3];
ts = 0.1;         % tiempo de muestreo
delay = 2;        % retardo en segundos

Gs = tf(num, den, 'InputDelay', delay);  % sistema continuo con retardo

%% -------------------- Señal de entrada arbitraria --------------------
x = 0:0.1:40;        % eje x (tiempo)
u = zeros(size(x));   % inicializar señal

% --- Tramo 1: tiempo muerto de 0 a 3 s ---
u(x >= 0 & x < 3) = 0;

% --- Tramo 2: escalón unitario de subida (3 a 10 s) ---
u(x >= 3 & x < 10) = 5;   % salto abrupto a 5 en t = 3 s

% --- Tramo 3: rampa ascendente (10 a 15 s) ---
pd = x >= 10 & x < 15;
u(pd) = 5 + (x(pd) - 10);

% --- Tramo 4: rampa descendente (15 a 25 s) ---
pd = x >= 15 & x < 25;
u(pd) = 10 - (x(pd) - 15);

% --- Tramo 5: escalón bajo (25 a 30 s) ---
u(x >= 25 & x < 30) = 0;

% --- Tramo 6: rampa pequeña (30 a 35 s) ---
pd = x >= 30 & x < 35;
u(pd) = 0 + 0.5*(x(pd) - 30);

% --- Tramo 7: pendiente final (35 a 40 s) ---
pd = x >= 35;
u(pd) = 2.5 + (x(pd) - 35);

%% -------------------- Simular respuesta del sistema --------------------
y = lsim(Gs, u, x);

%% -------------------- Graficar entrada y salida --------------------
figure;
plot(x, u, 'b-', 'LineWidth', 1.8); hold on;
plot(x, y, 'r-', 'LineWidth', 1.8);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal de entrada y respuesta del sistema');
legend('Entrada: señal arbitraria', 'Salida del sistema', 'Location', 'best');
