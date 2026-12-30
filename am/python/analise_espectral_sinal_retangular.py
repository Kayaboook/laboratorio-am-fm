import numpy as np
import matplotlib.pyplot as plt

# ==========================================================
# PARÂMETROS
# ==========================================================

A = 1               # amplitude
fc = 35               # frequência de corte do filtro
fs = 1000             # frequência de amostragem
T = 1                 # duração do sinal
N = fs * T

t = np.linspace(0, T, N, endpoint=False)

# Frequências pedidas no enunciado
freqs = [fc/20, fc/4,fc, fc/2, 2*fc]



for f in freqs:

   

    sinal = A * np.sign(np.sin(2*np.pi*f*t))



    S = np.fft.fft(sinal)
    freq = np.fft.fftfreq(N, d=1/fs)

 
    filtro = np.abs(freq) <= fc

    # aplica filtro
    S_filtrado = S * filtro

    # volta ao domínio do tempo
    sinal_filtrado = np.fft.ifft(S_filtrado)

  
    plt.figure(figsize=(12,8))

  

    plt.subplot(2,1,1)

    plt.plot(t, sinal, label='Entrada (A)')
    plt.plot(t, np.real(sinal_filtrado),
             label='Saída filtrada (C)',
             linewidth=2)

    plt.xlim(0, 2/f)  # mostra até 2 períodos

    plt.title(f'f = {f:.2f} Hz')
    plt.xlabel('Tempo (s)')
    plt.ylabel('Amplitude')
    plt.grid(True)
    plt.legend()

  

    plt.subplot(2,1,2)

    plt.stem(freq[:N//2],
             np.abs(S[:N//2])/N,
             markerfmt=" ", basefmt=" ")

    plt.axvline(fc, color='r', linestyle='--',
                label='fc')

    plt.xlabel('Frequência (Hz)')
    plt.ylabel('|X(f)|')
    plt.title('Espectro do sinal retangular')
    plt.grid(True)
    plt.legend()

    plt.tight_layout()
    plt.show()