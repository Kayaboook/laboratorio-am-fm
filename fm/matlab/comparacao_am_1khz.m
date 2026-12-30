% Ficheiro original analisado: fm_am_COMPARACAO.py
% FM_AM_COMPARACAO.m
% Conversao de Python para MATLAB/Octave
% Comparacao de sinais AM no dominio do tempo e da frequencia

clear; clc; close all;

% Parametros
numero_pontos = 1000;
passo_frequencia = 0.25;
frequencia_portadora = 8;
frequencia_modulante = 1;
amplitude_portadora = 1.8;
indice_modulacao = 0.4815;
termo_constante = 1;

% Vetores de tempo e frequencia
tempo = 0 : 1/(numero_pontos*passo_frequencia) : (1/passo_frequencia - 1/(numero_pontos*passo_frequencia));
frequencia = -numero_pontos*passo_frequencia/2 : passo_frequencia : numero_pontos*passo_frequencia/2 - passo_frequencia;

% Sinais
sinal_modulante = sin(2*pi*frequencia_modulante*tempo);
sinal_portadora = amplitude_portadora * sin(2*pi*frequencia_portadora*tempo);
sinal_am = sinal_portadora .* (termo_constante + indice_modulacao*sinal_modulante);
envolvente = amplitude_portadora * (termo_constante + indice_modulacao*sinal_modulante);

% FFT e reconstrucao
transformada_sinal = fft(sinal_am) / numero_pontos;
sinal_reconstruido = ifft(transformada_sinal) * numero_pontos;
espectro_amplitude = abs(fftshift(transformada_sinal));

% Graficos
figure('Color','k','Position',[100 100 1100 800]);

subplot(2,1,1);
plot(tempo, envolvente, 'b', 'LineWidth', 1.0); hold on;
plot(tempo, -envolvente, 'b', 'LineWidth', 1.0);
plot(tempo, sinal_am, 'y', 'LineWidth', 2.0);
plot(tempo, real(sinal_reconstruido), 'r', 'LineWidth', 1.0);
grid on;
set(gca, 'Color', 'k', 'XColor', 'w', 'YColor', 'w', 'GridAlpha', 0.3);
title('Sinal no Tempo', 'Color', 'w');
xlabel('t (s)', 'Color', 'w');
ylabel('Amplitude', 'Color', 'w');
xlim([0 tempo(end)]);
legend('Envolvente', 'Envolvente negativa', 'Sinal AM', 'Sinal reconstruido', ...
    'TextColor', 'w', 'Location', 'best');

subplot(2,1,2);
stem(frequencia, espectro_amplitude, 'r', 'Marker', 'none', 'LineWidth', 1.0);
grid on;
set(gca, 'Color', 'k', 'XColor', 'w', 'YColor', 'w', 'GridAlpha', 0.3);
title('Espectro (Amplitude)', 'Color', 'w');
xlabel('f (Hz)', 'Color', 'w');
ylabel('|S(f)|', 'Color', 'w');
xlim([-35 35]);

saveas(gcf, 'FM_AM_COMPARACAO.png');
disp('Script MATLAB criado com sucesso.');
