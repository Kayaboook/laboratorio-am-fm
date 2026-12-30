clc;
clear;
close all;



A  = 2;          % amplitude do sinal retangular
fc = 35;         % frequência de corte do filtro (Hz)

fs = 2000;       % frequência de amostragem
T  = 1;          % duração do sinal

N = fs * T;

t = linspace(0, T, N);

freqs = [fc/20, fc/4, fc/2, fc, 2*fc];
for k = 1:length(freqs)

    f = freqs(k);
    sinal = A * square(2*pi*f*t);
    S = fft(sinal);
    freq = (-N/2:N/2-1)*(fs/N);
    S_shift = fftshift(S);
    filtro = abs(freq) <= fc;
    % aplica filtro
    S_filtrado = S_shift .* filtro;

    % volta para forma original da FFT
    S_filtrado_ifft = ifftshift(S_filtrado);
    % sinal filtrado
    sinal_filtrado = ifft(S_filtrado_ifft);
    figure('Color','w');



    subplot(2,1,1);

    plot(t, sinal, 'b', 'LineWidth',1.2);
    hold on;

    plot(t, real(sinal_filtrado), 'r', 'LineWidth',2);

    % mostra no máximo 2 períodos
    xlim([0 2/f]);

    ylim([-2.5 2.5]);

    grid on;

    title(['Resposta temporal para f = ', num2str(f), ' Hz']);

    xlabel('Tempo (s)');
    ylabel('Amplitude');

    legend('Entrada (A)', 'Saída filtrada (C)');


    subplot(2,1,2);

    stem(freq, abs(S_shift)/N, ...
        'Marker','none', ...
        'LineWidth',1.2);

    hold on;

    xline(fc, '--r', 'f_c');
    xline(-fc, '--r');

    xlim([-150 150]);

    grid on;

    title('Espectro do sinal retangular');

    xlabel('Frequência (Hz)');
    ylabel('|X(f)|');

end