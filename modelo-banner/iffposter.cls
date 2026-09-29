\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{iffposter}[2026/05/30 IFFBJI XIV MOSTRA CONHECIMENTO]

% ==========================================
% DEFINIÇÃO DE OPÇÕES DA CLASSE
% ==========================================
\newif\if@posterMaior \@posterMaiorfalse
\DeclareOption{maior}{\@posterMaiortrue} 
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax

% Carregamos sempre 20pt para evitar o fallback de erro para 10pt do extarticle
\LoadClass[20pt]{extarticle}

% ==========================================
% PACOTES ESSENCIAIS
% ==========================================
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[english, brazilian]{babel} 
\RequirePackage{csquotes}
\RequirePackage{lmodern} 
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{eso-pic}
\RequirePackage{amsmath}
\RequirePackage{multicol}
\RequirePackage[hypcap=false, labelfont=bf]{caption} 
\RequirePackage{booktabs}
\RequirePackage{tcolorbox}
\RequirePackage{tabularx}
\RequirePackage{xparse}
\RequirePackage{etoolbox} 
\RequirePackage{anyfontsize} % Essencial para forçar o 25pt

% ==========================================
% CONFIGURAÇÃO DO HYPERREF E ABNTEX2CITE
% ==========================================
\RequirePackage{orcidlink}
\RequirePackage{hyperref} 
\hypersetup{hidelinks} 

\newcommand{\feh}{[Fe/H]}
\newcommand{\mgfe}{[Mg/Fe]}
\newcommand{\teff}{$T_{\text{eff}}$}
\newcommand{\logg}{$\log g$}
\newcommand{\sel}{s$^{-1}$}
\newcommand{\estrela}{$\bigstar$s }

\RequirePackage[alf, abnt-emphasize=bf, abnt-etal-list=4, abnt-etal-text=emph]{abntex2cite} 

% --- Macros de Astronomia ---
\def\aj{AJ} \def\araa{ARA\&A} \def\apj{ApJ} \def\apjl{ApJ} \def\apjs{ApJS} \def\apss{Ap\&SS}
\def\aap{A\&A} \def\aapr{A\&A~Rev.} \def\aaps{A\&AS} \def\mnras{MNRAS} \def\pasp{PASP}
\def\pasj{PASJ} \def\pasa{PASA} \def\qjras{QJRAS} \def\nat{Nature}

% ==========================================
% CORES PADRÃO E HELPERS DO USUÁRIO
% ==========================================
\definecolor{PosterGreen}{RGB}{31,117,80}

\colorlet{mainCol}{white}          
\colorlet{TextCol}{black}          
\colorlet{BoxCol}{PosterGreen}     
\colorlet{SectionCol}{white}       

