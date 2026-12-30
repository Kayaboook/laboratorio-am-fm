% Dados medidos
Ac = 1.2;
Vmax = 0.70;
Vmin = 0.32;      % Envolvente experimental
Lmax = 8.0;
Lmin = 3.0;       % Trapézio teórico (guião)

fc = 33e3;        % Frequência da portadora
fm = 1e3;         % Frequência da modulante
fs = 2e6;         % Frequência de amostragem
dur = 0.006;      % Duração do sinal

% Cálculo dos índices de modulação
m_env  = (Vmax - Vmin) / (Vmax + Vmin);
m_trap = (Lmax - Lmin) / (Lmax + Lmin);
erro   = abs(m_env - m_trap) / m_trap * 100;

fprintf('m (envolvente) = %.4f\n', m_env);
fprintf('m (trapézio)   = %.4f\n', m_trap);
fprintf('Diferença      = %.1f %%\n', erro);

% Simulação no modo XY
t = 0:1/fs:dur-1/fs;

Am = m_env * Ac;

sinal_m   = Am * cos(2*pi*fm*t);
sinal_am  = Ac * (1 + m_env  * cos(2*pi*fm*t)) .* cos(2*pi*fc*t);
sinal_am1 = Ac * (1 + m_trap * cos(2*pi*fm*t)) .* cos(2*pi*fc*t);

%% Gráfico XY (Trapézio AM)
figure('Color', 'black');
plot(sinal_m, sinal_am, 'Color', [0 1 0.53], 'LineWidth', 0.5);
set(gca, 'Color', 'black', ...
         'XColor', 'white', ...
         'YColor', 'white', ...
         'GridColor', [0.5 0.5 0.5], ...
         'GridAlpha', 0.2);

title(sprintf('Modo XY - Trapézio AM | m = %.4f', m_env), 'Color', 'white');
xlabel('Modulante (V)', 'Color', 'white');
ylabel('Sinal AM (V)', 'Color', 'white');
grid on;
box on;

%% Comparação entre os métodos de modulação AM
figure;
plot(t(1:1000), sinal_am(1:1000), 'c', 'LineWidth', 1.2);
hold on;
plot(t(1:1000), sinal_am1(1:1000), 'm', 'LineWidth', 1.2);

xlabel('Tempo (s)');
ylabel('Sinal AM (V)');
title('Comparação entre os Métodos de Modulação AM');
legend('AM - Envolvente Experimental', ...
       'AM - Trapézio Teórico', ...
       'Location', 'best');
grid on;
