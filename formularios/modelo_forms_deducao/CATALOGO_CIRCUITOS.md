# 🔌 CATÁLOGO COMPLETO DE CIRCUITOS - Referência Rápida

Todos os tipos de circuitos de eletricidade e eletrônica disponíveis no projeto.

## 📋 Índice

1. [Componentes Básicos](#componentes-básicos)
2. [Fontes de Energia](#fontes-de-energia)
3. [Semicondutores Discretos](#semicondutores-discretos)
4. [Amplificadores Operacionais](#amplificadores-operacionais)
5. [Proteção e Controle](#proteção-e-controle)
6. [Transformadores e Bobinas](#transformadores-e-bobinas)
7. [Circuitos Combinados](#circuitos-combinados)
8. [Retificadores e Conversores](#retificadores-e-conversores)
9. [Filtros](#filtros)
10. [Amplificadores Discretos](#amplificadores-discretos)

---

## 1. Componentes Básicos

### Resistor
```latex
\begin{CircuitDraw}[circuit, scale=0.8]
  \draw (0,0) to[R=$R$] (2,0);
\end{CircuitDraw}
```
- **Símbolo:** ⚊
- **Função:** Limita corrente, dissipa energia
- **Variações:** Potenciômetro, reostato

### Indutor
```latex
\begin{CircuitDraw}[circuit, scale=0.8]
  \draw (0,0) to[L=$L$] (2,0);
\end{CircuitDraw}
```
- **Símbolo:** ⟲⟲
- **Função:** Armazena energia em campo magnético
- **Variações:** Com núcleo de ferro, de ar, bobina

### Capacitor
```latex
\begin{CircuitDraw}[circuit, scale=0.8]
  \draw (0,0) to[C=$C$] (2,0);
\end{CircuitDraw}
```
- **Símbolo:** ∥
- **Função:** Armazena energia em campo elétrico
- **Variações:** Eletrolítico, de filme, cerâmico

---

## 2. Fontes de Energia

### Fonte de Tensão CC
```latex
\draw (0,0) to[V=$V_{CC}$] (0,2);
```
- **Voltagem constante**
- **Exemplo:** Bateria, fonte de alimentação

### Fonte de Tensão CA
```latex
\draw (0,0) to[sV=$V_{AC}$] (0,2);
```
- **Voltagem senoidal**
- **Exemplo:** Geradores, rede elétrica

### Fonte de Corrente
```latex
\draw (0,0) to[I=$I$] (0,2);
```
- **Corrente constante**
- **Uso:** Alimentação de espelhos de corrente

### Bateria
```latex
\draw (0,0) to[battery=$E$] (0,2);
```
- **Fonte química**
- **Variações:** Primária, secundária

---

## 3. Semicondutores Discretos

### Diodo Comum
```latex
\draw (0,0) to[D=$D$] (2,0);
```
- **Função:** Retificação, proteção
- **Polaridade:** Ânodo (+), Cátodo (-)

### Diodo Zener
```latex
\draw (0,0) to[Zd=$D_Z$] (2,0);
```
- **Função:** Regulação de tensão
- **Modo:** Condução reversa

### LED
```latex
\draw (0,0) to[led=$LED$] (2,0);
```
- **Função:** Emissão de luz
- **Cores:** Vermelho, verde, azul, branco

### Fotodiodo
```latex
\draw (0,0) to[pD=$D_{ph}$] (2,0);
```
- **Função:** Detector de luz
- **Saída:** Corrente proporcional à luz

### Transistor NPN
```latex
\draw (1,0) node[npn] (Q1) {};
```
- **Três terminais:** Base, Coletor, Emissor
- **Amplificação:** Corrente de base → corrente de coletor
- **Saturação:** VCE ≈ 0.2V

### Transistor PNP
```latex
\draw (1,0) node[pnp] (Q1) {};
```
- **Oposto ao NPN**
- **Mesmos princípios**
- **Uso:** Complementar ao NPN

### MOSFET Canal N (NMOS)
```latex
\draw (1,0) node[nmos] (M1) {};
```
- **Três terminais:** Gate, Drain, Source
- **Chaveamento rápido**
- **Baixa dissipação**

### MOSFET Canal P (PMOS)
```latex
\draw (1,0) node[pmos] (M1) {};
```
- **Complementar ao NMOS**
- **Lógica CMOS**

---

## 4. Amplificadores Operacionais

### Op-Amp Amplificador Inversor
**Arquivo:** `desenhos/opamp_amplificador_inversor.tex`

```latex
\inserirdesenho{opamp_amplificador_inversor}
```

**Características:**
- Ganho: $A_v = -R_f / R_i$
- Sinal invertido
- Uso: Amplificação genérica

### Op-Amp Amplificador Não-Inversor
**Caractérísticas:**
- Ganho: $A_v = 1 + R_f / R_i$
- Sinal não invertido
- Alta impedância de entrada

### Op-Amp Comparador
**Características:**
- Compara duas tensões
- Saída digital (alto/baixo)
- Sem realimentação

---

## 5. Proteção e Controle

### Chave/Interruptor
```latex
\draw (0,0) to[short, *-o] (2,0);
```
- **Função:** Ligar/desligar circuito
- **Variações:** Manual, automática

### Fusível
```latex
\draw (0,0) to[fuse=$F$] (2,0);
```
- **Função:** Proteção contra sobrecorrente
- **Ação:** Interrompe circuito

### Relé
```latex
\draw (1,0) node[coil] (L1) {};
```
- **Função:** Chaveamento eletromagnético
- **Uso:** Controle de alta potência com sinal baixo

### Terra/Ground
```latex
\draw (1,0) node[ground] {};
```
- **Referência de tensão**
- **Potencial 0V**

---

## 6. Transformadores e Bobinas

### Transformador
```latex
\draw (0,0) to[L=$L_1$, core=iron] (0,2);
\draw (2,0) to[L=$L_2$, core=iron] (2,2);
```
- **Dois enrolamentos acoplados**
- **Transferência de energia AC**
- **Razão de transformação: N1/N2**

### Transformador com Núcleo de Ar
```latex
\draw (0,0) to[L=$L_1$] (0,2);
\draw (2,0) to[L=$L_2$] (2,2);
```
- **Acoplamento reduzido**
- **Transformadores de RF (rádio frequência)**

---

## 7. Circuitos Combinados

### Circuito RC (Resistor-Capacitor)
```latex
\begin{CircuitDraw}
  \draw (0,0) to[V=$V$] (0,2.5) to[R=$R$] (2,2.5) to[C=$C$] (2,0) -- (0,0);
\end{CircuitDraw}
```
- **Filtro passa-baixas**
- **Constante de tempo: τ = RC**
- **Uso:** Atraso, amortecimento

### Circuito RL (Resistor-Indutor)
```latex
\begin{CircuitDraw}
  \draw (0,0) to[V=$V$] (0,2.5) to[R=$R$] (2,2.5) to[L=$L$] (2,0) -- (0,0);
\end{CircuitDraw}
```
- **Constante de tempo: τ = L/R**
- **Filtra transitórios**

### Circuito RLC Série
**Arquivo:** `exemplo_circuito_rlc.tex`

```latex
\inserirdesenho{exemplo_circuito_rlc}
```

- **Ressonância:** $f_0 = \frac{1}{2\pi\sqrt{LC}}$
- **Fator de qualidade:** $Q = \frac{\omega_0 L}{R}$
- **Amortecimento:** Crítico, sub-amortecido, sobre-amortecido

### Circuito RLC Paralelo
**Características:**
- Ressonância paralela
- Admitância mínima em ressonância

---

## 8. Retificadores e Conversores

### Retificador de Meia-Onda
```latex
\begin{CircuitDraw}
  \draw (0,0) to[sV=$V_{AC}$] (0,2) to[R=$R$] (2,2);
  \draw (0,0) to[D=$D$] (2,0) -- (2,2);
\end{CircuitDraw}
```
- Converte AC em pulsos unidirecionais (metade do ciclo)
- Eficiência: 40.6%

### Retificador de Onda Completa em Ponte
**Arquivo:** `desenhos/retificador_onda_completa.tex`

```latex
\inserirdesenho{retificador_onda_completa}
```

- 4 diodos em configuração ponte
- Eficiência: 81.2%
- Saída: Ambos os semiciclos

### Retificador com Filtro
```latex
\begin{CircuitDraw}
  % Retificador em ponte...
  \draw (saída) to[C=$C_filter$] (terra);
\end{CircuitDraw}
```
- Suaviza saída CC
- Reduz ripple

---

## 9. Filtros

### Filtro Passa-Baixas RC
```latex
\begin{CircuitDraw}
  \draw (0,1) to[R=$R$] (2,1) to[C=$C$] (2,0);
\end{CircuitDraw}
```
- Frequência de corte: $f_c = \frac{1}{2\pi RC}$
- Atenua altas frequências

### Filtro Passa-Altas RC
```latex
\begin{CircuitDraw}
  \draw (0,1) to[C=$C$] (2,1) to[R=$R$] (2,0);
\end{CircuitDraw}
```
- Bloqueia baixas frequências
- Acopla sinais AC

### Filtro LC
```latex
\begin{CircuitDraw}
  \draw (0,1) to[L=$L$] (2,1) to[C=$C$] (2,0);
\end{CircuitDraw}
```
- Maior atenuação
- Ressonância em: $f_0 = \frac{1}{2\pi\sqrt{LC}}$

### Filtro Ativo com Op-Amp
**Arquivo:** `desenhos/circuito_filtro_ativo.tex`

```latex
\inserirdesenho{circuito_filtro_ativo}
```

- Amplificação + Filtragem
- Ganho > 1

---

## 10. Amplificadores Discretos

### Amplificador Emissor Comum (BJT)
**Arquivo:** `desenhos/amplificador_emissor_comum.tex`

```latex
\inserirdesenho{amplificador_emissor_comum}
```

**Características:**
- Transistor NPN
- Ganho de tensão: $A_v = -R_c || R_L / r_e$
- Ganho de corrente: $\beta$
- Inversão de fase 180°

### Amplificador Fonte Comum (MOSFET)
**Características:**
- Transistor de efeito de campo
- Ganho: $A_v = -g_m(R_d || R_L)$
- Alta impedância de entrada
- JFET ou MOSFET

### Par Darlington
```latex
% Dois transistores BJT em cascata
% Ganho total: β1 × β2
```

### Amplificador em Dreno/Coletor Comum
**Características:**
- Seguidor de tensão
- Ganho ≈ 1
- Buffer de impedância

---

## 📁 Arquivos Disponíveis

### Documentos
- `circuitos_completos.tex` - Catálogo compilável com 60+ circuitos
- `main_exemplo_completo.tex` - Exemplos com todas as características
- `CATALOGO_CIRCUITOS.md` - Este arquivo

### Desenhos Modulados (pasta `desenhos/`)
- `exemplo_tikz_basico.tex` - Diagrama vetorial
- `exemplo_circuito_rlc.tex` - Circuito RLC
- `exemplo_grafico_onda.tex` - Gráfico de ondas
- `amplificador_emissor_comum.tex` - Amplificador BJT
- `retificador_onda_completa.tex` - Retificador em ponte
- `opamp_amplificador_inversor.tex` - Op-Amp inversor
- `circuito_filtro_ativo.tex` - Filtro com Op-Amp

---

## 🎯 Uso Rápido

### Dentro de um documento LaTeX:

**Ambiente direto:**
```latex
\begin{CircuitDraw}[circuit, scale=0.9]
  \draw (0,0) to[V=$V$] (0,2) to[R=$R$] (2,2) to[C=$C$] (2,0) -- (0,0);
\end{CircuitDraw}
```

**Com módulos:**
```latex
\usepackage{forms}
\inserirdesenho[titulo=Meu Circuito, escala=0.8]{amplificador_emissor_comum}
```

**Compilar catálogo completo:**
```bash
pdflatex circuitos_completos.tex
```

---

## 📚 Referência Técnica

### Componentes circuitikz Disponíveis

| Símbolo | Código | Descrição |
|---------|--------|-----------|
| ⚊ | `[R=$R$]` | Resistor |
| ⟲ | `[L=$L$]` | Indutor |
| ∥ | `[C=$C$]` | Capacitor |
| ⊕ | `[D=$D$]` | Diodo |
| ◀ | `[led=$LED$]` | LED |
| ◄ | `[Zd=$Dz$]` | Zener |
| BJT | `node[npn]` | Transistor NPN |
| MOS | `node[nmos]` | MOSFET N |
| OP | `node[op amp]` | Operacional |
| ⟲⟲ | `[L=$L$, core=iron]` | Transformador |
| ═ | `node[ground]` | Terra/Ground |

---

## 🔍 Exemplos por Tema

### Análise de Circuitos
- Circuito RLC série/paralelo
- Ressonância
- Reatância

### Eletrônica de Potência
- Retificadores
- Transformadores
- Proteção

### Eletrônica Analógica
- Amplificadores
- Filtros
- Osciladores

### Eletrônica Digital
- Portas lógicas
- Flip-flops
- Contadores

---

## 💡 Dicas

1. **Escala:** Use `scale=0.8` para circuitos complexos
2. **Rótulos:** `$R_1$` para subscripts, `$R_{load}$` para subscritos
3. **Cores:** Adicione cores com `to[R=$R$, color=red]`
4. **Grupo:** Use `scope` para agrupar circuitos relacionados

---

**Última atualização:** 2026-04-14  
**Total de componentes:** 60+  
**Arquivos de exemplo:** 7
