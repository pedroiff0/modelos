% =============================================================================
% PADRÃO DE DESENHOS - Documentação
% =============================================================================
% 
% Este diretório contém todos os desenhos TikZ, circuitikz, pgfplots e 
% variações que são carregados via comando \inserirdesenho no documento principal.
%
% =============================================================================
% COMO USAR
% =============================================================================
%
% No seu documento .tex, use:
%
%   \inserirdesenho{nome_do_arquivo}
%
% Este comando:
%   1. Procura por "nome_do_arquivo.tex" nesta pasta (desenhos/)
%   2. Se encontrado, compila e exibe o conteúdo
%   3. Se não encontrado, exibe uma mensagem de erro
%
% =============================================================================
% OPÇÕES DO COMANDO
% =============================================================================
%
% Sintaxe: \inserirdesenho[opções]{nome_do_arquivo}
%
% Opções disponíveis:
%   - escala=0.5              Escala o desenho em 50% (padrão: 1.0)
%   - titulo=Meu Diagrama     Adiciona um título acima do desenho
%   - rótulo=fig:meu_diag     Permite referências cruzadas: \ref{fig:meu_diag}
%   - centralizado=false      Desativa centralização (padrão: true)
%   - largura=10cm            Define largura (raramente usado)
%
% Exemplos:
%   \inserirdesenho{exemplo_tikz_basico}
%   \inserirdesenho[escala=0.8, titulo=Diagrama Fasorial]{exemplo_tikz_basico}
%   \inserirdesenho[titulo=Circuito RLC, rótulo=fig:rlc]{exemplo_circuito_rlc}
%   \inserirdesenho[escala=0.5]{exemplo_grafico_onda}
%
% =============================================================================
% ESTRUTURA DE UM ARQUIVO DE DESENHO
% =============================================================================
%
% Cada arquivo DEVE conter APENAS um dos ambientes abaixo:
%
% --- Opção 1: Desenho TikZ Genérico ---
% \begin{tikzpicture}[diagram]
%   \draw (0,0) -- (1,1);
%   % ... seu código TikZ
% \end{tikzpicture}
%
% --- Opção 2: Circuito com circuitikz ---
% \begin{tikzpicture}[circuit]
%   \draw (0,0) to[R=$R_1$] (2,0) to[C=$C$] (4,0);
%   % ... seu código de circuito
% \end{tikzpicture}
%
% --- Opção 3: Gráfico com pgfplots ---
% \begin{tikzpicture}
%   \begin{axis}[width=8cm, height=6cm, grid=major]
%     \addplot {sin(deg(x))};
%   \end{axis}
% \end{tikzpicture}
%
% =============================================================================
% ESTILOS PREDEFINIDOS
% =============================================================================
%
% TikZ oferece estilos já configurados no forms.sty:
%
% [diagram]           - Para diagramas vetoriais genéricos
% [circuit]           - Para circuitos com circuitikz
% [main phasor diagram] - Para diagramas de fasores em escala padronizada
% [phasor vector]     - Para vetores com espessura padrão
% [phasor axis]       - Para eixos com espessura padrão
% [angle arc]         - Para arcos de ângulos
%
% =============================================================================
% DICAS DE BOM FUNCIONAMENTO
% =============================================================================
%
% 1. Nomenclatura: Use nomes descritivos e em minúsculas
%    ✓ exemplo_circuito_rlc.tex
%    ✗ ex.tex, Circuito.tex
%
% 2. Comentários: Adicione comentários no início de cada arquivo
%    % Desenho de um circuito RLC em série
%    % Uso: \inserirdesenho{exemplo_circuito_rlc}
%
% 3. Escalas: Desenhos bem dimensionados economizam opções de escala
%    Use estilos predefinidos que já têm dimensões normalizadas
%
% 4. Consistência: Mantenha um estilo visual consistente
%    Use as mesmas cores, fontes e espessuras de linha
%
% 5. Modularidade: Um arquivo = um desenho
%    (Não misture múltiplos elementos em um mesmo arquivo)
%
% =============================================================================
% VARIÁVEIS GLOBAIS DISPONÍVEIS
% =============================================================================
%
% O forms.sty define várias variáveis para manter consistência:
%
% Dimensões:
%   \VectorMainLength = 2.5cm (comprimento de vetores principais)
%   \VectorSecLength = 1.5cm  (comprimento de vetores secundários)
%   \ArcRadius = 2.0cm        (raio de arcos)
%   \AxisLength = 3.0cm       (comprimento de eixos)
%
% Espessuras:
%   \VectorThickness = ultra thick
%   \AxisThickness = thick
%   \ArcThickness = thick
%
% Fontes:
%   \DiagramFontSize = \scriptsize
%   \smallFontSize
%
% Escalas predefinidas:
%   \CompactDiagramScale = 0.46
%   \MainPhasorScale = 0.76
%   \RlcCircuitScale = 0.72
%
% =============================================================================
% EXEMPLO COMPLETO DE USO
% =============================================================================
%
% Arquivo: desenhos/meu_vetor_complexo.tex
% ─────────────────────────────────────────
% % Representação gráfica de número complexo em fasor
% % Uso: \inserirdesenho[escala=0.8, titulo=Representação Fasorial]{meu_vetor_complexo}
% 
% \begin{tikzpicture}[main phasor diagram]
%   % Eixos
%   \draw[phasor axis] (-1,0) -- (3,0) node[right] {Re};
%   \draw[phasor axis] (0,-1) -- (0,3) node[above] {Im};
%   
%   % Vetor de tensão
%   \draw[phasor voltage] (0,0) -- (40:\VectorMainLength);
%   \node[above right] at (40:\VectorMainLength) {$\mathbf{V}$};
%   
%   % Arco do ângulo
%   \draw[angle arc] (1,0) arc (0:40:1);
%   \node at (1.3, 0.3) {$\phi$};
% \end{tikzpicture}
%
% Arquivo: main.tex
% ─────────────────
% \inserirdesenho[escala=0.8, titulo=Representação Fasorial]{meu_vetor_complexo}
%
% =============================================================================
