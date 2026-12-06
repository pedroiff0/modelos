%% hpc-class: derivada da eamc-class (EAMC/LNCC) para resumos de eventos de HPC (ex.: Escola Supercomputador Santos Dumont).
%% Diferenças: cabeçalho do evento configurável (\eventheader{linha1}{linha2}), logo opcional (\headerlogo{arquivo}), sem logo/texto fixos do EAMC.

%% Esse arquivo foi produzido com base no arquivo FCEFyN-paper.tex, template das publicações da "Revista de la Facultad de Ciencias Exactas, Físicas y Naturales
%% de la Universidad Nacional de Córdoba, Argentina.

%% Originalmente feito por Ana Luiza Martins Karl, 17/06/2019

%% Revisado por Matheus Muller Pereira da Silva, 18/07/2019


\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hpc-class}[2026/10/08 hpc-class (derivada da eamc-class)]

\DeclareOption{onecolumn}{\OptionUsed}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}


\ProcessOptions\relax
\LoadClass[twoside, a4paper, 12pt, onecolumn]{article}

        

% Pacotes Necessários
\usepackage[utf8]{inputenc}
\usepackage[brazil]{babel}
\usepackage{graphicx}
\usepackage{setspace}
\usepackage{natbib}
\usepackage{float}
\usepackage{url} \Urlmuskip=0mu plus 1mu % break url lines
\usepackage{tabto}

% \usepackage{amsmath}
% \usepackage{amsfonts}
% \usepackage{amssymb}

%%% Configurações do PDF
\usepackage[     bookmarks,
                 bookmarksopen = true,
                 bookmarksnumbered = true,
                 breaklinks = true,
                 colorlinks = true,
                 linkcolor = black,
                 urlcolor  = black,
                 citecolor = black,
                 anchorcolor = green,
                 hyperindex = true,
                 hyperfigures
                 ]{hyperref}


% Configurações de página
\setlength{\hoffset}{-1in}
\setlength{\voffset}{-1in}
\setlength{\oddsidemargin}{3cm}
\setlength{\evensidemargin}{3cm}
\setlength{\topmargin}{0.7cm}
\setlength{\headheight}{2.0cm}
\setlength{\headsep}{0.4cm}
\setlength{\textheight}{23.0cm}
\setlength{\textwidth}{16cm}
\setlength{\footskip}{4.5cm}
%lmargin = 2.5cm, rmargin = 2.5cm, tmargin = 2.5cm, bmargin = 3.5cm


% Configurações para autores e afiliações
\usepackage[noblocks]{authblk}
\renewcommand\AB@affilsepx{\protect\par\protect\Affilfont}
  \renewcommand\Authands{ e }
\renewcommand{\Affilfont}{\fontsize{11}{13} \selectfont}
\renewcommand{\Authfont}{\fontsize{11}{13} \selectfont}
\DeclareMathSizes{9}{9}{7}{5}
\DeclareMathSizes{11}{11}{8}{6}
\DeclareMathSizes{18}{18}{12}{8}


% Definições de macros para edição
\def\thisvolume#1{\gdef\@thevolume{#1}}        % Volume
\def\thisyear#1{\gdef\@theyear{#1}}             % Ano
\gdef\@eventlineA{}
\gdef\@eventlineB{}
\def\eventheader#1#2{\gdef\@eventlineA{#1}\gdef\@eventlineB{#2}}  % Cabeçalho do evento (2 linhas)
\gdef\@headerlogo{}
\def\headerlogo#1{\gdef\@headerlogo{#1}}     % Logo opcional no cabeçalho

\def\abstract#1{\gdef\@englishabstract{#1}}
\def\keywords#1{\gdef\@englishkeywords{#1}}

