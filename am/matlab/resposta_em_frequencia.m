% Dados experimentais
f_khz = [2, 10, 20, 40, 80];
vout  = [2.8, 2.24, 2.2, 0.67, 0.2];

% Normalização relativamente ao valor máximo
g0 = 1.0;   % ganho máximo (normalizado)
ganho_db = 20 * log10(vout / g0);

% Gráfico
figure;
plot(f_khz, ganho_db, 'o-', ...
    'Color', 'b', ...
    'LineWidth', 1.8, ...
    'MarkerSize', 7);
hold on;

yline(-3, 'r--', ...
    'LineWidth', 1.2, ...
    'DisplayName', '-3 dB');

grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.4);

xlabel('Frequência (kHz)');
ylabel('Ganho normalizado (dB)');
title('Resposta em frequência do filtro do kit recetor');
legend('Dados experimentais', '-3 dB', 'Location', 'best');
