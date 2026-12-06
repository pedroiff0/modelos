% resumoestudo.cls — resumo de estudo de disciplina (IFF), livre das regras da ABNT.
% Derivado da identidade do iffrelatorio (cores do iff-cores.sty), sem capa, folha
% de rosto, resumo/abstract nem ficha catalográfica: a 1ª página abre com uma faixa
% de cabeçalho (\cabecalhoestudo) e o conteúdo começa logo abaixo.
%
% Opções:
%   gabaritofim (padrão)  respostas das questões reunidas em \imprimirgabarito
%   gabaritojunto         resposta logo abaixo de cada questão
%   gabaritooculto        sem respostas (lista para treinar)
%   semsumario            não imprime o sumário curto na 1ª página
%   11pt (padrão) | 10pt | 12pt
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resumoestudo}[2026/11/03 v1.0 Resumo de estudo - IFFlu]

\def\estudo@gabarito{fim}
\newif\ifestudo@sumario \estudo@sumariotrue
\def\estudo@corpo{11pt}
\DeclareOption{gabaritofim}{\def\estudo@gabarito{fim}}
\DeclareOption{gabaritojunto}{\def\estudo@gabarito{junto}}
\DeclareOption{gabaritooculto}{\def\estudo@gabarito{oculto}}
\DeclareOption{semsumario}{\estudo@sumariofalse}
\DeclareOption{10pt}{\def\estudo@corpo{10pt}}
\DeclareOption{12pt}{\def\estudo@corpo{12pt}}
%   autor=all (padrão) | autor=<chave>   imprime só as falas desse autor (\pedro, \bento...)
\def\estudo@parseautor#1=#2=\@nil{\def\estudo@optk{#1}\def\estudo@optv{#2}}
\DeclareOption*{\expandafter\estudo@parseautor\CurrentOption=\@nil
  \def\estudo@chk{autor}\ifx\estudo@optk\estudo@chk\edef\roteiroautor{\estudo@optv}\else\PassOptionsToClass{\CurrentOption}{article}\fi}
\ProcessOptions\relax
\LoadClass[\estudo@corpo,a4paper]{article}

\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[brazilian]{babel}
\RequirePackage{lmodern}
\RequirePackage{microtype}
\RequirePackage[a4paper,margin=2cm,top=2.2cm,headsep=0.6cm]{geometry}
\RequirePackage[dvipsnames,table]{xcolor}
\RequirePackage{amsmath,amssymb}
\RequirePackage{graphicx}
\RequirePackage{booktabs,array,tabularx,longtable}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{estudo}

% --- Cores (as mesmas do iff-cores.sty) ---
\definecolor{iffverde}{RGB}{29,152,66}
\definecolor{iffescuro}{RGB}{14,69,31}

