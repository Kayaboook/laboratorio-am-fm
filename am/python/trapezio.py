import numpy as np
import matplotlib.pyplot as plt

# Dados medidos
Ac = 1.2
Vmax = 0.70; Vmin = 0.32    # envolvente experimental
Lmax = 8.0;  Lmin = 3.0     # trapézio teórico (guião)
fc = 33e3; fm = 1e3; fs = 2e6; dur = 0.006

# Cálculo dos índices de modulação
m_env  = (Vmax - Vmin) / (Vmax + Vmin)
m_trap = (Lmax - Lmin) / (Lmax + Lmin)
erro   = abs(m_env - m_trap) / m_trap * 100

print(f"m (envolvente) = {m_env:.4f}")
print(f"m (trapézio)   = {m_trap:.4f}")
print(f"Diferença      = {erro:.1f} %")

# Simulação modo XY
t = np.arange(0, dur, 1/fs)
Am = m_env * Ac
sinal_m  = Am * np.cos(2*np.pi*fm*t)
sinal_am = Ac*(1 + m_env*np.cos(2*np.pi*fm*t))*np.cos(2*np.pi*fc*t)
sinal_am_1=Ac*(1 + m_trap*np.cos(2*np.pi*fm*t))*np.cos(2*np.pi*fc*t)

fig, ax = plt.subplots(figsize=(7,6))
ax.plot(sinal_m, sinal_am, color='#00ff88', lw=0.5, alpha=0.8)
ax.set_facecolor('black'); fig.patch.set_facecolor('black')
ax.set_title(f"Modo XY - Trapezio AM  |  m = {m_env:.4f}", color='white')
ax.set_xlabel("Modulante (V)", color='white')
ax.set_ylabel("Sinal AM (V)", color='white')
ax.tick_params(colors='white')
ax.grid(True, color='grey', alpha=0.2)
for sp in ax.spines.values(): sp.set_color('grey')
plt.tight_layout(); plt.show()
#plot AM trapezio
plt.figure(figsize=(12, 6))
plt.plot(t[:1000], sinal_am[:1000], label='AM - Envolvente Experimental', color='cyan')
plt.plot(t[:1000], sinal_am_1[:1000], label='AM - Trapezio Teórico', color='magenta')
plt.xlabel('Tempo (s)')
plt.ylabel('Sinal AM (V)')
plt.title('Comparação entre os Métodos de Modulação AM')
plt.legend()
plt.grid(True, color='grey', alpha=0.2)
plt.show()
