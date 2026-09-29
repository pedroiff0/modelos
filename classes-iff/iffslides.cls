% =============================================================================
% IFFSLIDES.CLS — CLASSE INSTITUCIONAL DE SLIDES (IFF / PADRÃO CONEPE 2026)
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{iffslides}[2026/09/26 v1.0 Classe Institucional de Apresentacoes IFF - Padrao CONEPE 2026]

% -----------------------------------------------------------------------------
% OPÇÕES DA CLASSE
% -----------------------------------------------------------------------------
\newif\if@showheader \@showheadertrue
\newif\if@showfooter \@showfootertrue
\newif\if@darkmode   \@darkmodefalse

\DeclareOption{noheader}{\@showheaderfalse}
\DeclareOption{nofooter}{\@showfooterfalse}
\DeclareOption{escuro}{\@darkmodetrue}
\DeclareOption{claro}{\@darkmodefalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax

% Carrega a classe base Beamer em 16:9 widescreen e 10pt
\LoadClass[aspectratio=169,10pt]{beamer}

% -----------------------------------------------------------------------------
% PACOTES ESSENCIAIS
% -----------------------------------------------------------------------------
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{tikz}
\RequirePackage{listings}
\RequirePackage[skins,breakable]{tcolorbox}
\RequirePackage{hyperref}

% -----------------------------------------------------------------------------
% CORES INSTITUCIONAIS DO IFF (PADRÃO CONEPE 2026)
% -----------------------------------------------------------------------------
\definecolor{iffprimary}{RGB}{30, 130, 60}       % Verde Institucional IFF (#1E823C)
\definecolor{iffdark}{RGB}{15, 60, 30}           % Verde Escuro (#0F3C1E)
\definecolor{ifftext}{RGB}{20, 20, 20}           % Texto Principal (#141414)
\definecolor{iffsubtext}{RGB}{90, 90, 90}        % Texto Secundário (#5A5A5A)
\definecolor{iffred}{RGB}{180, 30, 30}           % Vermelho Alerta (#B41E1E)
\definecolor{iffalertbg}{RGB}{255, 238, 238}     % Fundo Alerta Claro
\definecolor{iffgreenlight}{RGB}{238, 252, 240}  % Fundo Sucesso Claro
\definecolor{iffblockbg}{RGB}{245, 247, 248}     % Fundo Bloco Neutro
\definecolor{conepeteal}{RGB}{43, 114, 131}      % Tom Complementar Teal (#2B7283)
\definecolor{codebg}{RGB}{245, 247, 250}

% -----------------------------------------------------------------------------
% GEOMETRIA E TEMAS BEAMER
% -----------------------------------------------------------------------------
\setbeamersize{text margin left=0.6cm, text margin right=0.6cm}
\geometry{headheight=2.362cm}

\usetheme{Madrid}
\useinnertheme{rectangles}
\setbeamertemplate{navigation symbols}{}

% Variáveis de configuração
\newcommand{\@bannerimg}{}
\newcommand{\banner}[1]{\renewcommand{\@bannerimg}{#1}}

\newcommand{\@emailautor}{}
\newcommand{\email}[1]{\renewcommand{\@emailautor}{#1}}

\newcommand{\@linkprojeto}{}
\newcommand{\linkprojeto}[1]{\renewcommand{\@linkprojeto}{#1}}

% -----------------------------------------------------------------------------
% CABEÇALHO (HEADLINE)
% -----------------------------------------------------------------------------
\setbeamertemplate{headline}{%
  \if@showheader
    \ifnum\insertframenumber<\numexpr\inserttotalframenumber-1\relax
      \nointerlineskip
      \ifx\@bannerimg\@empty
        \vspace*{0.25cm}%
        \hspace*{0.6cm}%
        {\color{iffprimary}\textbf{\footnotesize Instituto Federal Fluminense}}%
        \hfill%
        {\color{iffsubtext}\scriptsize\insertshorttitle}%
        \hspace*{0.6cm}\par\vspace*{0.15cm}%
        {\color{iffprimary}\hrule height 1.2pt width \paperwidth}%
      \else
        \includegraphics[width=\paperwidth,height=2.3617cm,keepaspectratio]{\@bannerimg}%
      \fi
    \fi
  \fi
}

% -----------------------------------------------------------------------------
% TÍTULO DO SLIDE (FRAMETITLE)
% -----------------------------------------------------------------------------
\setbeamerfont{frametitle}{size=\normalsize, series=\bfseries}
\setbeamerfont{framesubtitle}{size=\tiny, series=\normalfont}
\setbeamertemplate{frametitle}{%
  \vspace*{0.08cm}%
  \noindent{\usebeamerfont{frametitle}\color{iffprimary}\insertframetitle}%
  \ifx\insertframesubtitle\@empty
  \else
    \par\vspace{0.02cm}{\usebeamerfont{framesubtitle}\color{iffsubtext}\insertframesubtitle}%
  \fi
  \par\vspace*{-0.15cm}%
}

% -----------------------------------------------------------------------------
% RODAPÉ (FOOTLINE) COM RÉGUA INSTITUCIONAL E CONTADOR X/Y
% -----------------------------------------------------------------------------
\setbeamertemplate{footline}{%
  \if@showfooter
    \ifnum\insertframenumber>1
      \ifnum\insertframenumber<\numexpr\inserttotalframenumber-1\relax
        \vbox{%
          {\color{iffprimary}\hrule height 0.8pt width \paperwidth}%
          \vskip 6.0pt%
          \hbox to \paperwidth{%
            \hskip 0.60cm%
            {\fontsize{7.5}{9}\selectfont\bfseries
              \ifx\@emailautor\@empty
                \color{ifftext}\insertshortauthor
              \else
                \href{mailto:\@emailautor}{\color{ifftext}\insertshortauthor}%
              \fi
            }%
            \hfill%
            {\fontsize{7.5}{9}\selectfont\bfseries
              \ifx\@linkprojeto\@empty
                \color{ifftext}\insertshorttitle
              \else
                \href{\@linkprojeto}{\color{ifftext}\insertshorttitle}%
              \fi
            }%
            \hfill%
            {\fontsize{7.5}{9}\selectfont\bfseries\color{ifftext}\insertframenumber{} / \inserttotalframenumber}%
            \hskip 0.60cm%
          }%
          \vskip 4.0pt%
        }%
      \fi
    \fi
  \fi
}

% -----------------------------------------------------------------------------
% CORES DOS BLOCOS E SUMÁRIO
% -----------------------------------------------------------------------------
\setbeamercolor{structure}{fg=iffprimary}
\setbeamercolor{section in toc}{fg=iffprimary}
\setbeamercolor{section number projected}{bg=iffprimary,fg=white}
\setbeamercolor{block title}{bg=iffprimary,fg=white}
\setbeamercolor{block body}{bg=iffblockbg,fg=ifftext}
\setbeamercolor{block title alerted}{bg=iffred,fg=white}
\setbeamercolor{block body alerted}{bg=iffalertbg,fg=ifftext}

% Caixas tcolorbox institucionais compactas
\tcbset{
  top=1.3mm,
  bottom=1.3mm,
  left=2.5mm,
  right=2.5mm,
  boxsep=1.0mm,
  before skip=3.0pt,
  after skip=3.0pt
}

% -----------------------------------------------------------------------------
% MACROS AUXILIARES DE LÂMINAS ESPECIAIS (PADRÃO CONEPE)
% -----------------------------------------------------------------------------

% 1. Capa Oficial Formatada
\newcommand{\framecapa}{%
  {
    \setbeamertemplate{footline}{}
    \begin{frame}
      \vspace*{-0.20cm}
      \centering
      {\fontsize{17}{21}\selectfont \textbf{\color{iffdark}\inserttitle}}
      \ifx\insertsubtitle\@empty\else
        \par\vspace{0.15cm}
        {\normalsize \color{iffsubtext}\insertsubtitle}
      \fi
      \par\vspace{0.45cm}
      {\normalsize \insertauthor}
      \par\vspace{0.25cm}
      {\footnotesize \insertinstitute\\[0.15ex]
      \ifx\@emailautor\@empty\else
        \href{mailto:\@emailautor}{\color{iffprimary}\texttt{*\@emailautor}}
      \fi
      }
      \par\vspace{0.50cm}
      {\scriptsize \color{iffsubtext}\insertdate}
    \end{frame}
  }
}

% 2. Encerramento Unificado (Agradecimento + Discussão + QR Code + Contato)
\newcommand{\frameencerramento}[4][vialactea-blur.jpg]{%
  % #1: fundo (opcional, default vialactea-blur.jpg)
  % #2: email
  % #3: website / link direto
  % #4: caminho do qr-code
  {
    \setbeamertemplate{headline}{}
    \setbeamertemplate{footline}{}
    \IfFileExists{#1}{%
      \usebackgroundtemplate{\includegraphics[width=\paperwidth,height=\paperheight]{#1}}%
    }{%
      \usebackgroundtemplate{\color{iffdark}\rule{\paperwidth}{\paperheight}}%
    }%
    \begin{frame}[plain]
      \vspace*{0.20cm}%
      \centering
      {\fontsize{24}{28}\selectfont \textbf{\color{white}Muito Obrigado!}}
      \par\vspace{0.04cm}
      {\fontsize{13}{16}\selectfont \textbf{\color{green!40!white}Perguntas \& Discussão}}
      \par\vspace{0.06cm}
      {\scriptsize \color{white!90} \textbf{Instituto Federal Fluminense}}
      \par\vspace{0.06cm}
      {\small \color{white} \textbf{Contato:}\; \href{mailto:#2}{\color{green!40!white}\textbf{#2}}}
      \par\vspace{0.12cm}
      \IfFileExists{#4}{%
        \tcbox[colback=white,colframe=white,arc=2.5mm,boxrule=0pt,top=1.5mm,bottom=1.5mm,left=1.5mm,right=1.5mm]{%
          \includegraphics[width=4.2cm,height=4.2cm,keepaspectratio]{#4}%
        }%
      }{%
        \vspace*{3.5cm}%
      }%
      \par\vspace{0.08cm}
      {\normalsize \bfseries \href{#3}{\color{white}#3}}
      \par\vspace{0.08cm}
      {\footnotesize \color{white!80} \insertinstitute}
    \end{frame}
  }
}

% 3. Wallpaper de Fundo Limpo
\newcommand{\framewallpaper}[1]{%
  {
    \setbeamertemplate{headline}{}
    \setbeamertemplate{footline}{}
    \usebackgroundtemplate{\includegraphics[width=\paperwidth,height=\paperheight]{#1}}%
    \begin{frame}[plain]
    \end{frame}
  }
}

% 4. Macros Pedagógicas de Destaque em Lâminas (Padrão CONEPE / Aulas)
\providecommand{\sliderelatedP}[1]{{\color{iffprimary}#1}}
\providecommand{\sliderelatedR}[1]{{\color{iffred}#1}}
\providecommand{\slidehl}[1]{{\color{iffprimary}\textbf{#1}}}
\providecommand{\slidequote}[1]{\textit{“#1”}}