% --- Metadados ---
\def\estudo@titulo{Resumo de estudo}
\def\estudo@subtitulo{}
\def\estudo@disciplina{Disciplina}
\def\estudo@professor{}
\def\estudo@periodo{}
\def\estudo@data{\today}
\def\estudo@autor{}
\def\estudo@origem{}
\newcommand{\titulo}[1]{\def\estudo@titulo{#1}}
\newcommand{\subtitulo}[1]{\def\estudo@subtitulo{#1}}
\newcommand{\disciplina}[1]{\def\estudo@disciplina{#1}}
\newcommand{\professor}[1]{\def\estudo@professor{#1}}
\newcommand{\periodo}[1]{\def\estudo@periodo{#1}}
\newcommand{\data}[1]{\def\estudo@data{#1}}
\newcommand{\autor}[1]{\def\estudo@autor{#1}}
\newcommand{\origem}[1]{\def\estudo@origem{#1}}

% --- Cabeçalho da 1ª página ---
\newcommand{\cabecalhoestudo}{%
  \thispagestyle{plain}%
  \begin{tikzpicture}[remember picture,overlay]
    \fill[iffescuro] (current page.north west) rectangle ([yshift=-4.3cm]current page.north east);
    \fill[iffverde] ([yshift=-4.3cm]current page.north west) rectangle ([yshift=-4.45cm]current page.north east);
    \node[anchor=north west,text=white,font=\footnotesize\sffamily,inner sep=0pt] at ([xshift=2cm,yshift=-0.7cm]current page.north west)
      {Instituto Federal Fluminense \textbullet{} Campus Bom Jesus do Itabapoana\ifx\estudo@periodo\@empty\else{} \textbullet{} \estudo@periodo\fi};
    \node[anchor=north west,text=white,font=\LARGE\bfseries\sffamily,inner sep=0pt,text width=\textwidth] at ([xshift=2cm,yshift=-1.25cm]current page.north west)
      {\estudo@titulo};
    \node[anchor=north west,text=white!85!iffverde,font=\small\sffamily,inner sep=0pt,text width=\textwidth] at ([xshift=2cm,yshift=-2.35cm]current page.north west)
      {\estudo@disciplina\ifx\estudo@professor\@empty\else{} \textbullet{} \estudo@professor\fi\ifx\estudo@subtitulo\@empty\else\\[2pt]\estudo@subtitulo\fi};
    \node[anchor=north east,text=white,font=\footnotesize\sffamily,inner sep=0pt] at ([xshift=-2cm,yshift=-0.7cm]current page.north east)
      {\estudo@data};
    \ifx\estudo@autor\@empty\else\node[anchor=north west,text=white,font=\footnotesize\sffamily,inner sep=0pt,text width=\textwidth] at ([xshift=2cm,yshift=-3.45cm]current page.north west)
      {\estudo@autor};\fi
  \end{tikzpicture}\par
  \vspace*{2.2cm}%
  \ifx\estudo@origem\@empty\else{\footnotesize\itshape\color{black!60}\estudo@origem}\par\fi
  \ifestudo@sumario
    \begin{tcolorbox}[enhanced,colback=iffverde!4,colframe=iffverde!50,boxrule=0.4pt,arc=2pt,left=6pt,right=6pt,top=2pt,bottom=2pt,title={\sffamily\small\bfseries Conteúdo},coltitle=iffescuro,colbacktitle=iffverde!12,fonttitle=\small]
      \begingroup\small\estudo@sumariocurto\endgroup
    \end{tcolorbox}
  \fi
  \medskip
}
% Sumário curto: só seções, em duas colunas.
\newcommand{\estudo@sumariocurto}{%
  \begin{multicols}{2}\setcounter{tocdepth}{1}\@starttoc{toc}\end{multicols}}
\renewcommand{\contentsname}{}

% --- Títulos ---
\titleformat{\section}{\Large\bfseries\sffamily\color{iffescuro}}{\thesection}{0.6em}{}[{\color{iffverde}\titlerule[1pt]}]
\titleformat{\subsection}{\large\bfseries\sffamily\color{iffescuro}}{\thesubsection}{0.6em}{}
\titleformat{\subsubsection}{\normalsize\bfseries\sffamily\color{iffverde!70!black}}{}{0em}{}
\titlespacing*{\section}{0pt}{14pt}{6pt}
\titlespacing*{\subsection}{0pt}{10pt}{4pt}
\setcounter{secnumdepth}{2}

% --- Página ---
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\footnotesize\sffamily\color{black!60}\estudo@disciplina}
\fancyhead[R]{\footnotesize\sffamily\color{black!60}\estudo@titulo}
\fancyfoot[C]{\footnotesize\sffamily\thepage}
\renewcommand{\headrulewidth}{0.3pt}
\fancypagestyle{plain}{\fancyhf{}\renewcommand{\headrulewidth}{0pt}\fancyfoot[C]{\footnotesize\sffamily\thepage}}

\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt}
\setlist{itemsep=2pt,topsep=3pt}

\endinput
