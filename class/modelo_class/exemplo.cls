% =============================================================================
% exemplo.cls — Esqueleto comentado de uma CLASSE LaTeX
% -----------------------------------------------------------------------------
% Use uma CLASSE quando o documento inteiro tem uma identidade própria: margens,
% capa, cabeçalho, títulos e estrutura. Se você só quer acrescentar comandos a
% um documento que já tem classe, use um PACOTE (.sty) — ver modelos/package.
%
% Renomeie o arquivo e troque "exemplo" por toda parte.
% Uso: \documentclass[<opções>]{exemplo}
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{exemplo}[2026/08/04 v1.0 Classe de exemplo]

% -----------------------------------------------------------------------------
% 1. OPÇÕES DA CLASSE
% -----------------------------------------------------------------------------
% Booleano ligado por opção: \documentclass[rascunho]{exemplo}
\newif\ifex@rascunho \ex@rascunhofalse
\DeclareOption{rascunho}{\ex@rascunhotrue}
\DeclareOption{final}{\ex@rascunhofalse}

% Qualquer outra opção é repassada à classe base.
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[12pt,a4paper]{article}

% -----------------------------------------------------------------------------
% 2. PACOTES EXIGIDOS
% -----------------------------------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[brazil]{babel}
\RequirePackage[a4paper,margin=2.5cm]{geometry}
\RequirePackage{xcolor}
\RequirePackage{titlesec}
\RequirePackage{fancyhdr}
\RequirePackage[hidelinks]{hyperref}

% -----------------------------------------------------------------------------
% 3. PARÂMETROS PREENCHIDOS PELO DOCUMENTO
% -----------------------------------------------------------------------------
% O documento define com \exTitulo{...}; a classe consome com \ex@titulo.
\newcommand{\ex@titulo}{[sem título]}
\newcommand{\exTitulo}[1]{\renewcommand{\ex@titulo}{#1}}

\newcommand{\ex@autor}{[sem autor]}
\newcommand{\exAutor}[1]{\renewcommand{\ex@autor}{#1}}

\newcommand{\ex@instituicao}{[sem instituição]}
\newcommand{\exInstituicao}[1]{\renewcommand{\ex@instituicao}{#1}}

% -----------------------------------------------------------------------------
% 4. IDENTIDADE VISUAL
% -----------------------------------------------------------------------------
\definecolor{corprincipal}{HTML}{1B3A5F}
\definecolor{corapoio}{HTML}{228B54}

\titleformat{\section}
  {\normalfont\large\bfseries\color{corprincipal}}{\thesection}{0.6em}{}
\titlespacing*{\section}{0pt}{1.4\baselineskip}{0.6\baselineskip}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\small\itshape\color{corprincipal}\ex@titulo}
\fancyfoot[C]{\small\thepage}
\renewcommand{\headrulewidth}{0.4pt}

% -----------------------------------------------------------------------------
% 5. COMANDOS DE ESTRUTURA
% -----------------------------------------------------------------------------
\newcommand{\capa}{%
  \begin{titlepage}
    \centering
    \vspace*{4cm}
    {\Huge\bfseries\color{corprincipal}\ex@titulo\par}
    \vspace{1cm}
    \textcolor{corapoio}{\rule{4cm}{1.2pt}}\par
    \vspace{1.5cm}
    {\large\ex@autor\par}
    \vspace{0.4cm}
    {\ex@instituicao\par}
    \vfill
    \ifex@rascunho
      {\color{red}\bfseries VERSÃO DE RASCUNHO\par}
    \fi
    {\today\par}
  \end{titlepage}
}

% Marcador que só aparece no modo rascunho.
\ifex@rascunho
  \newcommand{\pendencia}[1]{\textcolor{red}{\bfseries [#1]}}
\else
  \newcommand{\pendencia}[1]{}
\fi

\endinput
