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
ts = 0.1;             
delay = 2;            % Retardo de entrada en segundos

%Gz = tf(num, den, ts);                    
Gs = tf(num, den, 'InputDelay', delay);    % Sistema en tiempo continuo con retardo de entrada

%% ======================= RESPUESTA AL ESCALÓN =======================
[y_step, t_step] = step(Gs);   % Calcula la respuesta del sistema ante un escalón unitario

% --- Punto máximo de la respuesta ---
[y_max_step, idx_max_step] = max(y_step);    % Valor máximo y su índice
t_max_step = t_step(idx_max_step);          % Tiempo correspondiente al punto máximo
fprintf('--- RESPUESTA AL ESCALÓN ---\n');
fprintf('Punto máximo:\t%.4f\n', y_max_step);
fprintf('Tiempo máximo:\t%.4f s\n', t_max_step);

% --- Detección del tiempo de inicio de respuesta ---
y0 = y_step(1);                % Valor inicial de la respuesta
umbral = 0.001;                % Umbral pequeño para detectar cuando cambia la señal
idx_inicio_step = find(abs(y_step - y0) > umbral, 1, 'first');  % Primer punto que supera el umbral
if ~isempty(idx_inicio_step)
    t_inicio_step = t_step(idx_inicio_step);                    % Tiempo de inicio de respuesta
    fprintf('Tiempo de inicio de respuesta:\t%.4f s\n', t_inicio_step);
end

% --- Gráfica de la respuesta al escalón ---
figure;
plot(t_step, y_step, 'b', 'LineWidth', 1.5); hold on;                % Curva azul de la respuesta
plot(t_max_step, y_max_step, 'r*', 'MarkerSize', 10);               % Marca el punto máximo con *
if ~isnan(t_inicio_step)
    plot(t_inicio_step, y_step(idx_inicio_step), 'go', ...          % Marca el punto de inicio con un círculo verde
         'MarkerSize', 8, 'LineWidth', 1.5);
end
xlabel('Tiempo [s]');
ylabel('Amplitud');
title('Respuesta al escalón con puntos característicos');
legend('Respuesta al escalón','Punto máximo','Inicio de respuesta');
grid on;

%% ======================= RESPUESTA AL IMPULSO =======================
[y_imp, t_imp] = impulse(Gs);    % Calcula la respuesta del sistema ante un impulso

% --- Punto máximo de la respuesta ---
[y_max_imp, idx_max_imp] = max(y_imp);
t_max_imp = t_imp(idx_max_imp);
fprintf('\n--- RESPUESTA AL IMPULSO ---\n');
fprintf('Punto máximo:\t%.4f\n', y_max_imp);
fprintf('Tiempo máximo:\t%.4f s\n', t_max_imp);

% --- Detección del punto muerto ---
% Se usa la derivada numérica aproximada para identificar cuándo la señal
% empieza a cambiar significativamente respecto a su valor inicial.
dy = diff(y_imp)./diff(t_imp);              % Derivada aproximada (pendiente)
umbral_derivada = max(dy)*0.01;             % Se toma el 1% de la pendiente máxima como umbral
idx_muerto = find(dy > umbral_derivada, 1, 'first');  % Primer instante donde se supera el umbral
t_punto_muerto = t_imp(idx_muerto);
fprintf('Punto muerto detectado:\t%.4f s\n', t_punto_muerto);

% --- Gráfica de la respuesta al impulso ---
figure;
plot(t_imp, y_imp, 'b', 'LineWidth', 1.5); hold on;
plot(t_max_imp, y_max_imp, 'r*', 'MarkerSize', 10, 'LineWidth', 1.5);     % Punto máximo
plot(t_punto_muerto, y_imp(idx_muerto), 'go', 'MarkerSize', 8, 'LineWidth', 1.5); % Punto muerto
xlabel('Tiempo [s]');
ylabel('Amplitud');
title('Respuesta al impulso con punto máximo y punto muerto');
legend('Respuesta al impulso','Punto máximo','Punto muerto');
grid on;

