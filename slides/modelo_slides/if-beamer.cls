% ------------------------------------------------------------------------------- %
%                                    LICENSE   	                                  %
% ------------------------------------------------------------------------------- %
%                     GNU GENERAL PUBLIC LICENSE                                  %
%                        Version 3, 29 June 2007                                  %
%                                                                                 %
%  Copyright (C) 2007 Free Software Foundation, Inc. <https://fsf.org/>           %
%  Everyone is permitted to copy and distribute verbatim copies                   %
%  of this license document, but changing it is not allowed.                      %
%                                                                                 %
% Author: Humberto da Silva Neto                                                  %
% Git Repo: https://github.com/hsneto/if-beamer/                                  %
%                                          %
% ------------------------------------------------------------------------------- %

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{if-beamer}[10/09/2018, v1.0.1]

\PassOptionsToPackage{svgnames}{xcolor}
\LoadClass[aspectratio=169, compress, 10pt]{beamer}

% --------------------------------------------------- %
%                       Packages  	                  %
% --------------------------------------------------- %
\usepackage[brazilian]{babel}
\selectlanguage{brazilian}   % muda o idioma para português
%\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
% \usepackage{t1enc}
% \usepackage{helvet}
\usepackage{times}
% \renewcommand{\familydefault}{\sfdefault} % Torna a fonte sem serifa a padrão
\usepackage{pdfpages}
\usepackage{graphicx} % http://ctan.org/pkg/graphicx
\usepackage[footnotesize,hang,labelformat=simple]{caption} 
\usepackage{hyperref}
\usepackage{tikz}
\usepackage{listings}
\usepackage{etoolbox}
\usepackage{tcolorbox}
\usepackage{tabularx}
\usepackage{array}
\usepackage{colortbl}
\tcbuselibrary{skins}
\usepackage{ragged2e}
\usepackage{courier}
\usepackage{setspace}
\usepackage{fancyvrb}
\usepackage{bookmark}
\usepackage{amsfonts}
\usepackage{enumitem} % Para personalizar listas
\usepackage{environ} % Para criar ambientes personalizados
\usepackage{etoolbox} % Para personalizar comandos
\usepackage{siunitx} % Para formatação de unidades e números
\usepackage{xstring} % Para manipulação de strings (útil para formatação de títulos)
\usepackage{textcase} % Para controle de caixa em títulos

\def\figuracaminho{figuras/}
\usepackage{hypcap} % Para corrigir links de figuras e tabelas
% PERF: bookmark removido — carrega e indexa todos os bookmarks do PDF em
%       memória durante a compilação, redundante com hyperref moderno e
%       custoso no Overleaf. Reative se precisar de bookmarks coloridos:
%       \usepackage{bookmark}
\usepackage{url} % Para formatação de URLs
\hypersetup{hidelinks,colorlinks=false,breaklinks=true,urlcolor=ocre,bookmarksopen=false,pdftitle={ApostilaCalc},pdfauthor={IFF-BJI}}

\usepackage[backend=biber, 
            natbib=true, 
            sortcites, 
            sorting=nyt, 
            doi=true, 
            url=true, 
            eprint=true, 
            style=abnt
            ]{biblatex}
\usepackage{csquotes}
\addbibresource{referencias.bib}

