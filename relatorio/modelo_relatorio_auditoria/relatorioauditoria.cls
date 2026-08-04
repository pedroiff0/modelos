% =============================================================================
% relatorioauditoria.cls — Classe de relatório técnico corporativo
% -----------------------------------------------------------------------------
% Mesma arquitetura da classe usada no relatório do Laboratório 3
% (sustentalab.cls): faixa hexagonal no topo de todas as páginas, capa com
% marca, rodapé institucional, seções numeradas em três níveis, ficha de
% identificação, folha de assinaturas e contracapa.
%
% Identidade visual: EcoVértice Engenharia e Auditoria (azul-petróleo/verde).
%
% Opções:
%   entrega   — modo final: oculta as notas editoriais (\nota) e remove o
%               destaque dos dados a confirmar (\dado).
%   rascunho  — (padrão) mostra notas e destaques.
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{relatorioauditoria}[2026/08/04 v1.0 Relatorio tecnico - EcoVertice]

\newif\ifra@entrega \ra@entregafalse
\DeclareOption{entrega}{\ra@entregatrue}
\DeclareOption{rascunho}{\ra@entregafalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[12pt,a4paper,oneside]{article}

% --- Codificação e idioma ----------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[brazil]{babel}
\RequirePackage[scaled=0.94]{helvet}
\renewcommand{\familydefault}{\sfdefault}
\RequirePackage{microtype}

% --- Pacotes de layout -------------------------------------------------------
\RequirePackage[a4paper,top=4.9cm,bottom=2.6cm,left=2.8cm,right=2.4cm,
                footskip=1.3cm]{geometry}
\RequirePackage{amsmath}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\usetikzlibrary{calc}
\RequirePackage{eso-pic}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{setspace}
\RequirePackage{ragged2e}
\RequirePackage{graphicx}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{longtable}
\RequirePackage{multirow}
\RequirePackage{colortbl}
\RequirePackage{adjustbox}
\RequirePackage{float}
\RequirePackage{caption}
\RequirePackage{enumitem}
\RequirePackage{needspace}
\RequirePackage{lastpage}
\RequirePackage{indentfirst}   % recuo também no 1º parágrafo de cada seção
\RequirePackage[hidelinks,breaklinks=true]{hyperref}
\RequirePackage{xurl}

% =============================================================================
% PALETA — azul-petróleo / verde (extraída da logomarca)
% =============================================================================
\definecolor{azulescuro}{HTML}{102A45}
\definecolor{azulinst}{HTML}{1B3A5F}
\definecolor{azulmedio}{HTML}{2F5C8A}
\definecolor{azulpalido}{HTML}{E8EEF5}
\definecolor{verdeinst}{HTML}{228B54}
\definecolor{verdeclaro}{HTML}{8FCBA5}
\definecolor{verdepalido}{HTML}{E4F1E9}
\definecolor{grafite}{HTML}{33383D}
\definecolor{grafiteclaro}{HTML}{6E7780}
\definecolor{grafitepalido}{HTML}{E7E9EA}
\definecolor{creme}{HTML}{F7F9FB}
\definecolor{alerta}{HTML}{B3541E}
\definecolor{riscoalto}{HTML}{B02418}
\definecolor{riscomedio}{HTML}{B87A0A}
\definecolor{riscobaixo}{HTML}{2E7D46}

% =============================================================================
% FAIXA HEXAGONAL DO TOPO
% =============================================================================
\newlength{\raBandaAltura}\setlength{\raBandaAltura}{3.6cm}
\newsavebox{\ra@banda}

% Caixa desenhada uma única vez e reaproveitada em todas as páginas.
\newcommand{\ra@montabanda}{%
  \savebox{\ra@banda}{%
    \begin{tikzpicture}[x=1cm,y=1cm,line join=round]
      \pgfmathsetmacro{\raL}{21.0}%            largura da página em cm
      \pgfmathsetmacro{\raH}{\the\raBandaAltura/1cm}%
      \pgfmathsetmacro{\raR}{0.86}%            circunraio do hexágono
      \useasboundingbox (0,0) rectangle (\raL,\raH);
      \begin{scope}
        \clip (0,0) rectangle (\raL,\raH);
        \fill[creme] (0,0) rectangle (\raL,\raH);
        \foreach \i in {0,...,18}{%
          \foreach \j in {0,...,4}{%
            \pgfmathsetmacro{\cx}{1.5*\raR*\i}%
            \pgfmathsetmacro{\cy}{1.7320508*\raR*\j
                                  + ifthenelse(mod(\i,2)==0,0,0.8660254*\raR)}%
            \pgfmathsetmacro{\op}{max(0.10,min(1.0,(\cy+0.55)/\raH))}%
            \pgfmathsetmacro{\esp}{0.35+0.55*\op}%
            \pgfmathsetmacro{\opf}{0.50*\op}%
            \pgfmathtruncatemacro{\raTom}{mod(\i+\j,3)}%
            \pgfmathtruncatemacro{\raPreenche}{mod(\i+2*\j,7)}%
            \ifcase\raTom
              \def\raCor{azulinst}%
            \or
              \def\raCor{verdeinst}%
            \else
              \def\raCor{azulmedio}%
            \fi
            \ifnum\raPreenche=0\relax
              \fill[verdeclaro, opacity=\opf]
                ({\cx+\raR},{\cy})
                -- ({\cx+0.5*\raR},{\cy+0.8660254*\raR})
                -- ({\cx-0.5*\raR},{\cy+0.8660254*\raR})
                -- ({\cx-\raR},{\cy})
                -- ({\cx-0.5*\raR},{\cy-0.8660254*\raR})
                -- ({\cx+0.5*\raR},{\cy-0.8660254*\raR})
                -- cycle;
            \fi
            \draw[\raCor, opacity=\op, line width=\esp pt]
              ({\cx+\raR},{\cy})
              -- ({\cx+0.5*\raR},{\cy+0.8660254*\raR})
              -- ({\cx-0.5*\raR},{\cy+0.8660254*\raR})
              -- ({\cx-\raR},{\cy})
              -- ({\cx-0.5*\raR},{\cy-0.8660254*\raR})
              -- ({\cx+0.5*\raR},{\cy-0.8660254*\raR})
              -- cycle;
          }%
        }%
      \end{scope}
      % Fio de assinatura sob a faixa.
      \draw[azulinst, line width=0.9pt] (0,0.05) -- (\raL,0.05);
      \draw[verdeinst, line width=0.4pt] (0,0.0) -- (\raL,0.0);
    \end{tikzpicture}%
  }%
}
\AtBeginDocument{\ra@montabanda}

\newcommand{\ra@aplicabanda}{%
  \AddToShipoutPictureBG{%
    \AtPageUpperLeft{\raisebox{-\raBandaAltura}{\usebox{\ra@banda}}}%
  }%
}
\ra@aplicabanda

% =============================================================================
% CABEÇALHO / RODAPÉ
% =============================================================================
\fancypagestyle{ra@padrao}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
  \fancyfoot[L]{\footnotesize\itshape\color{azulinst}\raEmpresaFantasia}%
  \fancyfoot[C]{\footnotesize\color{grafiteclaro}\thepage\,/\,\pageref{LastPage}}%
  \fancyfoot[R]{\footnotesize\itshape\color{azulinst}\raEmpresaEmail}%
}
\fancypagestyle{ra@limpa}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
% "plain" é acionado automaticamente pelo sumário e por \section*; mantê-lo
% igual ao estilo padrão evita páginas sem a assinatura de rodapé.
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
  \fancyfoot[L]{\footnotesize\itshape\color{azulinst}\raEmpresaFantasia}%
  \fancyfoot[C]{\footnotesize\color{grafiteclaro}\thepage\,/\,\pageref{LastPage}}%
  \fancyfoot[R]{\footnotesize\itshape\color{azulinst}\raEmpresaEmail}%
}
\pagestyle{ra@padrao}

