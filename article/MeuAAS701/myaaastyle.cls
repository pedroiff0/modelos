% myaaastyle.cls - Classe simples inspirada no padrão AASTeX (versão minimal)
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{myaaastyle}[2026/03/13 Custom AAS-like minimal class]

% Base em article para compatibilidade
\LoadClass[11pt,a4paper]{article}

% Pacotes úteis por padrão
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{amsmath,amssymb}
\RequirePackage{natbib}
\RequirePackage{hyperref}

% Margens padrão
\geometry{margin=2.5cm}

% Campos de metadados (definidos pela metadata.sty)
\newcommand{\shorttitle}{}
\newcommand{\shortauthors}{}
\newcommand{\paperkeywords}{}

% Simples \maketitle que usa os comandos definidos
\renewcommand{\maketitle}{%
  \thispagestyle{empty}
  \begin{center}
    {\LARGE \bfseries \@title \\[1em]}
    {\large \@author \\[0.5em]}
    {\small \@date}
  \end{center}
  \vspace{1em}
}

% Passar opções desconhecidas para article
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

% Fim da classe
\endinput
