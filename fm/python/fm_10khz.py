import numpy as np
import matplotlib.pyplot as plt
from scipy.special import jv

# a) Inicialização
fstep = 2.5
N = 2**10
flim = N * fstep / 2
tlim = 1 / fstep
tstep = tlim / N

t = np.arange(-tlim/2, tlim/2, tstep)
f = np.arange(-flim/2, flim/2, fstep)

# d) Parâmetros do sinal
Ac = 1
fc = 104
fm = 10
m = 8.4
Df = m * fm

Tm = 1 / fm
t = np.linspace(0, 2*Tm, 2000)

sinm = np.cos(2*np.pi*fm*t)

dt = t[1] - t[0]
intx = np.cumsum(sinm) * dt
sinFM = Ac * np.cos(2*np.pi*fc*t + 2*np.pi*Df*intx)

# f) FFT do sinal FM
sinFMf = np.fft.fftshift(np.fft.fft(sinFM)) / len(sinFM)
f_fft = np.fft.fftshift(np.fft.fftfreq(len(t), d=dt))

# c) Envolvente teórica por Bessel
n = np.arange(-6, 7)
fbessel = fc + n * fm
sinFM_teorico = Ac * jv(n, m)

# b) Visualização
plt.figure(figsize=(10, 7))

plt.subplot(2, 1, 1)
plt.plot(t, sinm, 'r--', label='sinal modulante')
plt.plot(t, sinFM, 'k', label='sinal FM')
plt.xlim(0, 2/fm)   # dois períodos do sinal modulante
plt.ylim(-1.1, 1.1)
plt.xlabel('t')
plt.ylabel('A')
plt.grid(True)
plt.legend()

plt.subplot(2, 1, 2)
#plt.stem(f_fft, np.abs(sinFMf), linefmt='k-', markerfmt='ko', basefmt=' ')
plt.stem(fbessel, np.abs(sinFM_teorico), linefmt='r--', markerfmt='ro', basefmt=' ')
plt.xlim(0, fc + Df + 4*fm)
plt.xlabel('f')
plt.ylabel('A')
plt.grid(True)

plt.tight_layout()
plt.show()