% =============================================================================
% CORPO DE TEXTO
% -----------------------------------------------------------------------------
% Este bloco é o que evita o aspecto de "texto colado de PDF": justificação
% com folga controlada, entrelinha 1,5, respiro entre parágrafos e microtype
% para ajuste ótico das margens.
% =============================================================================
\onehalfspacing
\setlength{\parindent}{1.25cm}
\setlength{\parskip}{0.35\baselineskip}
\justifying
% Folga tipográfica: evita rios de espaço e hifenização excessiva em colunas
% estreitas (listas e células de tabela) sem recorrer a \sloppy global.
\tolerance=1200
\hyphenpenalty=200
\setlength{\emergencystretch}{2.5em}
\clubpenalty=8000
\widowpenalty=8000
\displaywidowpenalty=8000
\setlist[itemize]{leftmargin=1.9cm,itemsep=0.25em,topsep=0.4em,
                  label=\textcolor{verdeinst}{\textbullet}}
\setlist[enumerate]{leftmargin=1.9cm,itemsep=0.25em,topsep=0.4em}
\setlist[description]{leftmargin=1.9cm,itemsep=0.25em,topsep=0.4em}

% --- Títulos de seção --------------------------------------------------------
\titleformat{\section}{\normalsize\bfseries\color{azulinst}}{\thesection}{0.6em}{\MakeUppercase}
\titlespacing*{\section}{0pt}{1.6\baselineskip}{0.7\baselineskip}

