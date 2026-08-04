# FORMS.STY - Guia de Uso e Referência Completa

## Versão 2.0 - Aprimorado

Este pacote LaTeX fornece um conjunto completo de ferramentas para:
- Fórmulas e cálculos com destaque visual
- Gráficos profissionais (pgfplots)
- Circuitos elétricos (circuitikz)
- Diagramas vetoriais e fasoriais (TikZ)
- Sistema modular de desenhos

---

## 1. INSTALAÇÃO

Adicione ao seu documento LaTeX:
```latex
\usepackage{forms}
```

O arquivo `forms.sty` deve estar no mesmo diretório ou acessível pelo TeXLive.

---

## 2. FÓRMULAS E CÁLCULOS

### 2.1 \formulabox - Caixa de Fórmula Destacada

**Sintaxe:**
```latex
\formulabox[cor][titulo]{fórmula}{descrição}
```

**Exemplo:**
```latex
\formulabox[blue][Lei de Ohm]{$V = I \cdot R$}{
  Onde V é tensão em volts, I é corrente em ampères 
  e R é resistência em ohms.
}
```

**Cores disponíveis:** blue, red, green, purple, orange, black, etc.

### 2.2 \subformulabox - Subfórmula Compacta

**Sintaxe:**
```latex
\subformulabox[cor][titulo]{fórmula}
```

**Exemplo:**
```latex
\subformulabox[purple]{$Z = R + j(X_L - X_C)$}
```

### 2.3 \calcbox - Caixa de Cálculo

**Sintaxe:**
```latex
\calcbox[cor][titulo]{fórmula(s)}{descrição}
```

**Exemplo:**
```latex
\calcbox[green][Impedância]{$|Z| = \sqrt{R^2 + X^2}$}{
  Módulo da impedância em um circuito RLC
}
```

### 2.4 \constbox - Constantes com Valor

**Sintaxe:**
```latex
\constbox[cor]{constante}{valor}
```

**Exemplo:**
```latex
\constbox[red]{$\pi$}{3.14159...}
\constbox[blue]{$e$}{2.71828...}
```

---

## 3. GRÁFICOS COM pgfplots

### 3.1 Ambiente PlotDraw

**Sintaxe:**
```latex
\begin{PlotDraw}[opções pgfplots]
  \addplot[estilo] {função};
  \addlegendentry{legenda}
\end{PlotDraw}
```

**Características:**
- Eixos com setas (preto)
- Sem grid de background
- Ticks visíveis
- Legends posicionáveis

**Exemplo Completo:**
```latex
\begin{PlotDraw}[
  width=10cm, height=6cm,
  xlabel=Tempo (s), ylabel=Amplitude,
  legend pos=north east,
  xtick distance=1, ytick distance=0.5
]
  \addplot[blue, thick, domain=0:2*pi, samples=200] {sin(deg(x))};
  \addlegendentry{$\sin(x)$}
  
  \addplot[red, thick, domain=0:2*pi, samples=200] {cos(deg(x))};
  \addlegendentry{$\cos(x)$}
\end{PlotDraw}
```

---

## 4. CIRCUITOS COM circuitikz

### 4.1 Ambiente CircuitDraw

**Sintaxe:**
```latex
\begin{CircuitDraw}[opções]
  % Componentes: R, L, C, V, I, etc.
\end{CircuitDraw}
```

**Componentes Disponíveis:**
- `to[R=$R_1$]` - Resistor
- `to[L=$L$]` - Indutor
- `to[C=$C$]` - Capacitor
- `to[V=$V$]` - Fonte de tensão
- `to[I=$I$]` - Fonte de corrente

**Exemplo:**
```latex
\begin{CircuitDraw}[circuit, scale=1.0]
  \draw (0,0) to[V=$V(t)$] (0,3);
  \draw (0,3) to[R=$R$] (2,3);
  \draw (2,3) to[L=$L$] (4,3);
  \draw (4,3) to[C=$C$] (6,3);
  \draw (6,3) -- (6,0) -- (0,0);
\end{CircuitDraw}
```

