% formulario.cls — folha de fórmulas em A4 paisagem sobre o forms.sty.
%
% Opções (padrão do modelo: compacto):
%   detalhado (padrão da classe, sem opção)  caixas com descrição, exemplos (\calcbox) e deduções; 5 colunas
%   compacto            uma página: só título e fórmula de cada caixa, sem descrição,
%                       exemplos, deduções nem trechos marcados com \detalhe; 6 colunas
%
% Uso: \documentclass[compacto]{formulario}  ou  \documentclass[detalhado]{formulario}
% No corpo: \begin{multicols*}{\colunasformulario} ... \end{multicols*}
% Texto que só deve aparecer no modo detalhado: \detalhe{...}
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{formulario}[2026/11/02 Formulario compacto ou detalhado]

\newif\ifformulario@compacto
\DeclareOption{compacto}{\formulario@compactotrue}
\DeclareOption{detalhado}{\formulario@compactofalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[10pt,a4paper,landscape]{article}
\RequirePackage{forms}
\RequirePackage{environ}

\setlength{\columnseprule}{0.2pt}
\setlength{\parindent}{0pt}

\ifformulario@compacto
  \geometry{margin=0.6cm}
  \newcommand{\colunasformulario}{6}
  \newcommand{\detalhe}[1]{}
  \AtBeginDocument{\footnotesize}
  % Caixa só com título e fórmula; a descrição (4º argumento) é descartada.
  \RenewDocumentCommand{\formulabox}{O{blue} o m m}{%
    \par\vspace{1pt}%
    \IfNoValueF{#2}{{\scriptsize\bfseries #2}\par\nobreak}%
    \begin{FormulaBox}[#1]{fontupper=\small\bfseries\color{#1}, top=1pt, bottom=1pt, left=1pt, right=1pt, before skip=1pt, after skip=2pt}%
      #3%
    \end{FormulaBox}%
  }
  % Exemplos resolvidos e deduções não entram na versão compacta.
  \RenewDocumentCommand{\calcbox}{O{blue} m m m}{}
  \renewcommand{\deducaostep}[3][BrickRed]{}
  \RenewEnviron{deducao}[1][]{}
\else
  \geometry{margin=1cm}
  \newcommand{\colunasformulario}{5}
  \newcommand{\detalhe}[1]{#1}
\fi

\endinput
