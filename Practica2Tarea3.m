clc; clear; close all;
%**************************** Universidad de Cuenca***********************
% ***************************Facultad de Ingeniería***********************
% Carrera: Telecomunicaciones
% Nombre: Gisella Uguña
% Teoría de Control - Práctica 2: Respuesta de un sistema a señales
%arbitrarias
%************************************************************************

%-------------------- Parámetros del sistema --------------------
num = [3];
den = [1 2 3];
delay = 2; % segundos de retardo
Gs = tf(num, den, 'InputDelay', delay); % sistema continuo con retardo

%-------------------- Señal de entrada arbitraria --------------------
x = 0:0.1:40;     % Eje x hasta 40
y_in = zeros(size(x));  % Inicialización

% Tramos definidos
y_in(x >= 0 & x < 10) = 0;
y_in(x >= 10 & x < 20) = 5;

% Salto vertical en x = 20
x_jump = [20 20];
y_jump = [5 15];

% Tramo con pendiente (20 ≤ x < 30)
pd = x >= 20 & x < 30;
y_in(pd) = 15 + (x(pd) - 20);  

% Tramo final (x ≥ 30)
y_in(x >= 30) = 25;

%-------------------- Simulación de la respuesta --------------------
ts = 0.1;                      % tiempo de muestreo
time = x;                      % mismo vector de tiempo que la señal de entrada
[y_out, t] = lsim(Gs, y_in, time);  % salida del sistema ante la entrada arbitraria

%-------------------- Gráfica --------------------
figure;
plot(time, y_in, 'b--', 'LineWidth', 1.8); hold on;
plot(t, y_out, 'r', 'LineWidth', 2);
plot(x_jump, y_jump, 'b--', 'LineWidth', 1.5); % salto vertical en la entrada
grid on;
xlabel('Tiempo [s]');
ylabel('Amplitud');
title('Entrada arbitraria y salida del sistema con retardo');
legend('Entrada (señal por tramos)', 'Salida del sistema','Location','best');
