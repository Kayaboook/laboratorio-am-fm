% Ficheiro original analisado: FM_COMPARACAO_1KHZ.py
% FM_COMPARACAO_1KHZ.m
% Conversao de Python para MATLAB/Octave
% Comparacao de sinais FM a 1 kHz no dominio do tempo e da frequencia

clear; clc; close all;

% Parametros
numero_pontos = 2^10;
passo_frequencia = 2.5;
limite_frequencia = numero_pontos * passo_frequencia / 2;
limite_tempo = 1 / passo_frequencia;
passo_tempo = limite_tempo / numero_pontos;

amplitude_portadora = 1;
frequencia_portadora = 11.9;
frequencia_modulante = 1;
indice_modulacao = 8.4;
desvio_frequencia = indice_modulacao * frequencia_modulante;

% Vetores iniciais
tempo_inicial = -limite_tempo/2 : passo_tempo : limite_tempo/2 - passo_tempo;
frequencia_inicial = -limite_frequencia/2 : passo_frequencia : limite_frequencia/2 - passo_frequencia;

% Janela temporal para dois periodos do modulante
periodo_modulante = 1 / frequencia_modulante;
tempo = linspace(0, 2*periodo_modulante, 2000);

% Sinal modulante
sinal_modulante = cos(2*pi*frequencia_modulante*tempo);

% Integral numerica do modulante para FM
intervalo_tempo = tempo(2) - tempo(1);
integral_modulante = cumsum(sinal_modulante) * intervalo_tempo;

% Sinal FM
sinal_fm = amplitude_portadora * cos(2*pi*frequencia_portadora*tempo + 2*pi*desvio_frequencia*integral_modulante);

% FFT do sinal FM
espectro_fm = fftshift(fft(sinal_fm)) / length(sinal_fm);
frequencias_fft = fftshift(fftfreq_local(length(tempo), intervalo_tempo));

% Componentes teoricas pelas funcoes de Bessel
ordens_bessel = -6:6;
frequencias_bessel = frequencia_portadora + ordens_bessel * frequencia_modulante;
componentes_teoricas = amplitude_portadora * besselj(ordens_bessel, indice_modulacao);

% Graficos
figure('Color','w','Position',[100 100 1100 750]);

subplot(2,1,1);
plot(tempo, sinal_modulante, 'r--', 'LineWidth', 1.2); hold on;
plot(tempo, sinal_fm, 'k', 'LineWidth', 1.0);
grid on;
xlabel('t');
ylabel('A');
title('Sinal modulante e sinal FM');
legend('Sinal modulante', 'Sinal FM', 'Location', 'best');
xlim([0 2/frequencia_modulante]);
ylim([-1.1 1.1]);

subplot(2,1,2);
stem(frequencias_bessel, abs(componentes_teoricas), 'r', 'LineWidth', 1.0, 'Marker', 'o');
grid on;
xlabel('f');
ylabel('A');
title('Espectro teorico do sinal FM');
xlim([0 frequencia_portadora + desvio_frequencia + 4*frequencia_modulante]);

sgtitle('Comparacao FM - 1 kHz');
saveas(gcf, 'FM_COMPARACAO_1KHZ.png');

disp('Script MATLAB criado com sucesso.');

function f = fftfreq_local(N, d)
    if mod(N,2) == 0
        k = -N/2:N/2-1;
    else
        k = -(N-1)/2:(N-1)/2;
    end
    f = k / (N*d);
end
