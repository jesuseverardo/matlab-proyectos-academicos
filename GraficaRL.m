% Parámetros
L = 10e-3;       % Valor de la Inductancia en Henrys
R = 1000;       % Resistencia en Ohms
E = 2;          % Tensión de entrada en Voltios

% Cálculo de la tensión en el inductor
EV = E / R;                     % Tensión en el inductor
t = 0:1e-6:5e-5;                % Vector de tiempo (de 0 a 50 ms con paso de 1 µs)
VL = -E * exp(-R / L * t);      % Tensión en el inductor

% Gráfica
figure;
plot(t, VL, 'b');
title('voltaje de un inductor en un circuito RL (Grafica5)');
grid on;
xlabel('Tiempo (s)');
ylabel('Voltaje (V)');



