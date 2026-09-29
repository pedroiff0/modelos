% =============================================================================
% IFFARTIGO.CLS — CLASSE INSTITUCIONAL PARA ARTIGOS CIENTÍFICOS (ABNT NBR 6022)
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{iffartigo}[2026/09/26 v1.0 Classe Institucional para Artigos Cientificos - IFFlu]

% -----------------------------------------------------------------------------
% OPÇÕES DA CLASSE
% -----------------------------------------------------------------------------
\newif\if@twocol \@twocoltrue
\newif\if@corlink \@corlinktrue
\newif\if@showheader \@showheadertrue
\newif\if@showfooter \@showfootertrue

\DeclareOption{onecolumn}{\@twocolfalse}
\DeclareOption{twocolumn}{\@twocoltrue}
\DeclareOption{corlink}{\@corlinktrue}
\DeclareOption{nocorlink}{\@corlinkfalse}
\DeclareOption{noheader}{\@showheaderfalse}
\DeclareOption{nofooter}{\@showfooterfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\if@twocol
  \PassOptionsToClass{twocolumn}{article}
\fi
\LoadClass[10pt,a4paper]{article}


% -----------------------------------------------------------------------------
% PACOTES ESSENCIAIS
% -----------------------------------------------------------------------------
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[english,brazilian]{babel}
\RequirePackage{geometry}
\geometry{left=2cm,right=2cm,top=2.5cm,bottom=2cm}

\RequirePackage{graphicx}
\RequirePackage{amsmath,amssymb}
\RequirePackage{booktabs}
\RequirePackage{multicol}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{caption}
\RequirePackage{xcolor}

\definecolor{iffprimary}{RGB}{30, 130, 60}
\definecolor{iffdark}{RGB}{15, 60, 30}

\RequirePackage{hyperref}
\if@corlink
  \hypersetup{colorlinks=true,linkcolor=iffprimary,citecolor=iffprimary,urlcolor=iffprimary}
\else
  \hypersetup{hidelinks}
\fi

% -----------------------------------------------------------------------------
% METADADOS SEMÂNTICOS
% -----------------------------------------------------------------------------
\makeatletter
\newcommand{\instituicao}[1]{\gdef\@instituicao{#1}}
\newcommand{\email}[1]{\gdef\@email{#1}}
\newcommand{\resumotexto}[1]{\gdef\@resumotexto{#1}}
\newcommand{\abstractexto}[1]{\gdef\@abstractexto{#1}}
\newcommand{\palavraschave}[1]{\gdef\@palavraschave{#1}}
\newcommand{\keywords}[1]{\gdef\@keywords{#1}}
\newcommand{\evento}[1]{\gdef\@evento{#1}}

\gdef\@instituicao{Instituto Federal Fluminense}
\gdef\@email{}
\gdef\@resumotexto{}
\gdef\@abstractexto{}
\gdef\@palavraschave{}
\gdef\@keywords{}
\gdef\@evento{Artigo Acadêmico --- IFF}

% -----------------------------------------------------------------------------
% CABEÇALHO E RODAPÉ (FANCYHDR)
% -----------------------------------------------------------------------------
\pagestyle{fancy}
\fancyhf{}
\if@showheader
  \fancyhead[L]{\scriptsize\color{gray}\@evento}
  \fancyhead[R]{\scriptsize\color{iffprimary}\textbf{IFFlu}}
  \renewcommand{\headrulewidth}{0.4pt}
\else
  \renewcommand{\headrulewidth}{0pt}
\fi

\if@showfooter
  \fancyfoot[C]{\small\thepage}
  \renewcommand{\footrulewidth}{0pt}
\else
  \fancyfoot{}
\fi

% -----------------------------------------------------------------------------
% TÍTULO E ELEMENTOS INICIAIS
% -----------------------------------------------------------------------------
\renewcommand{\@maketitle}{%
  \begin{center}

    {\fontsize{16}{20}\selectfont \textbf{\color{iffdark}\@title}}\par
    \vspace{0.4cm}
    {\normalsize \textbf{\@author}}\par
    \vspace{0.15cm}
    {\footnotesize \@instituicao \ifx\@email\@empty\else\quad---\quad\texttt{\@email}\fi}\par
    \vspace{0.3cm}
    {\color{iffprimary}\rule{0.6\textwidth}{0.8pt}}\par
    \vspace{0.4cm}
  \end{center}
  
  \ifx\@resumotexto\@empty\else
    \begin{quote}
      \small\textbf{Resumo:} \@resumotexto\par\vspace{0.15cm}
      \textbf{Palavras-chave:} \@palavraschave
    \end{quote}
    \vspace{0.3cm}
  \fi

  \ifx\@abstractexto\@empty\else
    \begin{quote}
      \small\textbf{Abstract:} \@abstractexto\par\vspace{0.15cm}
      \textbf{Keywords:} \@keywords
    \end{quote}
    \vspace{0.4cm}
  \fi
}

\renewcommand{\maketitle}{%
  \if@twocol
    \twocolumn[\@maketitle]%
  \else
    \@maketitle%
  \fi
}
\makeatother


% Títulos de Seção
\titleformat{\section}{\large\bfseries\color{iffprimary}}{\thesection.}{0.5em}{}
\titleformat{\subsection}{\normalsize\bfseries\color{iffdark}}{\thesubsection.}{0.5em}{}
