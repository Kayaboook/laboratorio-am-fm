clc;
clear;
close all;

% Parâmetros
N = 1000;
fstep = 2^-2;
fc = 33;
fm = 1;
Ac = 1.2;
m = 0.8666;
sp = 1;

% Eixos
t = 0 : 1/(N*fstep) : 1/fstep - 1/(N*fstep);
f = -N*fstep/2 : fstep : N*fstep/2 - fstep;

% Sinais
modulante = sin(2*pi*fm*t);
portadora = Ac*sin(2*pi*fc*t);
sinal = portadora .* (sp + m*modulante);
envolvente = Ac*(sp + m*modulante);

% FFT
S = fft(sinal)/N;
sinal_rec = ifft(S)*N;
espectro = abs(fftshift(S));

% Figura
figure('Color','k');

subplot(2,1,1);
plot(t, envolvente, 'b', 'LineWidth', 2); hold on;
plot(t, -envolvente, 'b', 'LineWidth', 2);
plot(t, sinal, 'y', 'LineWidth', 3);
plot(t, real(sinal_rec), 'r', 'LineWidth', 1);
xlim([0 t(end)]);
ylim([-max(envolvente)-0.2 max(envolvente)+0.2]);
title('Sinal no tempo', 'Color', 'w');
xlabel('t (s)', 'Color', 'w');
ylabel('Amplitude', 'Color', 'w');
set(gca, 'Color', 'k', 'XColor', 'w', 'YColor', 'w');
grid on;

subplot(2,1,2);
stem(f, espectro, 'r', 'Marker', 'none');
xlim([-35 35]);
ylim([0 max(espectro)+0.1]);
title('Espectro (amplitude)', 'Color', 'w');
xlabel('f (Hz)', 'Color', 'w');
ylabel('|S(f)|', 'Color', 'w');
set(gca, 'Color', 'k', 'XColor', 'w', 'YColor', 'w');
grid on;