\newcommand{\setSectionBoxColor}[1]{\colorlet{BoxCol}{#1}}
\newcommand{\setSectionTextColor}[1]{\colorlet{SectionCol}{#1}}
\newcommand{\setBgColor}[1]{\colorlet{mainCol}{#1}}
\newcommand{\setTextColor}[1]{\colorlet{TextCol}{#1}}

% ==========================================
% VARIÁVEIS DE DIMENSÕES E FONTES
% ==========================================
\setlength{\parskip}{\baselineskip}

\newlength{\headerH}
\newlength{\footerH} 
\newlength{\footerOffset}
\setlength{\footerOffset}{0.5cm} 

\newif\if@showheader \@showheadertrue
\newif\if@showfooter \@showfootertrue
\newcommand{\noheader}{\@showheaderfalse}
\newcommand{\nofooter}{\@showfooterfalse}

\newcommand{\@headerimg}{}
\newcommand{\@footerimg}{}
\newcommand{\setheader}[1]{\renewcommand{\@headerimg}{#1}}
\newcommand{\setfooter}[1]{\renewcommand{\@footerimg}{#1}}

\newcommand{\@titlefont}{}
\newcommand{\@authorfont}{}
\newcommand{\@instfont}{}
\newcommand{\@secfont}{}

\newcommand{\settitlefont}[1]{\renewcommand{\@titlefont}{#1}}
\newcommand{\setauthorfont}[1]{\renewcommand{\@authorfont}{#1}}
\newcommand{\setinstfont}[1]{\renewcommand{\@instfont}{#1}}

\newcommand{\@bibfont}{}
\newcommand{\setbibfont}[1]{\renewcommand{\@bibfont}{#1}}

% ==========================================
% LÓGICA DE VALORES PADRÃO E ESCALA DE FONTES
% ==========================================
\if@posterMaior
    % Força a escala das fontes do texto geral a partir de 25pt
    \renewcommand{\normalsize}{\fontsize{25}{30}\selectfont}
    \renewcommand{\large}{\fontsize{30}{36}\selectfont}
    \renewcommand{\Large}{\fontsize{35}{42}\selectfont}
    \renewcommand{\LARGE}{\fontsize{40}{48}\selectfont}
    \renewcommand{\huge}{\fontsize{50}{60}\selectfont}
    \renewcommand{\Huge}{\fontsize{65}{75}\selectfont}
    
    \setlength{\headerH}{10cm} 
    \setlength{\footerH}{8cm}  
    \setlength{\columnsep}{1cm} 
    \setlength{\columnseprule}{1pt}
    
    \settitlefont{\fontsize{65}{75}\bfseries}
    \setauthorfont{\fontsize{40}{50}\selectfont}
    \setinstfont{\fontsize{30}{40}\selectfont}
    \renewcommand{\@secfont}{\fontsize{25}{35}\bfseries}
    \setbibfont{\fontsize{18}{22}\selectfont} % Tamanho reduzido proporcional ao A0
    \geometry{paperwidth=90cm, paperheight=120cm} 
\else
    \setlength{\headerH}{5cm} 
    \setlength{\footerH}{5cm}  
    \setlength{\columnsep}{1cm} 
    \setlength{\columnseprule}{1pt}
    
    \settitlefont{\huge\bfseries}
    \setauthorfont{\Large}
    \setinstfont{\Large}
    \renewcommand{\@secfont}{\large\bfseries}
    \setbibfont{\small} % Tamanho reduzido proporcional ao A0
    \geometry{paperwidth=70cm, paperheight=100cm} 
\fi

\pagestyle{empty}

% --- 1. Crie o comando para receber as 3 imagens ---
\def\@footerimgA{}
\def\@footerimgB{}
\def\@footerimgC{}

\newcommand{\setfooterimgs}[3]{%
    \def\@footerimgA{#1}%
    \def\@footerimgB{#2}%
    \def\@footerimgC{#3}%
}

% ==========================================
% REAJUSTE DINÂMICO INTELIGENTE 
% ==========================================
\AtBeginDocument{
    \pagecolor{mainCol}
    \color{TextCol}
    
    % FORÇA AS LEGENDAS A USAREM O MESMO TAMANHO DO TEXTO
    \DeclareCaptionLabelSeparator{travessao}{~---~}
    
    % --- CORREÇÃO: CAPTION INTELIGENTE (Centralizado pequeno, justificado longo) ---
    \captionsetup{
      format=plain,
      justification=centerlast, 
      singlelinecheck=true, % <--- Isso faz a mágica acontecer perfeitamente
      labelsep=travessao, 
      labelfont=bf
    }
    
    \DeclareCaptionFont{capfont}{\setstretch{1}}
    \captionsetup{font=capfont}
    
    % headheight e headsep zerados removem o espaço fantasma padrão do LaTeX.
    % O respiro cravado é de apenas 0.2cm após a imagem.
    \newgeometry{
        headheight=0pt, headsep=0pt,
        left=2cm, right=2cm,
        top=\if@showheader \dimexpr\headerH + 2cm\relax \else 2cm\fi,
        bottom=\if@showfooter \dimexpr\footerH + \footerOffset + 2cm\relax \else 2cm\fi
    }

    \AddToShipoutPictureBG*{
        \if@showheader
            \ifdefempty{\@headerimg}{}{%
                \AtPageUpperLeft{\put(0, -\headerH){\includegraphics[width=\paperwidth, height=\headerH, keepaspectratio=false]{\@headerimg}}}
            }%
        \fi
        % \if@showfooter
        %     \ifdefempty{\@footerimg}{}{%
        %         \newlength{\@tmpFWidth}\setlength{\@tmpFWidth}{\paperwidth}\addtolength{\@tmpFWidth}{-2\footerOffset}
        %         \newlength{\@tmpFHeight}\setlength{\@tmpFHeight}{\footerH}\addtolength{\@tmpFHeight}{-2\footerOffset}
        %         \AtPageLowerLeft{\put(\footerOffset, \footerOffset){\parbox[b][\@tmpFHeight][c]{\@tmpFWidth}{\centering\includegraphics[width=\@tmpFWidth, height=\@tmpFHeight, keepaspectratio]{\@footerimg}}}}
        %     }%
        % \fi
        \if@showfooter
    \ifdefempty{\@footerimgA}{}{%
        \newlength{\@tmpFWidth}\setlength{\@tmpFWidth}{\paperwidth}\addtolength{\@tmpFWidth}{-2\footerOffset}%
        \newlength{\@tmpFHeight}\setlength{\@tmpFHeight}{\footerH}\addtolength{\@tmpFHeight}{-2\footerOffset}%
        \AtPageLowerLeft{%
            \put(\footerOffset, \footerOffset){%
                \parbox[b][\@tmpFHeight][c]{\@tmpFWidth}{%
                    \hspace*{\fill}% % Empurra o grupo para o centro (esquerda)
                    \includegraphics[height=\@tmpFHeight, keepaspectratio]{\@footerimgA}%
                    \ifdefempty{\@footerimgB}{}{%
                        \hfill% % Cria espaço elástico dinâmico apenas se B existir
                        \includegraphics[height=\@tmpFHeight, keepaspectratio]{\@footerimgB}%
                    }%
                    \ifdefempty{\@footerimgC}{}{%
                        \hfill% % Cria espaço elástico dinâmico apenas se C existir
                        \includegraphics[height=\@tmpFHeight, keepaspectratio]{\@footerimgC}%
                    }%
                    \hspace*{\fill}% % Empurra o grupo para o centro (direita)
                }%
            }%
        }%
    }%
\fi
    }
}

% ==========================================
% SISTEMA DE LOGOS E MAKETITLE
% ==========================================
\newcommand{\@lefttoplogo}{} \newcommand{\@righttoplogo}{}
\newcommand{\@leftbottomlogo}{} \newcommand{\@rightbottomlogo}{}
\newcommand{\@ltscale}{0.9} \newcommand{\@rtscale}{0.9} \newcommand{\@lbscale}{0.9} \newcommand{\@rbscale}{0.9}

\newcommand{\lefttoplogo}[2][0.9]{\renewcommand{\@ltscale}{#1}\renewcommand{\@lefttoplogo}{#2}}
\newcommand{\righttoplogo}[2][0.9]{\renewcommand{\@rtscale}{#1}\renewcommand{\@righttoplogo}{#2}}
\newcommand{\leftbottomlogo}[2][0.9]{\renewcommand{\@lbscale}{#1}\renewcommand{\@leftbottomlogo}{#2}}
\newcommand{\rightbottomlogo}[2][0.9]{\renewcommand{\@rbscale}{#1}\renewcommand{\@rightbottomlogo}{#2}}
\newcommand{\noleftbottomlogo}{\renewcommand{\@leftbottomlogo}{}}
\newcommand{\norightbottomlogo}{\renewcommand{\@rightbottomlogo}{}}
\newcommand{\nolefttoplogo}{\renewcommand{\@lefttoplogo}{}}
\newcommand{\norighttoplogo}{\renewcommand{\@righttoplogo}{}}

\newcommand{\@institute}{}
\newcommand{\institute}[1]{\renewcommand{\@institute}{#1}}
\newcommand{\inst}[1]{\textsuperscript{#1}} 

\renewcommand{\maketitle}{
    \vspace*{-1cm}
    \noindent
    % Define larguras base
    \def\@leftwidth{0.18}%
    \def\@rightwidth{0.18}%
    % Zera lado esquerdo se sem logos
    \ifdefempty{\@lefttoplogo}{
        \ifdefempty{\@leftbottomlogo}{\def\@leftwidth{0}}{}
    }{}
    % Zera lado direito se sem logos
    \ifdefempty{\@righttoplogo}{
        \ifdefempty{\@rightbottomlogo}{\def\@rightwidth{0}}{}
    }{}
    % Largura central = o que sobra
    \pgfmathsetmacro{\@midwidth}{1 - \@leftwidth - \@rightwidth}%
    % Coluna esquerda (real ou fantasma simétrico ao direito)
    \begin{minipage}[c]{\@leftwidth\textwidth}
        \centering
        \ifdefempty{\@lefttoplogo}{}{\IfFileExists{\@lefttoplogo}{\includegraphics[width=\@ltscale\linewidth, keepaspectratio]{\@lefttoplogo}\par}{}}
        \ifdefempty{\@leftbottomlogo}{}{\IfFileExists{\@leftbottomlogo}{\vspace{0.8cm}\includegraphics[width=\@lbscale\linewidth, keepaspectratio]{\@leftbottomlogo}}{}}
    \end{minipage}%
    % Coluna central
    \begin{minipage}[c]{\@midwidth\textwidth}
        \begin{center}
            {\color{TextCol} \@titlefont \@title \par} \vspace{0.5cm}
            {\color{TextCol} \@authorfont \@author \par} \vspace{0.3cm}
            {\color{TextCol} \@instfont \@institute \par}
        \end{center}
    \end{minipage}%
    % Coluna direita (real ou fantasma simétrico ao esquerdo)
    \begin{minipage}[c]{\@rightwidth\textwidth}
        \centering
        \ifdefempty{\@righttoplogo}{}{\IfFileExists{\@righttoplogo}{\includegraphics[width=\@rtscale\linewidth, keepaspectratio]{\@righttoplogo}\par}{}}
        \ifdefempty{\@rightbottomlogo}{}{\IfFileExists{\@rightbottomlogo}{\vspace{0.8cm}\includegraphics[width=\@rbscale\linewidth, keepaspectratio]{\@rightbottomlogo}}{}}
    \end{minipage}%
    \vspace{1cm}
}

% ============================================================
% Configuração de listas para banner
% ============================================================
\RequirePackage{enumitem}

\setlist{
    topsep=0.3em,
    partopsep=0pt,
    parsep=0pt,
    itemsep=0.2em,
    leftmargin=1.5em,
}

\setlist[itemize]{
    label={\color{TextCol}\textbullet},
}

\setlist[itemize,2]{
    label={\color{TextCol}\textendash},
    leftmargin=1.2em,
}

\setlist[itemize,3]{
    label={\color{TextCol}\textperiodcentered},
    leftmargin=1.2em,
}

\setlist[enumerate]{
    label={\color{TextCol}\arabic*.},
}

\setlist[enumerate,2]{
    label={\color{TextCol}\alph*.},
    leftmargin=1.2em,
}

\setlist[enumerate,3]{
    label={\color{TextCol}\roman*.},
    leftmargin=1.2em,
}

% ==========================================
% SEÇÕES, IMAGENS E TABELAS
% ==========================================
\RenewDocumentCommand{\section}{s m}{
    \refstepcounter{section}
    \vspace{0.25em} % Respiro antes da caixa (separa do texto/imagem anterior)
    \begin{tcolorbox}[colback=BoxCol, colframe=BoxCol, coltext=SectionCol, arc=5mm, boxrule=5pt, left=10pt, right=10pt, top=10pt, bottom=10pt, halign=center, fontupper=\@secfont]
        \IfBooleanTF{#1}{#2}{\thesection.\hspace{0.5em}#2}
    \end{tcolorbox}
    \vspace*{0.25em} % Respiro DEPOIS da caixa (impede a sobreposição no texto)
}


% ==========================================
% HELPERS DE IMAGEM E TABELA
% ==========================================
\newcommand{\inserirfigura}[5][0.9\columnwidth]{
%\vspace{-1em}
\begin{center}
    \captionof{figure}{#3}
    \label{#5}
    \includegraphics[width=#1]{#2}
    % Verifica se o campo de fonte não está vazio
    \ifstrempty{#4}{}{%
        \vspace{0.15em} \\
        {\color{TextCol}\small \textbf{Fonte:} #4}%
    }
\end{center}
\vspace{-1em}
}

\newcommand{\inserirtabela}[5]{
        \begin{center}
        \captionof{table}{#1}
        \label{#5}
        \vspace{0.25em}
        \begin{tabular}{#2} 
            \toprule
            #3
            \bottomrule
        \end{tabular}
        % Verifica se o campo de fonte não está vazio
        \ifstrempty{#4}{}{%
            \vspace{0.25em}\\
            {\color{TextCol}\small \textbf{Fonte:} #4}%
        }
        \end{center}
    \vspace{-1em}
}

\newcommand{\inserirgrafico}[5][0.9\columnwidth]{
\begin{center}
    \captionof{figure}{#3}
    \label{#5}
    \includegraphics[width=#1]{#2}
    \ifstrempty{#4}{}{%
        \vspace{0.15em} \\
        {\color{TextCol}\small \textbf{Fonte:} #4}%
    }
\end{center}
\vspace{-1em}
}

\newcommand{\inserirquadro}[4]{
\begin{center}
    \captionof{table}{#1}
    \label{#2}
    \vspace{0.25em}
    #3
    \ifstrempty{#4}{}{%
        \vspace{0.25em}\\
        {\color{TextCol}\small \textbf{Fonte:} #4}%
    }
\end{center}
\vspace{-1em}
}


% % ==========================================
% FONTE E ESPAÇAMENTO DA BIBLIOGRAFIA
% ==========================================
\let\OLDthebibliography\thebibliography
\renewcommand\thebibliography[1]{
    \OLDthebibliography{#1}
    \@bibfont % <--- Injeta a fonte calculada magicamente aqui!
    \vspace{-1.0em} % <--- PUXA OS ITENS PARA CIMA (Aumente o valor negativo se precisar colar mais)
    \setlength{\parskip}{0pt}
    \setlength{\itemsep}{-0.2em} % Ajuste o espaçamento negativo aqui
}