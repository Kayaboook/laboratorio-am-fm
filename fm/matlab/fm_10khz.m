% Ficheiro original analisado: MOLACAO_FM_F_10KHZ.py
% MODULACAO_FM_F_10KHZ.m
% Conversao de um script Python para MATLAB/Octave
% Analise de modulacao FM com frequencia de 10 kHz

clear; clc; close all;

% Parametros
fs = 1e6;              % frequencia de amostragem
fc = 100e3;            % frequencia da portadora
fm = 10e3;             % frequencia do sinal modulante
Am = 1;                % amplitude do sinal modulante
Ac = 1;                % amplitude da portadora
beta = 5;              % indice de modulacao FM
T = 2e-3;              % duracao do sinal

t = 0:1/fs:T-1/fs;

% Sinal modulante
m = Am * cos(2*pi*fm*t);

% Sinal FM
s = Ac * cos(2*pi*fc*t + beta*sin(2*pi*fm*t));

% FFT
N = length(s);
S = fftshift(fft(s));
f = linspace(-fs/2, fs/2, N);

% Graficos
figure('Color','w','Position',[100 100 1100 700]);

subplot(3,1,1);
plot(t*1e3, m, 'LineWidth', 1.2);
grid on;
xlabel('Tempo (ms)');
ylabel('Amplitude');
title('Sinal Modulante');

subplot(3,1,2);
plot(t*1e3, s, 'LineWidth', 1.0);
grid on;
xlabel('Tempo (ms)');
ylabel('Amplitude');
title('Sinal FM');
xlim([0 0.5]);

subplot(3,1,3);
plot(f/1e3, abs(S)/max(abs(S)), 'LineWidth', 1.0);
grid on;
xlabel('Frequencia (kHz)');
ylabel('Magnitude Normalizada');
title('Espectro do Sinal FM');
xlim([(fc-80e3)/1e3 (fc+80e3)/1e3]);

sgtitle('Modulacao FM - fm = 10 kHz');

% Guardar figura automaticamente
saveas(gcf, 'MODULACAO_FM_F_10KHZ.png');

disp('Script MATLAB criado e pronto a executar.');
