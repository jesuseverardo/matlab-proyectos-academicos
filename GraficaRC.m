% Parámetros
C = 1e-6;   % Valor del Capacitor (Fd)
R = 750;   % Resistencia (Ohm)
E = 1.6;      % Voltaje de entrada (V)
t = 0:1e-8:5e-3; % Vector de tiempo de 0 a 5 ms con incrementos de 10 ns

% Cálculo de VC
VC = E * (1 - exp(-t / (R * C)));

% Gráfica
figure;
plot(t, VC, 'b'); % Trazar la curva de VC en azul
grid on;
xlabel('TIEMPO (s)');
ylabel('VOLTAJE (V)');
title('voltaje de un capacitor en un circuito RC (Grafica4)');


