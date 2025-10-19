clc; clear; close all;

%**************************** Universidad de Cuenca***********************
% ***************************Facultad de Ingeniería***********************
% Carrera: Telecomunicaciones
% Nombre: Gisella Uguña
% Teoría de Control - Práctica 2: Respuesta de un sistema a señales
%arbitrarias
%************************************************************************

% --- Parámetros del sistema ---
num = [3];                       
den = [1 2 3];                    
delay = 2;                        
Gs = tf(num, den, 'InputDelay', delay); 

% --- Señal de entrada (arbitraria) ---
ts = 0.1;                         % Tiempo de muestreo
time = 0:ts:30;                   % Vector de tiempo de 0 a 30 s
signal = zeros(size(time));       % Inicializa la señal en cero

% Define tramos de la señal:
signal(time >= 10 & time < 20) = 5;   % De 10 a 20 s la señal vale 5
signal(time >= 20) = 10;              % A partir de 20 s la señal vale 10

% --- Simular respuesta del sistema ---
[y, t] = lsim(Gs, signal, time);   % Calcula la respuesta del sistema ante la señal arbitraria

% --- Gráfica ---
figure;
plot(time, signal, 'b--', 'LineWidth', 2); hold on;  % Entrada con línea azul punteada
plot(t, y, 'r', 'LineWidth', 2);                     % Salida del sistema en rojo
grid on;
xlabel('Tiempo [s]');
ylabel('Amplitud');
title('Señal de entrada y respuesta del sistema con retardo');
legend('Entrada (señal arbitraria)', 'Salida del sistema');
