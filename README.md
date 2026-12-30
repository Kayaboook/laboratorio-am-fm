# Laboratório de modulação AM e FM

A mesma informação pode viajar de duas maneiras: na altura da onda (AM) ou na sua frequência (FM). Neste laboratório montaram-se as duas num kit de ensino, mediram-se no osciloscópio e compararam-se com simulações em Python e MATLAB.

![Sinal AM no osciloscópio](imagens/am-osciloscopio.jpg)

## AM: a informação está na altura da onda

A portadora do kit tem 33 kHz. Com um sinal de 1 kHz à entrada, a altura da onda passa a desenhar esse sinal, como na fotografia. Quanto maior a entrada, mais fundo é o desenho:

| Entrada | Índice de modulação medido | Saída do recetor |
|---|---:|---:|
| 1 Vpp | 0,48 | 1,1 V |
| 2 Vpp | 0,87 | 2,2 V |

Acima de 1 o sinal deforma-se. O índice também se pode ler de outra forma: em modo XY, o osciloscópio desenha um trapézio, e as suas alturas dão o valor.

![Trapézio de AM no osciloscópio](imagens/trapezio-osciloscopio.jpg)

## FM: a informação está na frequência

Aqui a altura fica igual e é a frequência que muda. Sem sinal, a portadora do kit tem cerca de 104 kHz. Com tensões entre −4 e +4 V à entrada, varia entre 29 e 166 kHz:

![Frequência da portadora em função da tensão de entrada](imagens/fm-frequencia-tensao.png)

O declive médio é de cerca de 18 kHz por volt. Não é uma reta perfeita: junto aos extremos, a frequência responde menos.

Em simulação, vê-se a onda a apertar e a alargar conforme o sinal de entrada, e o espectro a espalhar-se por muitas riscas:

![Simulação de um sinal FM no tempo e na frequência](imagens/fm-simulado.png)

## O que há aqui

| Pasta | Conteúdo |
|---|---|
| [`am/`](am) | Simulações de AM, em Python e MATLAB |
| [`fm/`](fm) | Simulações de FM e comparação com AM, em Python e MATLAB |
| [`relatorios/`](relatorios) | Relatórios de [AM](relatorios/relatorio-am.pdf) e de [FM](relatorios/relatorio-fm.pdf), com as medições e as fotografias |
| [`docs/`](docs/enunciado.pdf) | Enunciado |

Para correr as simulações em Python:

```bash
pip install -r requirements.txt
python am/python/am_1vpp_1khz.py
```

## Contexto

Laboratórios de Fundamentos de Telecomunicações, da Licenciatura em Engenharia Eletrotécnica e das Telecomunicações da Escola Superior de Tecnologia de Castelo Branco, 2025/2026. O enunciado é do docente Paulo Torres e está aqui com a sua autorização.

Autores: Echarme Kaya e Walter Cardoso da Silva.
