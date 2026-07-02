%%
% Diseño de un FD-FIR pasa altos
% Fc = 800 Hz
% Fs = 2 kHz
% BP = 0.05
% BR = 0.05% = 0.0005
%%

clc;
clear;
close all;

%% Paso 1. Definir los parametros de diseño

fs = 2000;          % Frecuencia de muestreo en Hz
fc = 800;           % Frecuencia de corte en Hz

% Banda de transicion
f_stop = 700;       % Banda de rechazo hasta 700 Hz
f_pass = 800;       % Banda de paso desde 800 Hz

% Magnitudes deseadas
mags = [0 1];       % 0 = rechazo, 1 = paso

% Rizos
BP = 0.05;          % Rizo en banda de paso
BR = 0.05/100;      % Rizo en banda de rechazo = 0.0005

devs = [BR BP];     % Primero rechazo, despues paso

% Frecuencias de corte para kaiserord
fcuts = [f_stop f_pass];

%% Paso 2. Calcular orden del filtro

[n, Wn, beta, ftype] = kaiserord(fcuts, mags, devs, fs);

% Para filtro pasa altos FIR, el orden debe ser par
if mod(n,2) ~= 0
    n = n + 1;
end

%% Paso 3. Calcular coeficientes del filtro

b = fir1(n, Wn, 'high', kaiser(n+1,beta), 'noscale');

disp('Orden del filtro FIR:');
disp(n);

disp('Coeficientes del filtro:');
disp(b.');

%% Paso 4. Prueba del filtro

% Vector de tiempo, parecido al codigo fuente original
t = (0:1024)/fs;

% Señal de entrada
% 300 Hz debe ser rechazada
% 900 Hz debe pasar
x = sin(2*pi*300*t) + 0.5*sin(2*pi*900*t);

% Filtrado
y = filter(b,1,x);

%% Paso 5. Graficas como en el ejemplo

figure(1);
clf;

% Respuesta en frecuencia
subplot(3,1,1);
[H,f] = freqz(b,1,1024,fs);
plot(f,abs(H));
grid on;
title('Respuesta en frecuencia del filtro FIR pasa altos');
xlabel('Frecuencia (Hz)');
ylabel('|H(f)|');
xlim([0 fs/2]);

% Serie de entrada
subplot(3,1,2);
plot(t,x);
grid on;
title('Serie de Entrada');
xlabel('Tiempo (s)');
ylabel('Amplitud');
xs = ylim;

% Serie filtrada
subplot(3,1,3);
plot(t,y);
grid on;
title('Serie Filtrada por filtro pasa altos');
xlabel('Tiempo (s)');
ylabel('Amplitud');
ylim(xs);