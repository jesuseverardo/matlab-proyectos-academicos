clear; clc; close all;

fs = 100000;        % Frecuencia de muestreo [Hz]
fc = 1000;          % Frecuencia de corte [Hz]
orden = 24;         % Orden del filtro FIR
Ncoef = orden + 1;  % Número de coeficientes

% 2) Diseño del filtro FIR pasa-bajos
Wn = fc/(fs/2);                       
b = fir1(orden, Wn, 'low', hamming(Ncoef));

disp('Coeficientes del filtro FIR:');
disp(b.');

writematrix(b.', 'coeficientes.csv');

% 3) Respuesta en frecuencia y densidad de potencia espectral
[H, f] = freqz(b, 1, 4096, fs);

figure(1); clf;

subplot(2,1,1);
plot(f, 20*log10(abs(H) + eps), 'LineWidth', 1.2);
grid on;
xlabel('Frecuencia (Hz)');
ylabel('Magnitud (dB)');
title('Respuesta en frecuencia del filtro FIR pasa-bajos');
xline(fc, '--', 'fc = 1 kHz');
xlim([0 5000]);

subplot(2,1,2);
[Pxx, f_psd] = periodogram(b, [], 4096, fs, 'power');
plot(f_psd, 10*log10(Pxx + eps), 'LineWidth', 1.2);
grid on;
xlabel('Frecuencia (Hz)');
ylabel('PSD (dB/Hz)');
title('Densidad de potencia espectral del filtro FIR');
xline(fc, '--', 'fc = 1 kHz');
xlim([0 5000]);

% 4) Respuesta temporal para tres señales senoidales

T10 = 0.3;
t10 = 0:1/fs:T10;
x10 = sin(2*pi*10*t10);
y10 = filter(b, 1, x10);

figure(2); clf;
plot(t10, x10, 'b', 'LineWidth', 1.1); hold on;
plot(t10, y10, 'r--', 'LineWidth', 1.2);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Respuesta temporal del filtro para señal de 10 Hz');
legend('Entrada 10 Hz', 'Salida filtrada 10 Hz');
xlim([0 T10]);

T1000 = 0.008;
t1000 = 0:1/fs:T1000;
x1000 = sin(2*pi*1000*t1000);
y1000 = filter(b, 1, x1000);

figure(3); clf;
plot(t1000, x1000, 'b', 'LineWidth', 1.1); hold on;
plot(t1000, y1000, 'r--', 'LineWidth', 1.2);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Respuesta temporal del filtro para señal de 1 kHz');
legend('Entrada 1 kHz', 'Salida filtrada 1 kHz');
xlim([0 T1000]);

T3000 = 0.004;
t3000 = 0:1/fs:T3000;
x3000 = sin(2*pi*3000*t3000);
y3000 = filter(b, 1, x3000);

figure(4); clf;
plot(t3000, x3000, 'b', 'LineWidth', 1.1); hold on;
plot(t3000, y3000, 'r--', 'LineWidth', 1.2);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Respuesta temporal del filtro para señal de 3 kHz');
legend('Entrada 3 kHz', 'Salida filtrada 3 kHz');
xlim([0 T3000]);

% 5) Figura resumen con las tres señales
figure(5); clf;

subplot(3,1,1);
plot(t10, x10, 'b', 'LineWidth', 1.0); hold on;
plot(t10, y10, 'r--', 'LineWidth', 1.1);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Entrada y salida para 10 Hz');
legend('Entrada', 'Salida');
xlim([0 T10]);

subplot(3,1,2);
plot(t1000, x1000, 'b', 'LineWidth', 1.0); hold on;
plot(t1000, y1000, 'r--', 'LineWidth', 1.1);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Entrada y salida para 1 kHz');
legend('Entrada', 'Salida');
xlim([0 T1000]);

subplot(3,1,3);
plot(t3000, x3000, 'b', 'LineWidth', 1.0); hold on;
plot(t3000, y3000, 'r--', 'LineWidth', 1.1);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Entrada y salida para 3 kHz');
legend('Entrada', 'Salida');
xlim([0 T3000]);

fid = fopen('coefficients.h', 'w');

fprintf(fid, '/* coefficients.h\n');
fprintf(fid, ' * Filtro FIR pasa-bajos\n');
fprintf(fid, ' * Orden: %d\n', orden);
fprintf(fid, ' * Frecuencia de corte: %.0f Hz\n', fc);
fprintf(fid, ' * Frecuencia de muestreo: %.0f Hz\n', fs);
fprintf(fid, ' */\n\n');

fprintf(fid, '#ifndef __COEFFICIENTS_H\n');
fprintf(fid, '#define __COEFFICIENTS_H\n\n');

fprintf(fid, '#define FS_COEF %dU\n', fs);
fprintf(fid, '#define N_COEF %dU\n\n', Ncoef);

fprintf(fid, 'float coef[N_COEF] = {\n');
for k = 1:Ncoef
    if k < Ncoef
        fprintf(fid, '    %.8ff,\n', b(k));
    else
        fprintf(fid, '    %.8ff\n', b(k));
    end
end
fprintf(fid, '};\n\n');

fprintf(fid, '#endif /* __COEFFICIENTS_H */\n');

fclose(fid);

disp('Archivo coeficientes.csv generado.');
disp('Archivo coefficients.h generado.');