\titleformat{\subsection}{\normalsize\bfseries\color{grafite}}{\thesubsection}{0.6em}{}
\titlespacing*{\subsection}{0.7cm}{1.1\baselineskip}{0.45\baselineskip}

\titleformat{\subsubsection}{\normalsize\bfseries\color{verdeinst}}{\thesubsubsection}{0.6em}{}
\titlespacing*{\subsubsection}{1.25cm}{0.9\baselineskip}{0.35\baselineskip}

\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}

% --- Sumário -----------------------------------------------------------------
\renewcommand{\contentsname}{Sumário}
\renewcommand{\cfttoctitlefont}{\hfill\normalsize\bfseries\color{azulinst}\MakeUppercase}
\renewcommand{\cftaftertoctitle}{\hfill}
\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftaftertoctitleskip}{1.2\baselineskip}
\renewcommand{\cftsecfont}{\bfseries}
\renewcommand{\cftsecpagefont}{\bfseries}
\renewcommand{\cftsecleader}{\bfseries\cftdotfill{\cftdotsep}}
\renewcommand{\cftsecdotsep}{\cftdotsep}
\setlength{\cftbeforesecskip}{0.35em}
\setlength{\cftsecindent}{0pt}
\setlength{\cftsubsecindent}{0.7cm}
\setlength{\cftsubsubsecindent}{1.45cm}
% Entradas de primeiro nível em caixa alta, como os títulos de seção.
\let\ra@lsection\l@section
\renewcommand{\l@section}[2]{\ra@lsection{\MakeUppercase{#1}}{#2}}
\setlength{\cftsecnumwidth}{1.6em}
\setlength{\cftsubsecnumwidth}{2.4em}
\setlength{\cftsubsubsecnumwidth}{3.1em}

% =============================================================================
% LEGENDAS, TABELAS, QUADROS E FIGURAS
% =============================================================================
% CONVENÇÃO DO MODELO: a legenda vem SEMPRE ACIMA do elemento e a fonte SEMPRE
% ABAIXO — para figuras, tabelas, quadros e qualquer outro flutuante. Vale
% também para ambientes novos: basta emitir \caption antes do conteúdo e
% \raFonte depois.
\DeclareCaptionLabelSeparator{ratraco}{ -- }
\captionsetup{labelsep=ratraco,font={small},labelfont={bf,color=azulinst},
              justification=centering,skip=0.4em,position=above}
\captionsetup[table]{position=above}
\captionsetup[figure]{position=above}

\newcommand{\raFonte}[1]{%
  \par\vspace{0.25em}%
  {\centering\footnotesize\color{grafiteclaro}Fonte: #1\par}%
  \vspace{0.4em}%
}
\newcommand{\fontepadrao}{Elaborado pela equipe de auditoria (\raAnoRelatorio).}

% Cabeçalho de tabela padronizado. O \textcolor (que faz \leavevmode) evita a
% linha em branco que um \color solto abriria no início de uma célula p{}.
\newcommand{\racab}[1]{\cellcolor{azulinst}\textcolor{white}{\bfseries #1}}
\newcommand{\rasub}[1]{\cellcolor{azulpalido}\textbf{#1}}
\newcolumntype{C}[1]{>{\centering\arraybackslash}p{#1}}
\newcolumntype{L}[1]{>{\raggedright\arraybackslash}p{#1}}
\newcolumntype{R}[1]{>{\raggedleft\arraybackslash}p{#1}}
\renewcommand{\arraystretch}{1.25}
\setlength{\tabcolsep}{5pt}

% \inserirtabela{legenda}{rotulo}{conteudo}{fonte}
\newcommand{\inserirtabela}[4]{%
  \begin{table}[H]
    \centering
    \caption{#1}\label{tab:#2}
    \setstretch{1.12}\small
    \begin{adjustbox}{max width=\textwidth}#3\end{adjustbox}
    \raFonte{#4}
  \end{table}%
}

% \inserirquadro{legenda}{rotulo}{conteudo}{fonte}  (quadro = conteúdo textual)
\newcounter{quadro}
\renewcommand{\thequadro}{\arabic{quadro}}
\newcommand{\inserirquadro}[4]{%
  \begin{table}[H]
    \refstepcounter{quadro}%
    \centering
    {\small\bfseries\color{azulinst}Quadro \thequadro\ -- }{\small #1}%
    \label{qua:#2}%
    \par\vspace{0.4em}%
    \addcontentsline{loq}{quadro}{\protect\numberline{\thequadro}#1}%
    \setstretch{1.12}\small
    \begin{adjustbox}{max width=\textwidth}#3\end{adjustbox}
    \raFonte{#4}
  \end{table}%
}

% \quadrolongo{legenda}{rotulo} — cabeçalho de quadro para usar imediatamente
% antes de um longtable (quadros que podem quebrar entre páginas).
\newcommand{\quadrolongo}[2]{%
  \refstepcounter{quadro}%
  \begin{center}%
    {\small\bfseries\color{azulinst}Quadro \thequadro\ -- }{\small #1}%
  \end{center}%
  \label{qua:#2}%
  \addcontentsline{loq}{quadro}{\protect\numberline{\thequadro}#1}%
  \vspace{-0.3em}%
}

% \inserirfigura[largura]{arquivo}{legenda}{fonte}{rotulo}
% Legenda acima da imagem, fonte abaixo.
% Se o arquivo ainda não existe, imprime uma moldura indicando a foto pendente.
\newcommand{\inserirfigura}[5][0.82\textwidth]{%
  \begin{figure}[H]
    \centering
    \caption{#3}\label{fig:#5}
    \IfFileExists{figuras/#2}{\includegraphics[width=#1]{figuras/#2}}%
      {\raPlaceholderFoto{#1}{#2}}%
    \raFonte{#4}
  \end{figure}%
}

\newcommand{\raPlaceholderFoto}[2]{%
  \begin{tikzpicture}
    \node[draw=verdeclaro, line width=1pt, dashed, fill=creme,
          minimum width=\dimexpr#1\relax,
          minimum height=\dimexpr#1*62/100\relax,
          align=center, text=grafiteclaro, font=\small]
      {\textbf{[FOTOGRAFIA PENDENTE]}\\[0.3em]
       Inserir o arquivo \texttt{figuras/#2}\\
       registrado na visita técnica.};
  \end{tikzpicture}%
}

% =============================================================================
% NÃO CONFORMIDADES
% -----------------------------------------------------------------------------
% \naoconformidade{codigo}{titulo}{grau}{referência normativa}{prazo}
% Abre uma subseção com cabeçalho colorido conforme o grau de risco, de modo
% que a classificação exibida no corpo do texto e a do quadro-resumo sejam
% geradas a partir da mesma fonte.
% =============================================================================
% \selorisco{ALTO|MEDIO|BAIXO} — a chave é ASCII para que a comparação \ifx
% não dependa da expansão de caracteres acentuados; o rótulo impresso é
% acentuado normalmente.
% Usa \textcolor (que faz \leavevmode) e não \color: um \color solto no início
% de uma célula p{} abriria uma linha em branco antes do rótulo.
\newcommand{\selorisco}[1]{%
  \begingroup
  \def\ra@g{#1}%
  \def\ra@gA{ALTO}\def\ra@gM{MEDIO}%
  \ifx\ra@g\ra@gA
    \textcolor{riscoalto}{\bfseries ALTO}%
  \else\ifx\ra@g\ra@gM
    \textcolor{riscomedio}{\bfseries MÉDIO}%
  \else
    \textcolor{riscobaixo}{\bfseries BAIXO}%
  \fi\fi
  \endgroup}

\newcommand{\naoconformidade}[5]{%
  \needspace{5\baselineskip}%
  \subsection{#1 --- #2}%
  \label{sec:#1}%
  \nopagebreak
  \par\vspace{-0.2em}%
  \noindent\begin{tikzpicture}
    \node[inner sep=0pt]{%
      \begin{minipage}{\textwidth}
        \setstretch{1.05}\footnotesize
        \setlength{\parskip}{0pt}%
        \colorbox{azulpalido}{%
          \begin{minipage}{\dimexpr\textwidth-2\fboxsep\relax}
            \vspace{0.25em}
            \begin{tabular}{@{}L{3.3cm}@{}L{\dimexpr\textwidth-3.9cm\relax}@{}}
              \textbf{Grau de risco:} & \selorisco{#3} \\
              \textbf{Referência:}    & #4 \\
              \textbf{Prazo:}         & #5 \\
            \end{tabular}
            \vspace{0.25em}
          \end{minipage}}%
      \end{minipage}};
  \end{tikzpicture}
  \par\vspace{0.6em}%
}

% Bloco de ação corretiva ao final de cada não conformidade.
\newcommand{\acaocorretiva}[1]{%
  \par\vspace{0.2em}%
  \noindent\textcolor{verdeinst}{\rule{2.2cm}{1.2pt}}\par
  \noindent{\bfseries Ação corretiva recomendada:} #1\par
  \vspace{0.3em}%
}

% =============================================================================
% ATALHOS DE TEXTO
% =============================================================================
\newcommand{\abnt}[1]{ABNT NBR #1}          % \abnt{ISO 19011} -> ABNT NBR ISO 19011
\newcommand{\nr}[1]{NR-#1}                  % \nr{17}          -> NR-17
\newcommand{\obj}{\raObjeto}
\newcommand{\objcurto}{\raObjetoCurto}
% Instituição por extenso na forma "SIGLA Campus Nome".
\newcommand{\inst}{\raInstituicaoSigla\ \textit{Campus} \raCampus}

% =============================================================================
% MARCADORES DE PREENCHIMENTO
% =============================================================================
% \dado{valor}  — valor que ainda precisa ser confirmado em campo.
% \nota{texto}  — recado interno da equipe; some no modo "entrega".
% O destaque é textual (e não uma caixa) para que valores longos quebrem
% normalmente dentro de células estreitas de tabela.
%
% ATENÇÃO: a cor é aplicada por meio de \ra@destaque, e não de um
% \textcolor{alerta}{...} escrito diretamente aqui. Motivo: campos como
% \raTituloRelatorio passam por \MakeUppercase na capa, e o \MakeUppercase
% eleva a caixa dos ARGUMENTOS dos comandos — transformaria "alerta" em
% "ALERTA" e quebraria a compilação com "Undefined color". Nomes de comando não
% sofrem esse efeito, então o nome da cor fica escondido dentro de \ra@destaque.
\newcommand{\ra@destaque}{\color{alerta}}
\ifra@entrega
  \DeclareRobustCommand{\dado}[1]{#1}
  \DeclareRobustCommand{\nota}[1]{}
\else
  \DeclareRobustCommand{\dado}[1]{{\ra@destaque\bfseries #1}}
  \DeclareRobustCommand{\nota}[1]{{\ra@destaque\small\itshape[nota da equipe: #1]}}
\fi

% =============================================================================
% ELEMENTOS ESTRUTURAIS: CAPA, FICHA, ASSINATURAS, CONTRACAPA
% =============================================================================
\newcommand{\raLinhaAssinatura}[2]{%
  \begin{minipage}[t]{0.45\textwidth}
    \centering
    \vspace{2.2cm}
    \rule{0.9\linewidth}{0.6pt}\par
    \smallskip
    {\small #1\par}
    {\footnotesize\color{grafiteclaro}#2\par}
  \end{minipage}%
}

% --- Filete decorativo hexagonal (separador da capa) -------------------------
\newcommand{\raFilete}[1][0.55\textwidth]{%
  \begin{tikzpicture}[x=1mm,y=1mm,line join=round]
    \pgfmathsetmacro{\rar}{1.5}
    \draw[verdeinst,line width=0.7pt] (-32,0) -- (-6,0);
    \draw[verdeinst,line width=0.7pt] (6,0) -- (32,0);
    \foreach \k/\c in {-3/azulinst,0/verdeinst,3/azulinst}{
      \draw[\c,line width=0.7pt]
        ({\k+\rar},0) -- ({\k+0.5*\rar},{0.866*\rar}) -- ({\k-0.5*\rar},{0.866*\rar})
        -- ({\k-\rar},0) -- ({\k-0.5*\rar},{-0.866*\rar}) -- ({\k+0.5*\rar},{-0.866*\rar})
        -- cycle;}
  \end{tikzpicture}%
}

% --- Cartão de dados da empresa (capa) ---------------------------------------
% Bloco em destaque que dá à capa o peso institucional pedido: identifica a
% empresa emitente antes de qualquer informação sobre o objeto auditado.
\newcommand{\raCartaoEmpresa}{%
  \begingroup
  \setlength{\parskip}{0pt}%
  \setstretch{1.25}%
  \noindent\colorbox{azulpalido}{%
    \begin{minipage}{\dimexpr\textwidth-2\fboxsep\relax}
      \vspace{0.55em}
      \centering\footnotesize\color{grafite}
      CNPJ \raEmpresaCNPJ\ \quad\textbullet\quad Registro \raEmpresaCREA\par
      \raEmpresaEndereco\par
      \raEmpresaTelefone\ \quad\textbullet\quad \raEmpresaEmail\
      \quad\textbullet\quad \raEmpresaSite\par
      \vspace{0.55em}
    \end{minipage}}\par
  \endgroup
}

% --- Painel do documento auditado (capa) -------------------------------------
\newcommand{\raPainelDocumento}{%
  \begingroup
  \setlength{\parskip}{0pt}%
  \setstretch{1.2}%
  \noindent\begin{tikzpicture}
    \node[draw=azulinst, line width=0.9pt, inner sep=0pt]{%
      \begin{minipage}{\dimexpr\textwidth-2\fboxsep\relax}
        \vspace{0.9em}
        \centering
        {\footnotesize\color{grafiteclaro}\MakeUppercase{Relatório técnico
          \raCodigoRelatorio\ \textbullet\ \raVersaoRelatorio}\par}
        \vspace{0.5em}
        {\bfseries\large\color{azulinst}\MakeUppercase{\raTituloRelatorio}\par}
        \vspace{0.6em}
        {\bfseries\MakeUppercase{\raInstituicao}\par}
        {\bfseries\textit{\MakeUppercase{Campus}} \MakeUppercase{\raCampus}\par}
        \vspace{0.9em}
      \end{minipage}};
  \end{tikzpicture}\par
  \endgroup
}

% --- Capa --------------------------------------------------------------------
\newcommand{\capa}{%
  \thispagestyle{ra@limpa}%
  \begin{center}
    \setstretch{1.12}
    \setlength{\parskip}{0pt}
    \vspace*{0.1cm}

    % ---- Bloco da empresa (emitente) ----
    {\raLogoCompleta[8.2cm]\par}
    \vspace{0.5cm}
    {\large\bfseries\color{azulinst}\raEmpresaNome\par}
    \smallskip
    {\footnotesize\color{grafiteclaro}\MakeUppercase{\raEmpresaSlogan}\par}
    \vspace{0.45cm}
    \raCartaoEmpresa
    \vspace{0.5cm}
    {\raFilete\par}
    \vspace{0.6cm}

    % ---- Bloco do documento auditado ----
    \raPainelDocumento
    \vspace{0.7cm}

    % ---- Equipe técnica ----
    \noindent\begin{minipage}{\textwidth}
      \begin{flushleft}
        {\footnotesize\bfseries\color{azulinst}RESPONSÁVEIS TÉCNICOS\par}
        \vspace{0.15em}
        \textcolor{verdeinst}{\rule{2.4cm}{1.1pt}}\par
        \vspace{0.35em}
        \setstretch{1.05}\footnotesize
        \renewcommand{\auditor}[4]{{\bfseries ##1} \textbf{---} ##3\par
                                   {\color{grafiteclaro}##2}\par\smallskip}%
        \raEquipe
      \end{flushleft}
    \end{minipage}
    \vfill
    {\bfseries \raCampus\ -- \raEstadoSigla\par}
    {\bfseries \raDataRelatorio\par}
    \vspace{0.2cm}
  \end{center}
  \clearpage
}

% --- Ficha de identificação do relatório -------------------------------------
\newcommand{\fichaidentificacao}{%
  \thispagestyle{ra@padrao}%
  \section*{Ficha de identificação do relatório}
  \addcontentsline{toc}{section}{Ficha de identificação do relatório}
  \begingroup
  \setstretch{1.15}\small
  \setlength{\parskip}{0pt}%
  \noindent\begin{tabular}{@{}L{4.6cm}L{\dimexpr\textwidth-5.2cm\relax}@{}}
    \toprule
    \rasub{Documento}            & \raTituloRelatorio\ \\
    \rasub{Código / versão}      & \raCodigoRelatorio\ / \raVersaoRelatorio\ \\
    \rasub{Emitente}             & \raEmpresaNome\ --- CNPJ \raEmpresaCNPJ\ \\
    \rasub{Registro profissional}& \raEmpresaCREA\ \\
    \rasub{Auditor-líder}        & \raAuditorLider\ --- \raAuditorLiderCREA\ \\
    \rasub{Solicitante}          & \raSolicitante\ \\
    \rasub{Objeto auditado}      & \raObjeto\ --- \raInstituicao\
                                   \textit{Campus} \raCampus\ \\
    \rasub{Responsável pelo objeto} & \raResponsavelLab\ \\
    \rasub{Visitas técnicas}     & \raVisitaUm\ e \raVisitaDois\ \\
    \rasub{Data de emissão}      & \raDataRelatorio\ \\
    \rasub{Natureza}             & Auditoria técnica de conformidade,
                                   com verificação documental e inspeção
                                   visual \textit{in loco} \\
    \rasub{Normas de referência} & \raNormasReferencia\ \\
    \bottomrule
  \end{tabular}\par
  \endgroup
  \vspace{1.0em}
  \noindent\colorbox{verdepalido}{%
    \begin{minipage}{\dimexpr\textwidth-2\fboxsep\relax}
      \vspace{0.4em}
      \footnotesize\color{grafite}
      \textbf{Alcance e limitações.} As conclusões deste relatório referem-se
      exclusivamente às condições observadas no objeto auditado nas datas das
      visitas técnicas e às informações disponibilizadas pela instituição até a
      data de emissão. As verificações foram conduzidas por inspeção visual e
      entrevista, sem ensaios instrumentais, salvo indicação expressa em
      contrário no corpo do texto. As limitações de escopo estão consolidadas na
      seção~\ref{sec:limitacoes}.
      \vspace{0.4em}
    \end{minipage}}
  \clearpage
}

% --- Folha de assinaturas ----------------------------------------------------
\newcommand{\folhaassinaturas}{%
  \clearpage
  \section*{Observações finais}
  \addcontentsline{toc}{section}{Observações finais}
  \vspace{0.3cm}
  \noindent\fbox{%
    \begin{minipage}[t][6.0cm][t]{\dimexpr\textwidth-2\fboxsep-2\fboxrule\relax}
      \vspace{0.2cm}
      \footnotesize\color{grafiteclaro}
      Espaço reservado a ressalvas, esclarecimentos ou manifestações do
      responsável pelo laboratório e da administração da instituição.
    \end{minipage}}
  \vspace{1.2cm}

  \noindent
  \raLinhaAssinatura{\raAuditorLider}{Auditor-líder -- \raEmpresaFantasia\\ \raAuditorLiderCREA}%
  \hfill
  \raLinhaAssinatura{\raResponsavelLab}{Responsável pelo \raObjetoCurto}%

  \vspace{1.0cm}
  \begin{center}
    {\footnotesize\color{grafiteclaro}
      \raCampus\ -- \raEstadoSigla, \raDataRelatorio.\par}
  \end{center}
}

% --- Contracapa --------------------------------------------------------------
\newcommand{\contracapa}{%
  \clearpage
  \thispagestyle{ra@padrao}%
  \begin{center}
    \setlength{\parskip}{0pt}
    \vspace*{0.6cm}
    {\raLogoCompleta[7.0cm]\par}
    \vspace{0.7cm}
    {\bfseries\color{azulinst}\raEmpresaNome\par}
    \smallskip
    {\footnotesize\color{grafiteclaro}CNPJ \raEmpresaCNPJ\ \textbullet\
      Registro \raEmpresaCREA\par}
    \vspace{0.5cm}
    {\raFilete\par}
  \end{center}
  \vspace{1.2cm}
  \begin{flushleft}
    {\bfseries\color{azulinst}Equipe técnica\par}
    \medskip
    \setstretch{1.15}\small
    \setlength{\parskip}{0pt}%
    \renewcommand{\auditor}[4]{{\bfseries ##1}\par ##2\par ##3\par ##4\par\medskip}%
    \raEquipe
  \end{flushleft}
  \vfill
  \begin{center}
    {\footnotesize\color{grafiteclaro}
      \raEmpresaEndereco\par
      \raEmpresaTelefone\ \textbullet\ \raEmpresaEmail\ \textbullet\ \raEmpresaSite\par
      \vspace{0.4em}
      \raCodigoRelatorio\ \textbullet\ \raVersaoRelatorio\ \textbullet\ \raDataRelatorio\par}
  \end{center}
}

% Lista de quadros (opcional) — em arquivos .cls o "@" já é letra.
\newcommand{\l@quadro}{\@dottedtocline{1}{0pt}{2.8em}}
\newcommand{\listadequadros}{%
  \section*{Lista de quadros}
  \addcontentsline{toc}{section}{Lista de quadros}
  \@starttoc{loq}%
}

\endinput
