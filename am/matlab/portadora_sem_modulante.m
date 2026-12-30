
close all; clear; clc;

%===========================================================
N = 2^12;
f_step = 1; 
f_lim = N*f_step/2;

t_lim = 1/f_step; 
t_step = t_lim/N;

f = -f_lim:f_step:f_lim-f_step;
t = 0:t_step:t_lim-t_step;

%===========================================================
% PARAMETROS DO SINAL
fi = 33;      % frequência
A  = 1.2;     % amplitude

signal_t = A*cos(2*pi*fi*t);

% FFT
signal_f = fft(signal_t)/N;
signal_f_plot = fftshift(signal_f);

% Potência média
S = mean(abs(signal_t).^2)

%===========================================================
% FIGURA
figure(1);
set(gcf,'Color','k');

FS = 14;  
LW = 2;

%===========================================================
% TEMPO
subplot(2,1,1)
plot(t, signal_t, 'r', 'LineWidth', LW); hold on;

xlabel('t (s)','Color','w','FontWeight','bold','FontSize',FS);
ylabel('s(t)','Color','w','FontWeight','bold','FontSize',FS);
title('Sinal no tempo','Color','w','FontWeight','bold','FontSize',FS);

xlim([0 (1/fi)*2]);
ylim([-A-0.2 A+0.2]);

set(gca,'Color','k', ...
        'XColor','w','YColor','w', ...
        'FontWeight','bold','FontSize',FS, ...
        'LineWidth',LW);
set(gca,'GridColor','w','GridAlpha',0.25);
grid on; box on;

%===========================================================
% FREQUÊNCIA
subplot(2,1,2)
stem(f, abs(signal_f_plot), 'r', 'LineWidth', 2, 'Marker', 'none');

xlabel('f (Hz)','Color','w','FontWeight','bold','FontSize',FS);
ylabel('|S(f)|','Color','w','FontWeight','bold','FontSize',FS);
title('Espectro (amplitude)','Color','w','FontWeight','bold','FontSize',FS);

xlim([-100 100]);   % ajustado para ver o pico em ±33 Hz
ylim([0 max(abs(signal_f_plot))*1.1]);

set(gca,'Color','k', ...
        'XColor','w','YColor','w', ...
        'FontWeight','bold','FontSize',FS, ...
        'LineWidth',LW);
set(gca,'GridColor','w','GridAlpha',0.25);
grid on; box on;



