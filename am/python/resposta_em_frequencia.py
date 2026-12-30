import numpy as np
import matplotlib.pyplot as plt

# Dados experimentais
f_khz = np.array([1.75, 8.75, 17.75, 35, 70])
vout = np.array([2.8, 2.24, 2.2, 0.67, 0.2])

# Normalização relativamente ao valor máximo
g0 = 1.0  # ganho máximo (normalizado)
ganho_db = 20 * np.log10(vout / g0)

# Gráfico
plt.figure(figsize=(8, 5))
plt.plot(f_khz, ganho_db, 'o-', color='blue', linewidth=1.8, markersize=7)
plt.axhline(-3, color='red', linestyle='--', linewidth=1.2, label='-3 dB')
plt.grid(True, linestyle='--', alpha=0.4)
plt.xlabel('Frequência (kHz)')
plt.ylabel('Ganho normalizado (dB)')
plt.title('Resposta em frequência do filtro do kit recetor')
plt.legend()
plt.tight_layout()
plt.show()