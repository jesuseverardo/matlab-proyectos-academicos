% Parámetros de la serie de Fourier
T = 2*pi;  % Período de la función
n = 10;    % Número de términos en la serie

% Definición de la función periódica
f = @(t) square(t);

% Vector para desplazamiento en el tiempo
t = linspace(-T, T, 1000);

% Inicialización de las sumas
Spar = zeros(size(t));
Simpar = zeros(size(t));

% Cálculo de la serie de Fourier
for k = 1:n
    % Términos pares
    if mod(k, 2) == 0
        Bk = 2/(k*pi)*sin(k*t);
        Spar = Spar + Bk;
    end
    
    % Términos impares
    if mod(k, 2) == 1
        Ak = 2/(k*pi)*cos(k*t);
        Simpar = Simpar + Ak;
    end
end

% Suma total de la serie
Stotal = Spar + Simpar;

% Gráficas
figure;

%Grafica para la parte par
subplot(3, 1, 1);
plot(t, Spar, 'LineWidth', 1.5);
title('Componentes Pares');
grid on;

%Grafica para la parte impar
subplot(3, 1, 2);
plot(t, Simpar, 'LineWidth', 1.5);
title('Componentes Impares');
grid on;


%Grafica total de la serie de Fourier
subplot(3, 1, 3);
plot(t, Stotal, 'LineWidth', 1.5);
title(['Suma de ', num2str(n), ' términos']);
grid on;

% Etiquetas de las graficas
for i = 1:3
    subplot(3, 1, i);
    xlabel('Tiempo');
    ylabel('Amplitud');
    legend('Serie de Fourier');
end