% Resumo estruturado (rotulos invisiveis): contexto, objetivos, metodos,
% resultados e conclusoes/preliminar. A ordem de uso e a ordem do texto.
\gdef\@englishabstract{}
\newcommand\@resumopart[1]{\g@addto@macro\@englishabstract{#1\ }}
\newcommand\contexto[1]{\@resumopart{#1}}
\newcommand\objetivos[1]{\@resumopart{#1}}
\newcommand\metodos[1]{\@resumopart{#1}}
\newcommand\resultados[1]{\@resumopart{#1}}
\newcommand\conclusoes[1]{\@resumopart{#1}}
\newenvironment{resumo}{\gdef\@englishabstract{}}{}

% Configurações de contatos
\def\contactauthor#1{\gdef\@thecontactauthor{#1}}
\def\email#1{\gdef\@theemail{#1}}
\newcommand*{\contacto}{%
      \@thecontactauthor,
      \@theemail
}

\renewcommand*\footnoterule{}
\newcommand\blfootnote[1]{%
  \begingroup
  \renewcommand\thefootnote{}\footnote{#1}%
  \addtocounter{footnote}{-1}%
  \endgroup
}
\newcommand*{\printcontactdata}{%
  \blfootnote{\\ {\fontsize{8}{11} \selectfont
   Contato:
  \contacto}}
}


% Cabeçalho
\def\title#1{\gdef\@title{#1}\gdef\thetitle{#1}}
\def\shorttitle#1{\gdef\@theshorttitle{#1}}
\def\firstauthor#1{\gdef\@thefirstauthor{#1}}
\newcommand*{\authorheader}{
  \begingroup
  \ifnum\value{authors}<2 
        \MakeUppercase{\@thefirstauthor} 
    \else 
        {\MakeUppercase{\@thefirstauthor}~{\itshape et al.}}
    \fi
  \endgroup
  }
\newcommand{\vcenteredinclude}[1]{\begingroup
\setbox0=\hbox{\includegraphics[height=\headheight]{#1}}%
\parbox{\wd0}{\box0}\endgroup}


% Configurações de legendas
\usepackage{caption}
\captionsetup[figure]{font=small,labelfont=bf,justification=centering}
\captionsetup[figure]{name=Fig.}
%\DeclareCaptionFormat{myformat}{#1#2#3\rule{\linewidth}{0.3pt}}
%\captionsetup[figure]{format=myformat}

\captionsetup[table]{font={small,sc},labelfont={bf,sc},justification=centering}
  \captionsetup[table]{name=Tabela}

\usepackage{makecell} % break lines in cell tables
\renewcommand\theadalign{cc}
\renewcommand\theadgape{\Gape[4pt]}
\renewcommand\cellgape{\Gape[4pt]}
\addtolength{\belowcaptionskip}{-8pt}
\addtolength{\abovecaptionskip}{0pt}


% Titulo, autores, resumo e palavras-chave
\newcommand*\varhrulefill[1][0.4pt]{\leavevmode\leaders\hrule height#1\hfill\kern0pt}
\setlength{\parindent}{0pt}
\AtBeginDocument{\renewcommand{\familydefault}{phv}\normalfont\fontsize{11}{13}\selectfont}
\renewcommand{\@maketitle}{%
  \begingroup
    \begin{center}
      {\bfseries \fontsize{18}{22} \selectfont \@title \par}
      \vspace{0.5cm}
      {\centering\@author\par}
    \end{center}
    \vspace{-0.6\baselineskip}
    \noindent\varhrulefill[0.6mm]\par\vspace{0.3cm}
    {\fontsize{11}{13}\selectfont
    \noindent{\bfseries Abstract}\par\vspace{1.3\baselineskip}
    \noindent\@englishabstract\par\vspace{1.3\baselineskip}
    \noindent{\bfseries Keywords:} \@englishkeywords\par}\vspace{1.2\baselineskip}
    \noindent\varhrulefill[0.6mm]\par\vspace{0.2cm}
    \vspace{0.1cm}
  \endgroup
}
\renewcommand\maketitle{\@maketitle\thispagestyle{fancy}}


%%% Cabeçalho e rodapé
\usepackage{fancyhdr}
\pagestyle{fancy}
\renewcommand{\headrulewidth}{0pt}
\fancyhead[LO]{\begin{tabular}[b]{@{}l@{}}{\fontsize{9}{11}\selectfont \@eventlineA}\\{\fontsize{9}{11}\selectfont \@eventlineB}\end{tabular}}
\fancyhead[CO]{ }
\fancyhead[RO]{\ifx\@headerlogo\@empty\else\vcenteredinclude{\@headerlogo}\fi}
\fancyhead[CE]{ }
\fancyhead[LE]{{\fontsize{9}{11} \selectfont \MakeUppercase{\@theshorttitle}}}
\fancyhead[RE]{{\fontsize{9}{11} \selectfont \authorheader}}
\fancyfoot[LO,LE]{ }
\fancyfoot[CO,CE]{ }
\fancyfoot[RO,RE]{{\fontsize{9}{11} \selectfont \thepage}}
   
   
% Formato das sessões
%\setcounter{secnumdepth}{0}      
\renewcommand{\section}{\@startsection{section}{1}{0mm}%
                                     {-12pt}%
                                     {6pt}%
                                     {\setlength\parindent{0em} \fontsize{11}{13} \selectfont \bfseries\textsc}}%
\renewcommand{\subsection}{\@startsection{subsection}{2}{0mm}%
                                     {-12pt}%
                                     {6pt}%
                                     {\setlength\parindent{0em} \fontsize{11}{13} \selectfont \bfseries\textit}}%
\renewcommand{\subsubsection}{\@startsection{subsubsection}{3}{0mm}%
                                     {-12pt}%
                                     {6pt}%
                                     {\setlength\parindent{0em} \fontsize{11}{13} \selectfont \textit}}

 
% Configurações de bibliografia
\newcounter{iteminbib}
\addtocounter{iteminbib}{0}
\newlength{\bibmargin}
\setlength{\bibmargin}{20pt}
\TabPositions{\bibmargin}
\newcommand{\quotes}[1]{``#1''}
\newcommand{\insertbibliography}[1]{%
\setlength{\parindent}{0pt}
\setlength{\bibsep}{4pt}
\setlength\itemindent{0pt}
\setlength{\bibhang}{\bibmargin}
{\setstretch{0.85}
\fontsize{11}{13} \selectfont
  \bibliographystyle{hpc-classFiles/hpc-ref.bib}
  \renewcommand\refname{REFERENCES}
  \let\hpc@oldtb\thebibliography
  \renewcommand\thebibliography[1]{\hpc@oldtb{#1}\vspace{\baselineskip}}
\bibliography{#1}}
}



 
