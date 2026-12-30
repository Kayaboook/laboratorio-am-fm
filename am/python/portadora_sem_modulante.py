import numpy as np
import matplotlib.pyplot as plt

plt.close('all')

# ------------------ parâmetros ------------------
N = 2**14
fstep = 0.5

# Vetores tempo e frequência
tstep = 1 / (N * fstep)
t = np.arange(0, N*tstep, tstep)
f = np.linspace(-N*fstep/2, N*fstep/2, N)

# ------------------ sinais ------------------
fc = 147
sinal1 = 0.65 * np.sin(2 * np.pi * fc * t)
sinal = sinal1

# ------------------ FFT ------------------
S = np.fft.fftshift(np.fft.fft(sinal) / N)

fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(10, 8))
fig.patch.set_facecolor('black')

# ------------------ gráficos ------------------
ax1.plot(t, sinal, label='Sinal total', color='RED')
ax1.set_title('Sinal no tempo', color='white', fontweight='bold')
ax1.set_xlabel('t (s)', color='white', fontweight='bold')
ax1.set_ylabel('Amplitude', color='white', fontweight='bold')
ax1.set_xlim(0, (1/fc)*4)

# Estética equivalente ao MATLAB
ax1.set_facecolor('black')
ax1.grid(True, color='white', alpha=0.25)
ax1.tick_params(colors='white', width=1.5)
for spine in ax1.spines.values():
    spine.set_color('white')

ax1.legend()
# --- Frequência ---
ax2.stem(f, np.abs(S), markerfmt=" ", basefmt=" ", linefmt='RED')
ax2.set_title('Espectro de Frequência', color='white')
ax2.set_xlabel('f (Hz)', color='WHITE')
ax2.set_ylabel('|S(f)|', color='WHITE')
ax2.set_xlim(-500, 500)
ax2.set_facecolor('black')
ax2.grid(True, alpha=0.3)
ax2.tick_params(colors='WHITE')

plt.tight_layout()
plt.show()
