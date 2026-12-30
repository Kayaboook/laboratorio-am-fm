import numpy as np
import matplotlib.pyplot as plt

# Parâmetros
N = 1000
fstep = 0.25
fc = 33
fm = 1
Ac = 1.2
m = 0.4815
sp = 1

# Tempo e frequência
t = np.arange(0, 1/fstep, 1/(N*fstep))
f = np.arange(-N*fstep/2, N*fstep/2, fstep)

# Sinal AM
modulante = np.sin(2*np.pi*fm*t)
portadora = Ac * np.sin(2*np.pi*fc*t)
sinal = portadora * (sp + m*modulante)
envolvente = Ac * (sp + m*modulante)

# FFT
S = np.fft.fft(sinal) / N
sinal_rec = np.fft.ifft(S) * N
espectro = np.abs(np.fft.fftshift(S))

# Gráficos
fig, ax = plt.subplots(2, 1, figsize=(10, 8))
fig.patch.set_facecolor('black')

# Domínio do tempo
ax[0].plot(t, envolvente, 'b', t, -envolvente, 'b')
ax[0].plot(t, sinal, 'y', linewidth=3)
ax[0].plot(t, np.real(sinal_rec), 'r', linewidth=1)
ax[0].set_title('Sinal no tempo', color='white')
ax[0].set_xlabel('t (s)', color='white')
ax[0].set_ylabel('Amplitude', color='white')
ax[0].set_xlim(0, t[-1])
ax[0].set_facecolor('black')
ax[0].grid(True, alpha=0.3)
ax[0].tick_params(colors='white')

# Domínio da frequência
ax[1].stem(f, espectro, linefmt='r-', markerfmt=' ', basefmt=' ')
ax[1].set_title('Espectro (amplitude)', color='white')
ax[1].set_xlabel('f (Hz)', color='white')
ax[1].set_ylabel('|S(f)|', color='white')
ax[1].set_xlim(-35, 35)
ax[1].set_facecolor('black')
ax[1].grid(True, alpha=0.3)
ax[1].tick_params(colors='white')

plt.tight_layout()
plt.show()