---

## 5. DIAGRAMAS VETORIAIS COM TikZ

### 5.1 Ambiente TikZDraw

**Sintaxe:**
```latex
\begin{TikZDraw}[estilo]
  % Comandos TikZ
\end{TikZDraw}
```

**Estilos Predefinidos:**
- `diagram` - Diagrama genérico
- `main phasor diagram` - Diagrama fasorial com escala padrão
- `compact diagram` - Versão compacta (50% escala)

### 5.2 Elementos Disponíveis

**Vetores:**
```latex
\draw[phasor vector] (0,0) -- (2,1.5) node[above right] {$\mathbf{V}$};
```

**Eixos:**
```latex
\draw[phasor axis] (-1,0) -- (3,0) node[right] {Re};
\draw[phasor axis] (0,-1) -- (0,3) node[above] {Im};
```

**Arcos de ângulo:**
```latex
\draw[angle arc] (1,0) arc (0:45:1);
\node at (0.8, 0.3) {$\phi$};
```

**Exemplo Completo:**
```latex
\begin{TikZDraw}[main phasor diagram]
  % Eixos
  \draw[phasor axis] (-1,0) -- (3,0) node[right] {Re};
  \draw[phasor axis] (0,-1) -- (0,3) node[above] {Im};
  
  % Vetores
  \draw[phasor voltage] (0,0) -- (35:2.5) node[above right] {$\mathbf{V}$};
  \draw[phasor current] (0,0) -- (-20:1.8) node[below right] {$\mathbf{I}$};
  
  % Ângulo
  \draw[angle arc] (0.8,0) arc (0:35:0.8);
  \node[right] at (0.5, 0.2) {$\phi$};
\end{TikZDraw}
```

---

## 6. SISTEMA MODULAR: \inserirdesenho

Para criar uma biblioteca modular de desenhos, use o comando `\inserirdesenho`.

### 6.1 Sintaxe Básica

```latex
\inserirdesenho{nome_arquivo}
```

Carrega automaticamente `desenhos/nome_arquivo.tex`.

### 6.2 Com Opções

```latex
\inserirdesenho[escala=0.8, titulo=Meu Circuito]{exemplo_circuito}
```

**Opções:**
- `escala=N` - Fator de escala (padrão: 1.0)
- `titulo=Texto` - Título acima do desenho
- `rótulo=fig:ref` - Para referências cruzadas com `\ref{}`
- `centralizado=true/false` - Centralização (padrão: true)

### 6.3 Estrutura de Arquivos

**Criar a pasta `desenhos/` com:**

```
desenhos/
├── exemplo_tikz_basico.tex
├── exemplo_circuito_rlc.tex
├── exemplo_grafico_onda.tex
└── meu_circuito_paralelo.tex
```

**Cada arquivo deve conter um único desenho:**

**desenhos/meu_circuito.tex:**
```latex
\begin{tikzpicture}[circuit, scale=0.9]
  \draw (0,0) to[V=$V$] (0,3);
  \draw (0,3) to[R=$R$] (3,3);
  \draw (3,3) -- (3,0) -- (0,0);
\end{tikzpicture}
```

**Uso no documento:**
```latex
\inserirdesenho[escala=0.8, titulo=Circuito Simples]{meu_circuito}
```

### 6.4 Atalhos

```latex
\inserirTikZ[escala]{nome}        % para desenhos TikZ
\inserirCircuito[escala]{nome}    % para circuitos
\inserirGrafico[escala]{nome}     % para gráficos
```

---

## 7. OPERADORES E TRANSFORMADAS

```latex
\Laplace{f(t)}          % Transformada de Laplace
\InvLaplace{F(s)}       % Transformada inversa
\Fourier{f(t)}          % Transformada de Fourier
\Res                    % Operador resíduo
\pv                     % Valor principal
```

**Exemplo:**
```latex
A transformada de Laplace de $e^{-t}$ é $\Laplace{e^{-t}} = \frac{1}{s+1}$
```