\makeatletter
\@ifpackageloaded{biblatex}{%

  \defbibheading{bibliography}[\bibname]{%
    \begin{center}{\MakeUppercase{#1}}\end{center}%
  }
  \AtBeginBibliography{%
    \sloppy
    \clubpenalty4000
    \widowpenalty4000
    \sfcode`\.=\@m
  }

  % Format URLs and access dates according to ABNT-like labels
  % Format DOI, URLs and access dates: normal font, with Portuguese labels
  \urlstyle{same} % print \url in the surrounding font
  \DeclareFieldFormat{doi}{DOI\addcolon\space\href{https://doi.org/#1}{\textnormal{#1}}}
  \DeclareFieldFormat{url}{Dispon\'{{\i}}vel em\addcolon\space\href{#1}{\textnormal{#1}}}

  % Print urldate content as-is (no label); label inserted by the macros below.
  \DeclareFieldFormat{urldate}{\textnormal{#1}}

  % Use Portuguese abbreviated month names for \printurldate
  \DefineBibliographyExtras{portuguese}{%
    \protected\def\mkbibmonth#1{%
      \ifcase#1\or jan.\or fev.\or mar.\or abr.\or mai.\or jun.\or jul.\or ago.\or set.\or out.\or nov.\or dez.\fi}%
  }
  \DefineBibliographyExtras{brazilian}{%
    \protected\def\mkbibmonth#1{%
      \ifcase#1\or jan.\or fev.\or mar.\or abr.\or mai.\or jun.\or jul.\or ago.\or set.\or out.\or nov.\or dez.\fi}%
  }

  % Print DOI (on its own block), then eprint, then URL and access date each on their own block
  \renewbibmacro*{doi+eprint+url}{%
    \iffieldundef{doi}{}{% if DOI present, print on its own block
      \newunit\newblock
      \printfield{doi}%
    }%
    % keep eprint handling from the style if present
    \usebibmacro{eprint}%
    % now print URL and access date on separate lines/blocks
    \iffieldundef{url}{}{% if URL present
      \newunit\newblock
      \printfield{url}%
    }%
    \iffieldundef{urlday}{}{% if access date present (parsed as urlday/urlmonth/urlyear)
      \newunit\newblock
      \printtext{Acesso em\addcolon\space\printurldate}% label + formatted urldate
    }%
  }

  % Also ensure the standard url+urldate macro prints the access date
  \renewbibmacro*{url+urldate}{%
    \printfield{url}%
    \iffieldundef{urlday}{}{%
      \newunit\newblock
      \printtext{Acesso em\addcolon\space\printurldate}% label + formatted urldate
    }%
  }

}{}
\makeatother


\captionsetup{labelfont=bf,labelsep=colon}
\renewcommand{\figurename}{Figura}
% --------------------------------------------------- %
%                   Citations    	                  %
% --------------------------------------------------- %
\def\aj{AJ}
\def\araa{ARA\&A}
\def\apj{ApJ}
\def\apjl{ApJ}
\def\apjs{ApJS}
\def\apss{Ap\&SS}
\def\aap{A\&A}
\def\aapr{A\&A~Rev.}
\def\aaps{A\&AS}
\def\mnras{MNRAS}
\def\pasp{PASP}
\def\pasj{PASJ}
\def\pasa{PASA}
\def\qjras{QJRAS}
\def\nat{Nature}
\def\aplett{Astrophys.~Lett.}
\def\aas{AAS}
\def\eprint{e--print}

% --------------------------------------------------- %
%                   Basic colors	                  %
% --------------------------------------------------- %
%%% From http://latexcolor.com/

% Blue
\definecolor{airforceblue}{rgb}{0.36, 0.54, 0.66}
\definecolor{aliceblue}{rgb}{0.94, 0.97, 1.0}

% Green
\definecolor{cadmiumgreen}{RGB}{50,160,65} % verde iff
\definecolor{honeydew}{rgb}{0.94, 1.0, 0.94}

% Red
\definecolor{carnelian}{RGB}{200,25,30} % vermelho iff
\definecolor{melon}{rgb}{0.99, 0.74, 0.71}

% Orange
\definecolor{orange-red}{rgb}{1.0, 0.27, 0.0}
\definecolor{peach-orange}{rgb}{1.0, 0.8, 0.6}

% Yellow
\definecolor{pastelyellow}{rgb}{1.0, 0.92, 0.71} % edited
\definecolor{uscgold}{rgb}{1.0, 0.8, 0.0}

% Purple
\definecolor{purpleheart}{rgb}{0.41, 0.21, 0.61}
\definecolor{lightmauve}{rgb}{0.86, 0.82, 1.0}

% Brown
\definecolor{darkbrown}{rgb}{0.4, 0.26, 0.13}
\definecolor{moccasin}{rgb}{0.98, 0.92, 0.84}

% Grey scale
\definecolor{ashgrey}{rgb}{0.38, 0.38, 0.38}
\definecolor{lightgray}{rgb}{0.90, 0.90, 0.90} % edited
\definecolor{cadetgrey}{rgb}{0.57, 0.64, 0.69}

% Black and white
\definecolor{black}{rgb}{0.0, 0.0, 0.0}
\definecolor{white}{rgb}{1.0, 1.0, 1.0}

% --------------------------------------------------- %
%                     Set colors	                  %
% --------------------------------------------------- %

% Main color
\colorlet{mainColor1}{cadmiumgreen} % dark
\colorlet{mainColor2}{honeydew} % light

% Main structure colors
\colorlet{bodyColor}{white}
\colorlet{titleColor}{mainColor1}
\colorlet{chipColor}{mainColor1}

% Sections colors
\colorlet{sectionColor}{black}
\colorlet{subsectionColor}{black}   

% Footline colors
\colorlet{authorFootlineColor}{black}
\colorlet{instituteFootlineColor}{black}
\colorlet{titleFootlineColor}{black}
\colorlet{pageFootlineColor}{black}
\colorlet{dateFootlineColor}{black}

% Block colors
\colorlet{normalTitleBlockColor}{mainColor1}
\colorlet{normalBlockColor}{mainColor2}
\colorlet{exampleTitleBlockColor}{airforceblue}
\colorlet{exampleBlockColor}{aliceblue}
\colorlet{alertTitleBlockColor}{carnelian}
\colorlet{alertBlockColor}{melon}

% Code colors
\definecolor{CodeGreen}{rgb}{0,0.6,0}
\definecolor{CodePurple}{rgb}{0.58,0,0.82}
\definecolor{CodeOrange}{rgb}{1,.45,0}
\definecolor{CodeGrey}{rgb}{0.92,0.92,0.92}

% Text colors
	% Main structure:
\colorlet{normalTextColor}{black}
\colorlet{titleTextColor}{white}
\colorlet{chipTextColor}{white}
	% Sections:
\colorlet{sectionTextColor}{white}
\colorlet{subsectionTextColor}{white}
	% Special:
\colorlet{exampleTextColor}{airforceblue}
\colorlet{emphaseTextColor}{orange-red}
\colorlet{alertTextColor}{carnelian}
	% Footline:
\colorlet{authorFootlineTextColor}{white}
\colorlet{instituteFootlineTextColor}{white}
\colorlet{titleFootlineTextColor}{white}
\colorlet{pageFootlineTextColor}{white}
\colorlet{dateFootlineTextColor}{white}
	% Blocks:
\colorlet{blockTitleTextColor}{white}
\colorlet{blockBodyTextColor}{black}
    % Tables:
\colorlet{tableTitleTextColor}{white}
\colorlet{tableBodyTextColor}{black}

% --------------------------------------------------- %
%                      Structure                      %
% --------------------------------------------------- %%
% http://www.cpt.univ-mrs.fr/~masson/latex/Beamer-appearance-cheat-sheet.pdf

\usecolortheme[named=mainColor1]{structure}
\useinnertheme{rectangles}
\useoutertheme[subsection=false]{miniframes}
\setbeamertemplate{navigation symbols}{}

% Text
\setbeamercolor{titlelike}{fg=titleTextColor,bg=titleColor}
\setbeamercolor*{normal text}{fg=normalTextColor,bg=bodyColor}
\setbeamercolor*{example text}{fg=exampleTextColor}
\setbeamercolor*{alerted text}{fg=alertTextColor}

\newcommand{\exemple}[1]{{\color{example text.fg} #1}}
\renewcommand{\emph}[1]{\textcolor{orange-red}{\textbf{#1}}}

% Items
\setbeamercolor{itemize item}{fg=titleColor!70}
\setbeamercolor{enumerate item}{fg=titleColor!70}
\setbeamercolor{description item}{fg=titleColor!70}

% Sections
\setbeamercolor{section in head/foot}{bg=sectionColor, fg=sectionTextColor}
\setbeamercolor{subsection in head/foot}{bg=subsectionColor, fg=subsectionTextColor}

\useinnertheme{default}
\setbeamercolor{item projected}{bg=chipColor,fg=chipTextColor}
%\beamer@compresstrue
\defbeamertemplate*{headline}{smoothbars theme}{%
  \begin{beamercolorbox}[ht=1.825ex,dp=2.750ex]{section in head/foot}
  \insertnavigation{\paperwidth}
  \end{beamercolorbox}%

  % \begin{beamercolorbox}[ht=2.125ex,dp=1.125ex,%
  % leftskip=.3cm,rightskip=.3cm plus1fil]{subsection in head/foot}
  % \usebeamerfont{subsection in head/foot}\insertsubsectionhead
  % \end{beamercolorbox}%
}

% Footline
\setbeamercolor{author in head/foot}{bg=authorFootlineColor, fg=authorFootlineTextColor}
\setbeamercolor{title in head/foot}{bg=titleFootlineColor, fg=titleFootlineTextColor}
\setbeamercolor{institute in head/foot}{bg=instituteFootlineColor, fg=instituteFootlineTextColor}
\setbeamercolor{date in head/foot}{bg=dateFootlineColor, fg=dateFootlineTextColor}

\defbeamertemplate*{footline}{infolines theme}{
\leavevmode%
\hbox{%
\begin{beamercolorbox}[wd=.15\paperwidth,ht=2.25ex,dp=1ex,center]{author in head/foot}%
\usebeamerfont{author in head/foot}\insertshortauthor~~
\end{beamercolorbox}%

\begin{beamercolorbox}[wd=.05\paperwidth,ht=2.25ex,dp=1ex,center]{institute in head/foot}%
\usebeamerfont{institute in head/foot}\insertshortinstitute
\end{beamercolorbox}%

\begin{beamercolorbox}[wd=.60\paperwidth,ht=2.25ex,dp=1ex,center]{title in head/foot}%
\usebeamerfont{title in head/foot}\insertshorttitle
\end{beamercolorbox}%

\begin{beamercolorbox}[wd=.20\paperwidth,ht=2.25ex,dp=1ex,right]{date in head/foot}%
\usebeamerfont{date in head/foot}\insertshortdate{}\hspace*{2em}
\insertframenumber{} / \inserttotalframenumber\hspace*{2ex}
\end{beamercolorbox}
}%
\vskip0pt%
}

\mode
<all>

% --------------------------------------------------- %
%                  Renew Commands                     %
% --------------------------------------------------- %

\apptocmd{\frame}{}{\justifying}{} % Allow optional arguments after frame.

\renewcommand{\arraystretch}{1.5} % Space between lines in table

\newcommand{\urlcolor}[1]{\textcolor{magenta}{#1}}
\newcommand{\cref}[2]{\urlcolor{\href{#1}{#2}}} % margenta href

\newcommand{\code}[1]{\codebox{\centering\texttt{#1}}}

% footnote whitout index number
\newcommand\blfootnote[1]{%
  \begingroup
  \renewcommand\thefootnote{}\footnote{#1}%
  \addtocounter{footnote}{-1}%
  \endgroup
}

% --------------------------------------------------- %
%                  Sections Frames                    %
% --------------------------------------------------- %
\AtBeginSection[]{
  \begin{frame}
  \vfill
  \centering
  \begin{beamercolorbox}[sep=6pt,center,shadow=true,rounded=true]{title}
    \usebeamerfont{title}\insertsectionhead\par%
  \end{beamercolorbox}
  \vfill
  \end{frame}
}

% --------------------------------------------------- %
%                        Tables                       %
% --------------------------------------------------- %

\newcolumntype{Y}{>{\raggedleft\arraybackslash}X}

\tcbset{tablered/.style={enhanced,
                         arc=0em,
                         fonttitle=\bfseries,
                         fontupper=\normalsize\sffamily,
                         colback=melon!100!white,
                         colframe=carnelian!70!black,
                         colbacktitle=carnelian!100!white,
                         coltitle=white,
                         center title}}

\tcbset{tableorange/.style={enhanced,
                            arc=0em,
                            fonttitle=\bfseries,
                            fontupper=\normalsize\sffamily,
                            colback=peach-orange!100!white,
                            colframe=orange-red!70!black,
                            colbacktitle=orange-red!100!white,
                            coltitle=white,
                            center title}}        
                         

\tcbset{tablegreen/.style={enhanced,
                           arc=0em,
                           fonttitle=\bfseries,
                           fontupper=\normalsize\sffamily,
                           colback=honeydew!100!white,
                           colframe=cadmiumgreen!70!black,
                           colbacktitle=cadmiumgreen!100!white,
                           coltitle=white,
                           center title}}
                         
\tcbset{tableblue/.style={enhanced,
                          arc=0em,
                          fonttitle=\bfseries,
                          fontupper=\normalsize\sffamily,
                          colback=aliceblue!100!white,
                          colframe=airforceblue!70!black,
                          colbacktitle=airforceblue!100!white,
                          coltitle=white,
                          center title}}

\tcbset{tableyellow/.style={enhanced,
                            arc=0em,
                            fonttitle=\bfseries,
                            fontupper=\normalsize\sffamily,
                            colback=pastelyellow!100!white,
                            colframe=uscgold!70!black,
                            colbacktitle=uscgold!100!white,
                            coltitle=white,
                            center title}}

\tcbset{tablebrown/.style={enhanced,
                           arc=0em,
                           fonttitle=\bfseries,
                           fontupper=\normalsize\sffamily,
                           colback=moccasin!100!white,
                           colframe=darkbrown!70!black,
                           colbacktitle=darkbrown!100!white,
                           coltitle=white,
                           center title}}
                           
\tcbset{tablepurple/.style={enhanced,
                            arc=0em,
                            fonttitle=\bfseries,
                            fontupper=\normalsize\sffamily,
                            colback=lightmauve!100!white,
                            colframe=purpleheart!70!black,
                            colbacktitle=purpleheart!100!white,
                            coltitle=white,
                            center title}}
                           
\tcbset{tablegrey/.style={enhanced,
                          arc=0em,
                          fonttitle=\bfseries,
                          fontupper=\normalsize\sffamily,
                          colback=lightgray!100!white,
                          colframe=cadetgrey!70!black,
                          colbacktitle=cadetgrey!100!white,
                          coltitle=white,
                          center title}}

\tcbset{tableblack/.style={enhanced,
                           arc=0em,
                           fonttitle=\bfseries,
                           fontupper=\normalsize\sffamily,
                           colback=white!100!white,
                           colframe=black!70!black,
                           colbacktitle=black!100!white,
                           coltitle=white,
                           center title}}
                         
% --------------------------------------------------- %
%                        Blocks                       %
% --------------------------------------------------- %
\setbeamertemplate{blocks}[rectangle]

\setbeamercolor*{block title}{
  fg=blockTitleTextColor,
  bg=normalTitleBlockColor}
\setbeamercolor*{block body}{
  fg=blockBodyTextColor,
  bg=normalBlockColor}

\setbeamercolor*{block title alerted}{
  fg=blockTitleTextColor,
  bg=alertTitleBlockColor}
\setbeamercolor*{block body alerted}{
  fg=blockBodyTextColor,
  bg=alertBlockColor}

\setbeamercolor*{block title example}{
  fg=blockTitleTextColor,
  bg=exampleTitleBlockColor}
\setbeamercolor*{block body example}{
  fg=blockBodyTextColor,
  bg=exampleBlockColor}

\setbeamerfont{block title}{size={}}

\AtBeginEnvironment{block}{%
  \setbeamercolor{itemize item}{fg=normalTitleBlockColor!70}
}
\AtBeginEnvironment{exampleblock}{%
  \setbeamercolor{itemize item}{fg=exampleTitleBlockColor!70}
}
\AtBeginEnvironment{alertblock}{%
  \setbeamercolor{itemize item}{fg=alertTitleBlockColor!70}
}

% --------------------------------------------------- %
%                         Boxes                       %
% --------------------------------------------------- %

\newcommand{\codebox}[1]{
\begin{center}
\begin{tcolorbox}[colback=mainColor2,
                  colframe=mainColor1,
                  arc=3mm, auto outer arc,
                  boxrule=1.5pt,fragile]
  #1
\end{tcolorbox}
\end{center}
}

\newcommand{\boxyellow}[1]{
\begin{center}
\fcolorbox{uscgold}{pastelyellow}{
\begin{minipage}{\textwidth}
#1
\end{minipage}
}
\end{center}
}

\newcommand{\boxpurple}[1]{
\begin{center}
\fcolorbox{purpleheart}{lightmauve}{
\begin{minipage}{\textwidth}
#1
\end{minipage}
}
\end{center}
}

\newcommand{\boxorange}[1]{
\begin{center}
\fcolorbox{orange-red}{peach-orange}{
\begin{minipage}{\textwidth}
#1
\end{minipage}
}
\end{center}
}

\newcommand{\boxbrown}[1]{
\begin{center}
\fcolorbox{darkbrown}{moccasin}{
\begin{minipage}{\textwidth}
#1
\end{minipage}
}
\end{center}
}

\newcommand{\boxgrey}[1]{
\begin{center}
\fcolorbox{cadetgrey}{lightgray}{
\begin{minipage}{\textwidth}
#1
\end{minipage}
}
\end{center}
}

\newcommand{\boxblue}[1]{
\begin{center}
\fcolorbox{airforceblue}{aliceblue}{
\begin{minipage}{\textwidth}
#1
\end{minipage}
}
\end{center}
}

\newcommand{\boxgreen}[1]{
\begin{center}
\fcolorbox{cadmiumgreen}{honeydew}{
\begin{minipage}{\textwidth}
#1
\end{minipage}
}
\end{center}
}

\newcommand{\boxblack}[1]{
\begin{center}
\fcolorbox{black}{white}{
\begin{minipage}{\textwidth}
#1
\end{minipage}
}
\end{center}
}

% --------------------------------------------------- %
%                      Listings 	                  %
% --------------------------------------------------- %
\definecolor{backcolour}{RGB}{245,245,245}
\definecolor{commentcolour}{RGB}{0,128,0}
\definecolor{keywordcolour}{RGB}{249,38,114}
\definecolor{stringcolour}{RGB}{255,102,0}

\renewcommand\lstlistingname{Algoritimo} 
\lstdefinestyle{mystyle}{
    backgroundcolor=\color{backcolour},   
    commentstyle=\color{commentcolour},
    keywordstyle=\color{keywordcolour}\bfseries,
    numberstyle=\tiny\color{black},
    stringstyle=\color{stringcolour},
    emphstyle=\color{red},
    basicstyle=\footnotesize,
    breakatwhitespace=false,         
    breaklines=true,                 
    captionpos=t,                    
    keepspaces=true,                 
    numbers=left,                    
    numbersep=5pt,                  
    showspaces=false,                
    showstringspaces=false,
    showtabs=false,                  
    tabsize=1
}


% \lstset
% {
%   literate=%
%   {0}{{{\color{CodeOrange}0}}}1
%   {1}{{{\color{CodeOrange}1}}}1
%   {2}{{{\color{CodeOrange}2}}}1
%   {3}{{{\color{CodeOrange}3}}}1
%   {4}{{{\color{CodeOrange}4}}}1
%   {5}{{{\color{CodeOrange}5}}}1
%   {6}{{{\color{CodeOrange}6}}}1
%   {7}{{{\color{CodeOrange}7}}}1
%   {8}{{{\color{CodeOrange}8}}}1
%   {9}{{{\color{CodeOrange}9}}}1
% }

\usepackage{pgfplots}
\pgfplotsset{compat=1.18}
\usepackage{tikz}
\usepackage{graphicx} % Figuras básicas
\usepackage{float} % Posicionamento preciso
\usepackage{caption}
\usepackage{subcaption} % Subfiguras
\usepackage{booktabs} % Tabelas profissionais
\usepackage{tabularx} % Para tabelas com largura ajustável
\usepackage{listings} % Inserção de código e algoritmos
\usepackage{listingsutf8}
% PERF: tikz removido do carregamento incondicional — é o pacote mais pesado
%       do conjunto (~1-2 s só para inicializar as bibliotecas de path/shapes).
%       Reative somente nos arquivos .tex que realmente desenham diagramas TikZ:
%       \usepackage{tikz}
\usepackage{enumitem} % Para personalizar listas
\usepackage{environ} % Para criar ambientes personalizados
\usepackage{etoolbox} % Para personalizar comandos
\usepackage{siunitx} % Para formatação de unidades e números
\usepackage{xstring} % Para manipulação de strings (útil para formatação de títulos)
\usepackage{textcase} % Para controle de caixa em títulos
\usepackage{xcolor} % Para cores personalizadas (opcional, para destaques)
\definecolor{ocre}{RGB}{29,152,66} 
\definecolor{chapterhead}{RGB}{14,69,31}
\colorlet{CHAPTERHEAD}{chapterhead}
% tocloft is for article/report-style ToC and defines \l@section etc.,
% which are not available in Beamer. Commented out to avoid fatal errors.
% \usepackage[titles]{tocloft}

% banco de dados para listas ordenadas (substituído: usa arquivos auxiliares)
% caixa temporária segura para medições de largura ao inserir elementos
\newsavebox{\inserirbox}
% largura do último elemento inserido (usada por \fonte para alinhar)
\newlength{\lastinserirwidth}
\setlength{\lastinserirwidth}{0pt}

\newcommand{\fonte}[1]{%
  \par\addvspace{0.5em}%
  % Se houver uma largura do último elemento, alinhar "Fonte:" à esquerda desse elemento
  \ifdim\lastinserirwidth>0pt
    \noindent\makebox[\linewidth][c]{\makebox[\lastinserirwidth][l]{\setstretch{1}\fontsize{10}{12}\selectfont Fonte: #1}}%
    % reset
    \setlength{\lastinserirwidth}{0pt}%
  \else
    {\setstretch{1}\noindent\fontsize{10}{12}\selectfont Fonte: #1\par}%
  \fi
}

\captionsetup{
  justification=centering,
  labelsep=endash,
  labelfont=bf
}

% Captions: fonte 10pt e espaçamento simples
\DeclareCaptionFont{capfont}{\setstretch{1}\fontsize{10}{12}\selectfont}
\captionsetup{font=capfont}

\newfloat{quadro}{htbp}{loq}
\floatname{quadro}{Quadro}
\newfloat{grafico}{htbp}{lgr}
\floatname{grafico}{Gráfico}
\newfloat{fluxograma}{htbp}{lfl}
\floatname{fluxograma}{Fluxograma}
\newfloat{pseudocodigo}{htbp}{lop}
\newfloat{saida}{htbp}{loo}
\floatname{pseudocodigo}{Pseudocódigo}
\floatname{saida}{Saída}
\newfloat{algoritmo}{htbp}{loa}
\floatname{algoritmo}{Algoritmo}
\floatstyle{plaintop}
\restylefloat{quadro}
\restylefloat{grafico}
\restylefloat{algoritmo}
\restylefloat{fluxograma}
\restylefloat{pseudocodigo}
\restylefloat{saida}

% ----------------------------------------
% D.2 — Estilos de listings (Pseudo, output, saidaoutput)
% ----------------------------------------

\lstdefinelanguage{Pseudo}{
  keywords={Entrada,Enquanto,FimEnquanto,Retorna,Se,Entao,Senão,Para,FimPara},
  sensitive=false,
  morecomment=[l]{//},
  morestring=[b]"%
}

\lstdefinelanguage{output}{
  keywords={Entrada,Variaveis,Saida},
  sensitive=true,
  morecomment=[l]{//},
  morestring=[b]"%
}

\lstdefinelanguage{Python}{
  sensitive=false,
  morecomment=[l]{//},
  morestring=[b]"%
}

\lstdefinestyle{saidaoutput}{%
  basicstyle=\ttfamily\scriptsize,% 
  columns=fixed,% 
  keepspaces=true,% 
  showstringspaces=false,
  breaklines=true,% 
  breakatwhitespace=true,% 
  postbreak=\mbox{\textcolor{gray}{$\hookrightarrow$}\ },% 
  frame=single,
  framesep=3pt,
  rulecolor=\color{black!30},
  backgroundcolor=\color{gray!6},
  numbers=none,
  xleftmargin=0pt,
  linewidth=\linewidth,% 
  aboveskip=0pt,
  belowskip=0pt,
  upquote=true% 
}

\lstdefinestyle{saidaoutputsmall}{%
  basicstyle=\ttfamily\scriptsize,%
  columns=fullflexible,%
  keepspaces=true,%
  showstringspaces=false,
  breaklines=true,% 
  breakatwhitespace=true,% 
  breakindent=0pt,% 
  postbreak=\mbox{\textcolor{gray}{$\hookrightarrow$}\ },% 
  frame=single,
  framesep=3pt,
  rulecolor=\color{black!30},
  backgroundcolor=\color{gray!6},
  numbers=none,
  xleftmargin=0pt,
  xrightmargin=0pt,
  linewidth=\dimexpr\textwidth-2\fboxsep-2\fboxrule\relax,% 
  aboveskip=0pt,
  belowskip=0pt,
  upquote=true%
}

% ----------------------------------------
% D.3 — Comandos de inserção (\inserirfigura, \inserirtabela, ...)
% ----------------------------------------

% \inserirtabela{Título da tabela}{tab:rotulo}{%
%   \begin{tabular}{c|c}
%     \hline
%     Coluna 1 & Coluna 2 \\
%     \hline
%     Dado 1 & Dado 2 \\
%     \hline
%   \end{tabular}
% }{\cite{roteiro}}

\newcommand{\inserirtabela}[4]{%
  \begin{table}[H]
    \centering
    \caption{#1}
    \label{#2}
    % colocar a tabela dentro de uma caixa para medir largura e alinhar a fonte à esquerda dessa caixa
    \sbox{\inserirbox}{#3}%
    \makebox[\linewidth][c]{\usebox{\inserirbox}}%
    \setlength{\lastinserirwidth}{\wd\inserirbox}%
    \par\addvspace{0.5em}%
    \noindent\makebox[\linewidth][c]{\makebox[\wd\inserirbox][l]{\setstretch{1}\fontsize{10}{12}\selectfont Fonte: #4}}%
  \end{table}
}

% \inserirfigura{width=0.5\textwidth}{montagem.png}{Exemplo de montagem de figura.}{\cite{autoria}}{fig:montagem}

\newcommand{\inserirfigura}[5][]{%
  \begin{figure}[H]
    \centering
    \caption{#3}
    \label{#5}
    % guardar a figura numa caixa para obter sua largura e alinhar a fonte à esquerda dessa figura
    \sbox{\inserirbox}{\includegraphics[#1]{\figuracaminho #2}}%
    \makebox[\linewidth][c]{\usebox{\inserirbox}}%
    \setlength{\lastinserirwidth}{\wd\inserirbox}%
    \par\addvspace{0.5em}%
    \noindent\makebox[\linewidth][c]{\makebox[\wd\inserirbox][l]{\setstretch{1}\fontsize{10}{12}\selectfont Fonte: #4}}%
  \end{figure}
}

% Helper para inserir fluxogramas (mesmo estilo de \inserirfigura)
\newcommand{\inserirfluxograma}[5][]{%
  \begin{fluxograma}[H]
    \centering
    \caption{#3}
    \label{#5}
    \sbox{\inserirbox}{\includegraphics[#1]{\figuracaminho #2}}%
    \makebox[\linewidth][c]{\usebox{\inserirbox}}%
    \setlength{\lastinserirwidth}{\wd\inserirbox}%
    \par\addvspace{0.5em}%
    \noindent\makebox[\linewidth][c]{\makebox[\wd\inserirbox][l]{\setstretch{1}\fontsize{10}{12}\selectfont Fonte: #4}}%
  \end{fluxograma}
}

% \inserirgrafico{width=0.5\textwidth}{montagem.png}{Exemplo de montagem de figura.}{\cite{autoria}}{fig:montagem}

\newcommand{\inserirgrafico}[5][]{%
  \begin{grafico}[H]
    \centering
    \caption{#3}
    \label{#5}
    \sbox{\inserirbox}{\includegraphics[#1]{\figuracaminho #2}}%
    \makebox[\linewidth][c]{\usebox{\inserirbox}}%
    \setlength{\lastinserirwidth}{\wd\inserirbox}%
    \par\addvspace{0.5em}%
    \noindent\makebox[\linewidth][c]{\makebox[\wd\inserirbox][l]{\setstretch{1}\fontsize{10}{12}\selectfont Fonte: #4}}%
  \end{grafico}
}

% \inserirquadro{Título do quadro}{quad:rotulo}{%
%   \begin{tabular}{|c|c|}
%     \hline
%     Coluna 1 & Coluna 2 \\
%     \hline
%     Dado 1 & Dado 2 \\
%     \hline
%   \end{tabular}
% }{\cite{autoria}}

\newcommand{\inserirquadro}[4]{%
  \begin{quadro}[H]
    \centering
    \caption{#1}
    \label{#2}
    \sbox{\inserirbox}{#3}%
    \makebox[\linewidth][c]{\usebox{\inserirbox}}%
    \setlength{\lastinserirwidth}{\wd\inserirbox}%
    \par\addvspace{0.5em}%
    \noindent\makebox[\linewidth][c]{\makebox[\wd\inserirbox][l]{\setstretch{1}\fontsize{10}{12}\selectfont Fonte: #4}}%
  \end{quadro}
}

\newcommand{\inserirelementografico}[6][]{%
  \begin{#2}[H]
    \centering
    \caption{#4}
    \label{#6}
    \sbox{\inserirbox}{\includegraphics[#1]{\figuracaminho #3}}%
    \makebox[\linewidth][c]{\usebox{\inserirbox}}%
    \setlength{\lastinserirwidth}{\wd\inserirbox}%
    \par\addvspace{0.5em}%
    \noindent\makebox[\linewidth][c]{\makebox[\wd\inserirbox][l]{\setstretch{1}\fontsize{10}{12}\selectfont Fonte: #5}}%
  \end{#2}
}

% Nota de rodapé (atalho)
\newcommand{\notarodape}[1]{\footnote{\setstretch{1}\fontsize{10}{12}\selectfont #1}}

% ----------------------------------------
% D.4 — Ambientes de código anotado (algoritmoenv, pseudocodenv, saidaenv)
% ----------------------------------------

% Listings configuration: UTF-8, Portuguese accents, non-italic comments
\lstset{
  basicstyle=\ttfamily\small,
  breaklines=true,
  showstringspaces=false,
  % inputencoding=utf8,
  extendedchars=true,
  commentstyle=\ttfamily\color{gray},
  keywordstyle=\color{blue}\bfseries,    % keywords bold blue
  stringstyle=\color{orange},
  captionpos=t,
  numbers=left,
  numberstyle=\tiny\color{gray},
  stepnumber=1,
  numbersep=6pt,
  frame=single,
  framesep=3pt,
  rulecolor=\color{black!60},
  backgroundcolor=\color{gray!2},
  tabsize=2,
  morecomment=[l][\color{gray}]{\#},
  literate={á}{{\'a}}1 {Á}{{\'A}}1
           {é}{{\'e}}1 {É}{{\'E}}1
           {í}{{\'i}}1 {Í}{{\'I}}1
           {ó}{{\'o}}1 {Ó}{{\'O}}1
           {ú}{{\'u}}1 {Ú}{{\'U}}1
           {ã}{{\~a}}1 {Ã}{{\~A}}1
           {õ}{{\~o}}1 {Õ}{{\~O}}1
           {â}{{\^a}}1 {Â}{{\^A}}1
           {ê}{{\^e}}1 {Ê}{{\^E}}1
           {ô}{{\^o}}1 {Ô}{{\^O}}1
           {ç}{{\c{c}}}1 {Ç}{{\c{C}}}1
}

% Ambientes que capturam blocos verbatim (lstlisting, etc.)
% Uso: \begin{algoritmoenv}{Título}{rotulo} ... \end{algoritmoenv}
\newenvironment{algoritmoenv}[2]{%
  \refstepcounter{algoritmo}%
  \par\begin{center}{\setstretch{1}\fontsize{10}{12}\selectfont\textbf{Algoritmo} \thealgoritmo\ -- #1 }\end{center}\label{#2}
  \begin{center}\begin{minipage}{\linewidth}%
    \setlength{\lastinserirwidth}{\linewidth}%
  \lstset{aboveskip=0pt,belowskip=0pt}%
}{%
  \end{minipage}\end{center}%
  \setlength{\lastinserirwidth}{\linewidth}%
}

% Pseudocódigo: \begin{pseudocodenv}{Título}{rotulo} ... \end{pseudocodenv}
\newenvironment{pseudocodenv}[2]{%
  \refstepcounter{pseudocodigo}%
  \par\begin{center}{\setstretch{1}\fontsize{10}{12}\selectfont\textbf{Pseudocódigo} \thepseudocodigo\ -- #1 }\end{center}\label{#2}\par
  \begin{center}\begin{minipage}{\linewidth}%
    \setlength{\lastinserirwidth}{\linewidth}%
  \lstset{aboveskip=0pt,belowskip=0pt}%
}{%
  \end{minipage}\end{center}%
  \setlength{\lastinserirwidth}{\linewidth}%
}

% Saída: \begin{saidaenv}{Título}{rotulo} ... \end{saidaenv}
\newenvironment{saidaenv}[2]{%
  \refstepcounter{saida}%
  \par\begin{center}{\setstretch{1}\fontsize{10}{12}\selectfont\textbf{Saída} \thesaida\ -- #1 }\end{center}\label{#2}
  \begin{center}\begin{minipage}{\linewidth}%
    \setlength{\lastinserirwidth}{\linewidth}%
  \lstset{aboveskip=0pt,belowskip=0pt}%
}{%
  \end{minipage}\end{center}%
  \setlength{\lastinserirwidth}{\linewidth}%
}

% ----------------------------------------
% D.5 — Captions avulsos (\algoritmocaption, \pseudocodocaption, \saidacaption)
% ----------------------------------------

% Simples para reutilizar \begin{lstlisting} e adicionar
% título rotulado acima e fonte abaixo do bloco de código.
% Uso:
%   \algoritmocaption{Título do algoritmo}{alg:rotulo}
%   \begin{lstlisting}[language=Python]
%   ... código ...
%   \end{lstlisting}
%   \algfonte{Elaboração própria}
\newcommand{\algoritmocaption}[2]{%
  \refstepcounter{algoritmo}% 
  \par\begin{center}\textbf{Algoritmo} \thealgoritmo\ -- #1 \end{center}\label{#2}\par
}

% Helper de pseudocódigo:
% Uso:
%  \pseudocodocaption{Título do pseudocódigo}{lst:rotulo}
%  \begin{lstlisting}[language=Pseudo]
%  ... código em texto ...
%  \end{lstlisting}
\providecommand{\pseudocodocaption}[2]{%
  \refstepcounter{pseudocodigo}%
  % \Pseudocodigos
  \par\begin{center}\textbf{Pseudocódigo} \thepseudocodigo\ -- #1 \end{center}\label{#2}\par
}

\providecommand{\saidacaption}[2]{%
  \refstepcounter{saida}% 
  % \Saidas
  \par\begin{center}\textbf{Saída} \thesaida\ -- #1 \end{center}\label{#2}\par
}

% Alíneas e subalíneas (estilo ABNT)
% - alíneas: a), b), c) com recuo pendente e pequeno espaço entre rótulo e texto
% - subalíneas: traço (-) alinhado como nível interno
\newlist{alineas}{enumerate}{1}
\setlist[alineas]{
  label=\alph*),
  ref=\alph*),
  % queremos que a letra indicativa fique recuada em relação à margem esquerda
  % e que o texto comece exatamente a 1.25cm. Para isso usamos `labelindent`
  % para recuar o rótulo e calculamos `labelwidth` como o espaço restante.
  labelindent=1.25cm,% rótulo começa onde o parágrafo inicia (parindent)
  % usar o espaço interpala literal da fonte (um espaço entre palavras)
  labelsep=\fontdimen2\font,
  labelwidth=1.25em,% largura da caixa do rótulo (suficiente para "a)")
  leftmargin=\dimexpr1.25cm+1.25em+\fontdimen2\font\relax,% início do texto: labelindent+labelwidth+labelsep
  itemsep=0pt,
  topsep=0pt,
  parsep=0pt,
  partopsep=0pt,
  align=left,
  font=\normalfont
}

\newlist{subalineas}{itemize}{1}
\setlist[subalineas]{
  label=--, % travessão (em-dash)
  ref=--,
  % posicionar o travessão exatamente abaixo da primeira letra da alínea (1.25cm)
  labelindent=0cm,% desloca a caixa do rótulo para 1.25cm da margem
  labelwidth=1.25em,% largura da caixa do rótulo (suficiente para o travessão)
  % usar um único espaço literal entre o rótulo e o texto
  labelsep=\fontdimen2\font,% um espaço entre travessão e início do texto da subalínea
  leftmargin=\dimexpr1.25em+\fontdimen2\font\relax,% início do texto: labelwidth+labelsep
  itemsep=0pt,
  topsep=0pt,
  parsep=0pt,
  partopsep=0pt,
  align=left,
  font=\normalfont
}

% Subsubalíneas (nível adicional)
% - mesmo estilo das alíneas e subalíneas; símbolo diferente e recuo adequado
\newlist{subsubalineas}{itemize}{1}
\setlist[subsubalineas]{
  label=\textbullet, % marcador tipo bullet
  ref=\textbullet,
  % pequeno deslocamento para diferenciar do nível de subalíneas
  labelindent=0.5em,
  labelwidth=1.25em,
  % usar um único espaço literal entre o marcador e o texto
  labelsep=\fontdimen2\font,
  leftmargin=\dimexpr1.25em+\fontdimen2\font\relax, % começa um pouco mais à direita que subalíneas
  itemsep=0pt,
  topsep=0pt,
  parsep=0pt,
  partopsep=0pt,
  align=left,
  font=\normalfont
}


\usepackage{amsmath,amsfonts,amssymb,amsthm} 

\newcommand{\intoo}[2]{\mathopen{]}#1\,;#2\mathclose{[}}
\newcommand{\ud}{\mathop{\mathrm{{}d}}\mathopen{}}
\newcommand{\intff}[2]{\mathopen{[}#1\,;#2\mathclose{]}}
\renewcommand{\qedsymbol}{$\blacksquare$}
\newtheorem{notation}{Notação}[section]

\makeatletter
\newtheoremstyle{ocrenumbox}% 
{0pt}% 
{0pt}% 
{\normalfont}% 
{}% 
{\small\bf\sffamily\color{ocre}}% 
{\;}% 
{0.25em}% 
{\small\sffamily\color{ocre}\thmname{#1}\nobreakspace\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}% 
\thmnote{\nobreakspace\the\thm@notefont\sffamily\bfseries\color{black}---\nobreakspace#3.}\par\smallskip} % 

\newtheoremstyle{blacknumex}% 
{5pt}% 
{5pt}% 
{\normalfont}% 
{} % 
{\small\bf\sffamily}% 
{\;}% 
{0.25em}% 
{\small\sffamily{\tiny\ensuremath{\blacksquare}}\nobreakspace\thmname{#1}\nobreakspace\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}% 
\thmnote{\nobreakspace\the\thm@notefont\sffamily\bfseries---\nobreakspace#3.}\par\smallskip}% 

\newtheoremstyle{blacknumbox} % 
{0pt}% 
{0pt}% 
{\normalfont}% 
{}% 
{\small\bf\sffamily}% 
{\;}% 
{0.25em}% 
{\small\sffamily\thmname{#1}\nobreakspace\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}% 
\thmnote{\nobreakspace\the\thm@notefont\sffamily\bfseries---\nobreakspace#3.}\par\smallskip}% 

\newtheoremstyle{ocrenum}% 
{5pt}% 
{5pt}% 
{\normalfont}%
{}% 
{\small\bf\sffamily\color{ocre}}% 
{\;}% 
{0.25em}%
{\small\sffamily\color{ocre}\thmname{#1}\nobreakspace\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}% 
\thmnote{\nobreakspace\the\thm@notefont\sffamily\bfseries\color{black}---\nobreakspace#3.}\par\smallskip} %
\newtheoremstyle{rednum}% 
{5pt}% 
{5pt}% 
{\normalfont}%
{}% 
{\small\bf\sffamily\color{red}}% 
{\;}% 
{0.25em}%
{\small\sffamily\color{red}\thmname{#1}\nobreakspace\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}% 
\thmnote{\nobreakspace\the\thm@notefont\sffamily\bfseries\color{black}---\nobreakspace#3.}\par\smallskip} %
\makeatother

% Theorem-like declarations with targeted heading colors
\theoremstyle{blacknumbox}
\newtheorem{theoremeT}{Teorema}[section]

% Exercises keep the 'ocre' (green) heading
\theoremstyle{ocrenumbox}
\newtheorem{exerciseT}{Exercício}[section]

% Examples in neutral (black) style
\theoremstyle{blacknumex}

% Respostas use red headings
\theoremstyle{rednum}
\newtheorem{respostaT}{Resposta}[section]

\theoremstyle{blacknumbox}
\newtheorem{vocabulary}{Vocabulário}[section]
\newtheorem{definitionT}{Definição}[section]
\newtheorem{observationT}{Observação}[section]
% Ensure these use black headings (not green)
\theoremstyle{blacknumbox}
\newtheorem{proposition}{Proposição}[section]
\newtheorem{axiomT}{Axioma}[section]
\newtheorem{lemmaT}{Lema}[section]
\newtheorem{conjectureT}{Conjectura}[section]


\RequirePackage[framemethod=default]{mdframed} 

\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{tBox}

% Problem box: same background but no border (linewidth=0pt)
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=gray!6,linewidth=0pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{problemBox}

% Problem box (bordered, white background)
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=white,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{problemBoxBorder}

% Exercise boxes: bordered white and borderless gray
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=white,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{exerciseBoxBorder}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=gray!6,linewidth=0pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{exerciseBoxNoBorder}

\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{eBox}

\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{dBox} 

\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{cBox}

% Distinct boxes for theorem-like environments (sober, professional)
% Unified sober boxes (thin black border, gray background)
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{theoBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{lemmaBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{axiomBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=3pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=6pt,innerbottommargin=6pt]{exampleBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{corolBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{propBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{conjBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=green!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{demoBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=3pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=6pt,innerbottommargin=6pt]{defBox}
% Attention / Important keep distinct backgrounds
% set 'Atenção' to yellow and 'Importante' to red (sober tones)
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=yellow!20,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{atencaoBox}
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=red!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{importanteBox}
\newenvironment{atencao}{%
	\begin{atencaoBox}%
	\noindent\textbf{Atenção}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{atencaoBox}%
}

\newenvironment{importante}{%
	\begin{importanteBox}%
	\noindent\textbf{Importante}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{importanteBox}%
}

\newenvironment{axioma}[1]{%
	\begin{axiomBox}%
	\refstepcounter{axiomT}%
	\noindent\textbf{Axioma \theaxiomT\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{axiomBox}%
}
\newenvironment{lema}[1]{%
	\begin{lemmaBox}%
	\refstepcounter{lemmaT}%
	\noindent\textbf{Lema \thelemmaT\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{lemmaBox}%
}
\newenvironment{proposicao}[1]{%
	\begin{propBox}%
	\refstepcounter{proposition}%
	\noindent\textbf{Proposição \theproposition\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{propBox}%
}
\newenvironment{conjectura}[1]{%
	\begin{tBox}%
	\refstepcounter{conjectureT}%
	\noindent\textbf{Conjectura \theconjectureT\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{tBox}%
}

\newenvironment{definicao}[1]{%
	\begin{defBox}%
	\refstepcounter{definitionT}%
	\noindent\textbf{Definição \thedefinitionT\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{defBox}%
}

% --- Activity list box and problem linking helpers ---
% Box for activity lists (gray background, header only)
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=gray!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt]{listaAtBox}

% listaatividade (singular) and listatividades (plural alias)
\newenvironment{listaatividade}[1]{%
	\begin{listaAtBox}%
	\noindent\textbf{#1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{listaAtBox}%
}
\newenvironment{listatividades}[1]{% alias
	\begin{listaAtBox}%
	\noindent\textbf{#1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{listaAtBox}%
}

% Problema <-> Resposta linking: store a problem label before the environment
\providecommand{\nexproblemlabel}{}
\newcommand{\problemlabellink}[1]{%
	\gdef\nexproblemlabel{#1}%
	\StrSubstitute{#1}{:}{-}[\@tmpa]%
	\StrSubstitute{\@tmpa}{.}{-}[\@tmpb]%
	\gdef\nexproblemsanitized{\@tmpb}%
}

% Desafio: independent label/counter and linking helpers
\providecommand{\nexdesafiolabel}{}
\newcounter{desafio}[section]
\renewcommand{\thedesafio}{\envprefixSection.\arabic{desafio}}
\newcommand{\desafiolabellink}[1]{%
	\gdef\nexdesafiolabel{#1}%
	\StrSubstitute{#1}{:}{-}[\@tmpa]%
	\StrSubstitute{\@tmpa}{.}{-}[\@tmpb]%
	\gdef\nexdesafiosanitized{\@tmpb}%
}

% Redefine problem environment to include label and a link to the corresponding answer (ans:<label>)
% Accept an optional title argument in square brackets (LaTeX theorem style)
\renewenvironment{problem}[1][]{% optional argument
	\begin{problemBox}%
	\refstepcounter{problem}%
	\ifx\nexproblemlabel\@empty\else\phantomsection\label{\nexproblemlabel}\fi%
	\noindent\textbf{Problema \theproblem\ \ifx\relax#1\relax\else#1\fi}%
	\ifx\nexproblemlabel\@empty\else\hfill\hyperref[ans:\nexproblemlabel]{\(\square\)}\gdef\nexproblemlabel{}\fi%
	\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{problemBox}%
}

% Bordered problem environment (white background, visible border)
\newenvironment{problemBorder}[1][]{%
	\begin{problemBoxBorder}%
	\refstepcounter{problem}%
	\ifx\nexproblemlabel\@empty\else\phantomsection\label{\nexproblemlabel}\fi%
	\noindent\textbf{Problema \theproblem\ \ifx\relax#1\relax\else#1\fi}%
	\ifx\nexproblemlabel\@empty\else\hfill\hyperref[ans:\nexproblemlabel]{\(\square\)}\gdef\nexproblemlabel{}\fi%
	\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{problemBoxBorder}%
}

% Desafio (alias to problem) and bordered variant
\newenvironment{desafio}[1][]{%
	\begin{problemBox}%
	\refstepcounter{desafio}%
	\ifx\nexdesafiolabel\@empty\else\phantomsection\label{\nexdesafiolabel}\fi%
	\noindent\textbf{Desafio \thedesafio\ \ifx\relax#1\relax\else#1\fi}%
	\ifx\nexdesafiolabel\@empty\else\hfill\hyperref[ans:\nexdesafiolabel]{\(\square\)}\gdef\nexdesafiolabel{}\fi%
	\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{problemBox}%
}

\newenvironment{desafioBorder}[1][]{%
	\begin{problemBoxBorder}%
	\refstepcounter{desafio}%
	\ifx\nexdesafiolabel\@empty\else\phantomsection\label{\nexdesafiolabel}\fi%
	\noindent\textbf{Desafio \thedesafio\ \ifx\relax#1\relax\else#1\fi}%
	\ifx\nexdesafiolabel\@empty\else\hfill\hyperref[ans:\nexdesafiolabel]{\(\square\)}\gdef\nexdesafiolabel{}\fi%
	\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{problemBoxBorder}%
}

\newenvironment{teorema}[1]{%
    \begin{theoBox}%
    \refstepcounter{theoremeT}%
    \noindent\textbf{Teorema \thetheoremeT\ #1}\par\smallskip\ignorespaces
}{%
    \par\smallskip\end{theoBox}%
}
% Exercise environment: uses the exerciseT counter and allows linking via \exerciselabellink
% Exercise: default is no-border gray box (matching problem style)
\newenvironment{exercise}[1][]{%
	\begin{exerciseBoxNoBorder}%
	\refstepcounter{exerciseT}%
	\ifx\nextexerciselabel\@empty\else\phantomsection\label{\nextexerciselabel}\fi%
	\noindent\textbf{Exercício \theexerciseT\ \ifx\relax#1\relax\else#1\fi}%
	\ifx\nextexerciselabel\@empty\else\hfill\hyperref[ans:\nextexerciselabel]{\(\square\)}\gdef\nextexerciselabel{}\fi%
	\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{exerciseBoxNoBorder}%
}

% Bordered exercise (white background with border)
\newenvironment{exerciseBorder}[1][]{%
	\begin{exerciseBoxBorder}%
	\refstepcounter{exerciseT}%
	\ifx\nextexerciselabel\@empty\else\phantomsection\label{\nextexerciselabel}\fi%
	\noindent\textbf{Exercício \theexerciseT\ \ifx\relax#1\relax\else#1\fi}%
	\ifx\nextexerciselabel\@empty\else\hfill\hyperref[ans:\nextexerciselabel]{\(\square\)}\gdef\nextexerciselabel{}\fi%
	\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{exerciseBoxBorder}%
}
\newenvironment{corolario}[1]{%
	\begin{corolBox}%
	\refstepcounter{corollaryT}%
	\noindent\textbf{Corolário \thecorollaryT\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{corolBox}%
}

\newenvironment{exemplo}[1]{%
	\begin{exampleBox}%
	\refstepcounter{exampleT}%
	\noindent\textbf{Exemplo \theexampleT\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{exampleBox}%
}
\newenvironment{observacao}[1]{%
	\begin{corolBox}%
	\refstepcounter{observationT}%
	\noindent\textbf{Observação \theobservationT\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{corolBox}%
}
% Redefine prova to show a bold title line 'Demonstração' and share demoBox styling
\newenvironment{prova}{%
	\begin{demoBox}%
	\noindent\textbf{Demonstração}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{demoBox}%
}
\newenvironment{resposta}[1]{%
	\begin{theoBox}%
	\refstepcounter{respostaT}%
	\noindent\textbf{Resposta {\color{red}\therespostaT}\ #1}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{theoBox}%
}

\newcommand{\exerciselabellink}[1]{% 
	\gdef\nextexerciselabel{#1}
	\StrSubstitute{#1}{:}{-}[\@tmpa]
	\StrSubstitute{\@tmpa}{.}{-}[\@tmpb]%
	\gdef\nextexercisesanitized{\@tmpb}% 
}

\newenvironment{respostaTo}[1]{%
	\begin{tBox}%
	\phantomsection\label{ans:#1}
	\noindent\textbf{\color{red}Resposta~{\hyperref[#1]{\ref*{#1}}}}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{tBox}%
}

% Saiba Mais box (informational)
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=blue!6,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{saibaMaisBox}
\newenvironment{saibamais}{%
	\begin{saibaMaisBox}%
	\noindent\textbf{Saiba mais}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{saibaMaisBox}%
}

% Generic user-controlled box: \begin{generico}{Prefixo}{Título}
\newenvironment{generico}[2]{%
	\begin{tBox}%
	\noindent\textbf{#1\ #2}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{tBox}%
}

% Resolução: título centrado, em negrito, linkado ao problema/questao/desafio
\newmdenv[skipabove=8pt,skipbelow=8pt,backgroundcolor=white,linecolor=black,linewidth=0.8pt,roundcorner=4pt,innerleftmargin=10pt,innerrightmargin=8pt,innertopmargin=7pt,innerbottommargin=7pt,leftmargin=0cm,rightmargin=0cm]{resolucaoBox}
\newenvironment{resolucao}[1]{%
	\begin{resolucaoBox}%
	\phantomsection\label{res:#1}% anchor for the resolution
	% detect label prefix to determine type (Desafio/Problema/Exercício)
	\def\resotype{}%
	\IfBeginWith{#1}{des:}{\def\resotype{Desafio}}{%
		\IfBeginWith{#1}{prob:}{\def\resotype{Problema}}{%
			\IfBeginWith{#1}{ex:}{\def\resotype{Exercício}}{}%
		}%
	}%
	\noindent\begin{center}\textbf{\hyperref[#1]{Resolução\ifx\resotype\@empty\else\ do~\resotype\fi~\ref*{#1}}}\end{center}\par\smallskip\ignorespaces
}{%
	\par\smallskip\end{resolucaoBox}%
}