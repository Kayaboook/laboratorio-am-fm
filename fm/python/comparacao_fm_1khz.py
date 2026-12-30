import numpy as np
import matplotlib.pyplot as plt
from scipy.special import jv
from scipy.signal import square

# a) Inicialização
f_step = 2.5
N = 2**16

f_lim = N * f_step / 2
t_lim = 1 / f_step
t_step = t_lim / N

# Vetores de tempo e frequência
t = np.arange(N) * t_step
f = np.linspace(-N/2, N/2 - 1, N) * f_step

# d) Parâmetros do sinal
Ac = 1
fc = 10
fm = 1
m = 8.4
Df = m * fm

# Dois períodos do modulante
Tm = 1/fm
t_plot = np.linspace(0, 2*Tm, 2000)

# Sinal modulante (quadrado)
sin_m = square(2*np.pi*fm*t)
sin_m_plot = square(2*np.pi*fm*t_plot)

# e) Função de modulação FM
def my_FM_mod(sin_m, Ac, t, fc, Df):
    dt = t[1] - t[0]
    int_x = np.cumsum(sin_m) * dt
    return Ac * np.cos(2*np.pi*fc*t + 2*np.pi*Df*int_x)

# Sinal FM completo
sin_FM = my_FM_mod(sin_m, Ac, t, fc, Df)

# FFT
sin_FM_f = np.fft.fftshift(np.fft.fft(sin_FM) / N)
sin_FM_f_abs = np.abs(sin_FM_f)

# Componentes teóricas (Bessel)
k = np.arange(-10, 11)
f_bessel = fc + k * fm
A_bessel = Ac * jv(k, m)

# b) Visualização
plt.figure(figsize=(10, 7))

# ----- Tempo -----
plt.subplot(2, 1, 1)
plt.plot(t_plot, sin_m_plot, 'r', label='sin_m (quadrado)')
plt.plot(t_plot, my_FM_mod(sin_m_plot, Ac, t_plot, fc, Df), 'k', label='sin_FM')

plt.xlabel('t (s)')
plt.ylabel('|A|')
plt.xlim([0, 2*Tm])
plt.ylim([-1.1, 1.1])
plt.grid(True)
plt.legend()

# ----- Frequência -----
plt.subplot(2, 1, 2)
plt.stem(f, sin_FM_f_abs, linefmt='k-', markerfmt='ko', basefmt=' ')
plt.stem(f_bessel, np.abs(A_bessel), linefmt='r-', markerfmt='ro', basefmt=' ')

plt.xlabel('f (kHz)')
plt.ylabel('|A|')
plt.xlim([0, fc + Df + 4*fm])
plt.ylim([0, max(sin_FM_f_abs) + 0.4])
plt.grid(True)
plt.legend(['Espectro numérico', 'Componentes teóricas (Bessel)'])

plt.tight_layout()
plt.show()