---

## 8. AMBIENTES PARA DEMONSTRAÇÕES

### 8.1 Ambiente deducao

```latex
\begin{deducao}[Título]
  Seu texto aqui
\end{deducao}
```

### 8.2 \deducaostep

```latex
\deducaostep[cor]{Título do Passo}{
  Conteúdo do passo
}
```

**Exemplo:**
```latex
\deducaostep[blue]{Aplicar Lei de Ohm}{
  \[ V = I \cdot R \]
}
```

---

## 9. VARIÁVEIS GLOBAIS PERSONALIZÁVEIS

Edite `forms.sty` para customizar:

```latex
% Dimensões
\def\VectorMainLength{2.5}    % Comprimento de vetores principais
\def\ArcRadius{2.0}           % Raio dos arcos

% Escalas
\def\CompactDiagramScale{0.46}     % Escala compacta
\def\MainPhasorScale{0.76}         % Escala fasor principal
\def\RlcCircuitScale{0.72}         % Escala RLC

% Fonte
\newcommand{\DiagramFontSize}{\scriptsize}
```

---

## 10. EXEMPLOS AVANÇADOS

### 10.1 Circuito RLC com Análise Fasorial

```latex
\section*{Análise de Circuito RLC}

\formulabox[red][Impedância Série]{$Z = R + j(\omega L - \frac{1}{\omega C})$}{
  Impedância complexa total do circuito RLC em série
}

\begin{CircuitDraw}[circuit, scale=0.9]
  \draw (0,0) to[V=$\mathbf{V}$] (0,3) 
        to[R=$R$] (2,3) 
        to[L=$L$] (4,3) 
        to[C=$C$] (6,3) 
        -- (6,0) -- (0,0);
\end{CircuitDraw}

\begin{TikZDraw}[main phasor diagram]
  \draw[phasor axis] (-0.5,0) -- (3,0) node[right] {Re};
  \draw[phasor axis] (0,-2) -- (0,2) node[above] {Im};
  
  \draw[phasor voltage] (0,0) -- (30:2.5) node[above right] {$\mathbf{V}$};
  \draw[phasor current] (0,0) -- (30:1.5) node[below right] {$\mathbf{I}$};
  
  \draw[angle arc] (0.8,0) arc (0:30:0.8);
  \node at (0.5, 0.15) {$\phi$};
\end{TikZDraw}
```

---

## 11. DICAS E TRUQUES

1. **Cores:** Use cores nomeadas do xcolor (blue, red, green, etc.) ou RGB: `RGB={255,0,0}`

2. **Escalas:** Links diretos:
   - `\CompactDiagramScale` = 0.46
   - `\MainPhasorScale` = 0.76
   - `\RlcCircuitScale` = 0.72

3. **Múltiplas escalas:** Combine ambientes:
   ```latex
   \begin{center}
     \scalebox{0.7}{\input{desenhos/meu_circuito.tex}}
   \end{center}
   ```

4. **Grid personalizado:** Edite `pgfplotsset` em `forms.sty` para habilitar grid:
   ```latex
   grid=major,  % ao invés de grid=none
   ```

---

## 12. TROUBLESHOOTING

| Problema | Solução |
|----------|---------|
| "Arquivo não encontrado" | Certifique-se de que `desenhos/nome.tex` existe |
| Componentes muito pequenos | Aumente `bipoles/length` em `ctikzset` |
| Gráfico com grid | Verifique se há `grid=major` local; remova ou mude para `grid=none` |
| Labels dos eixos invisíveis | Adicione `xlabel={...}, ylabel={...}` explicitamente |
| Setas não aparecem | Use `axis line style={->, ...}` ou `phasor axis` |

---

## 13. ARQUIVO main_exemplo_completo.tex

Consulte o arquivo **main_exemplo_completo.tex** para ver todos os recursos em ação com exemplos completos e funcionais.

---

**Última atualização:** 2026-04-14  
**Versão:** 2.0
