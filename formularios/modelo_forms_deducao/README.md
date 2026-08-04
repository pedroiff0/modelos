# 📐 Forms.STY - Pacote LaTeX para Engenharia

Sistema completo de LaTeX para criação de fórmulas, gráficos, circuitos e diagramas vetoriais com organização modular.

## 🚀 Início Rápido

### Instalação
```latex
\usepackage{forms}
```

### Exemplo Mínimo
```latex
\documentclass[10pt]{article}
\usepackage{forms}

\begin{document}

% Fórmula destacada
\formulabox[blue][Lei de Ohm]{$V = I \cdot R$}{
  Relação fundamental entre tensão, corrente e resistência
}

% Circuito
\begin{CircuitDraw}
  \draw (0,0) to[V=$V$] (0,2) to[R=$R$] (2,2) -- (2,0) -- (0,0);
\end{CircuitDraw}

% Gráfico
\begin{PlotDraw}[xlabel=x, ylabel=y]
  \addplot[blue, domain=0:2*pi]{sin(deg(x))};
\end{PlotDraw}

\end{document}
```

## 📁 Estrutura

```
projeto/
├── forms.sty                    ← Pacote principal
├── main.tex                     ← Seu documento
├── main_exemplo_completo.tex    ← Exemplos completos
├── GUIA_COMPLETO.md             ← Documentação
├── CHANGELOG.md                 ← Histórico de versões
└── desenhos/                    ← Pasta para desenhos modulados
    ├── circuito_rlc.tex
    ├── grafico_seno.tex
    └── diagrama_fasorial.tex
```

## 🎯 Recursos Principais

### 1️⃣ Fórmulas e Cálculos
- `\formulabox[cor][titulo]{fórmula}{descrição}` - Caixa destacada
- `\subformulabox[cor]{fórmula}` - Subfórmula compacta
- `\calcbox[cor]{fórmula}{descrição}` - Cálculo com destaque

### 2️⃣ Gráficos (pgfplots)
```latex
\begin{PlotDraw}[xlabel=x, ylabel=y]
  \addplot[blue]{x^2};
\end{PlotDraw}
```
- Eixos com setas
- Sem grid de background
- Ticks visíveis
- Configuração global otimizada

### 3️⃣ Circuitos (circuitikz)
```latex
\begin{CircuitDraw}[scale=0.9]
  \draw (0,0) to[R=$R$] (2,0) to[L=$L$] (4,0);
\end{CircuitDraw}
```
- Componentes aumentados (50%)
- Nomenclatura clara (R, L, C, V, I)
- Escalas predefinidas

### 4️⃣ Diagramas TikZ
```latex
\begin{TikZDraw}[main phasor diagram]
  \draw[phasor voltage] (0,0) -- (45:2.5) node {$\mathbf{V}$};
\end{TikZDraw}
```
- Estilos predefinidos
- Vetores, eixos e arcos
- Dimensões normalizadas

### 5️⃣ Desenhos Modulados
```latex
\inserirdesenho[escala=0.8, titulo=Circuito]{exemplo_rlc}
```
- Carrega arquivos de `desenhos/*.tex`
- Detecta erros automaticamente
- Suporta referências cruzadas

## 📚 Documentação

| Arquivo | Descrição |
|---------|-----------|
| [GUIA_COMPLETO.md](GUIA_COMPLETO.md) | Referência de 13 seções com exemplos |
| [CHANGELOG.md](CHANGELOG.md) | Histórico de versões e melhorias |
| [main_exemplo_completo.tex](main_exemplo_completo.tex) | Exemplo funcional com 9 seções |
| [desenhos/README.txt](desenhos/README.txt) | Guia para criar desenhos modulados |

## 🔧 Customização

### Alterar tamanho de componentes
```latex
% No arquivo forms.sty, linha ~28:
\ctikzset{
  bipoles/length=1.5cm,  % ← aumentar aqui
}
```

### Alterar cores de eixos
```latex
% No arquivo forms.sty, linha ~390:
axis line style={->, line width=1.5pt, color=red}  % ← mudar cor
```

### Adicionar grid aos gráficos
```latex
% Em um ambiente PlotDraw específico:
\begin{PlotDraw}[grid=major]
  ...
\end{PlotDraw}
```

## 💡 Exemplos

### Exemplo 1: Análise RLC
```latex
\formulabox[red]{$Z = R + j(\omega L - \frac{1}{\omega C})$}{
  Impedância complexa
}

\begin{CircuitDraw}[scale=0.85]
  \draw (0,0) to[V=$V$] (0,3) 
        to[R=$R$] (2,3) 
        to[L=$L$] (4,3) 
        to[C=$C$] (6,3) 
        -- (6,0) -- (0,0);
\end{CircuitDraw}
```

### Exemplo 2: Gráfico Comparativo
```latex
\begin{PlotDraw}[width=10cm, height=6cm, 
                  xlabel=t(s), ylabel=Amplitude,
                  legend pos=north east]
  \addplot[blue]{sin(deg(x))};
  \addlegendentry{$\sin(x)$}
  \addplot[red]{cos(deg(x))};
  \addlegendentry{$\cos(x)$}
\end{PlotDraw}
```

### Exemplo 3: Diagrama Fasorial
```latex
\begin{TikZDraw}[main phasor diagram]
  \draw[phasor axis] (-1,0) -- (3,0) node[right] {Re};
  \draw[phasor axis] (0,-1) -- (0,3) node[above] {Im};
  
  \draw[phasor voltage] (0,0) -- (35:2.5) node[above right] {$\mathbf{V}$};
  \draw[angle arc] (0.8,0) arc (0:35:0.8) node {$\phi$};
\end{TikZDraw}
```

## 🎨 Cores Predefinidas

- `blue` - Padrão azul
- `red` - Padrão vermelho
- `green` - Padrão verde
- `purple` - Padrão roxo
- `orange` - Padrão laranja
- `black` - Padrão preto

+ Todas as cores nomeadas do xcolor

## ⚡ Macros Úteis

```latex
% Transformadas
\Laplace{f(t)}          % Transformada de Laplace
\InvLaplace{F(s)}       % Transformada inversa
\Fourier{f(t)}          % Transformada de Fourier

% Operadores
\Res                    % Resíduo
\pv                     % Valor principal

% Função seno em português
\sin(x)  →  sen(x)      % Automático!
```

## 🐛 Troubleshooting

| Erro | Solução |
|------|---------|
| "Arquivo não encontrado" | Verifique se `desenhos/nome.tex` existe |
| Componentes muito pequenos | Aumente `bipoles/length` em `forms.sty` |
| Grid aparecendo | Remova `grid=major` e use `grid=none` |
| Labels invisíveis | Adicione `xlabel={...}, ylabel={...}` |
| Setas não aparecem | Use `axis line style={->, ...}` |

## 📖 Versão Atual

**v2.0** - April 2026

✅ Backward-compatible  
✅ Production-ready  
✅ Thoroughly documented  
✅ Modular design

## 📝 Para Começar

1. Copie `forms.sty` para seu projeto
2. Leia [GUIA_COMPLETO.md](GUIA_COMPLETO.md)
3. Abra e estude [main_exemplo_completo.tex](main_exemplo_completo.tex)
4. Crie suas fórmulas, gráficos e circuitos!

---

**Feito com ❤️ para engenheiros e cientistas**
