% =============================================================================
% IFFTESE.CLS — CLASSE CUSTOMIZADA PARA TRABALHOS ACADÊMICOS (IFF BJI)
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ifftese}[2026/09/26 v2.0 Classe Estrutural para Trabalhos Academicos - IFFlu]

% -----------------------------------------------------------------------------
% PROCESSAMENTO DE OPÇÕES DA CLASSE (NATIVO E ROBUSTO)
% -----------------------------------------------------------------------------
\DeclareOption{noheader}{\gdef\cabecalho{nao}\gdef\tcc@cabecalho{nao}}
\DeclareOption{header}{\gdef\cabecalho{sim}\gdef\tcc@cabecalho{sim}}
\DeclareOption{nofooter}{\gdef\rodape{nao}\gdef\tcc@rodape{nao}}
\DeclareOption{footer}{\gdef\rodape{sim}\gdef\tcc@rodape{sim}}
\DeclareOption{nocorlink}{\gdef\corlink{nao}\gdef\tcc@corlink{nao}}
\DeclareOption{corlink}{\gdef\corlink{sim}\gdef\tcc@corlink{sim}}
\DeclareOption{nosumarioescada}{\gdef\sumarioescada{nao}\gdef\tcc@sumarioescada{nao}}
\DeclareOption{sumarioescada}{\gdef\sumarioescada{sim}\gdef\tcc@sumarioescada{sim}}
\DeclareOption{tcc}{\gdef\tipo{tcc}\gdef\tcc@tipo{tcc}}
\DeclareOption{relatorio}{\gdef\tipo{relatorio}\gdef\tcc@tipo{relatorio}}
\DeclareOption{relatoriotecnico}{\gdef\tipo{relatoriotecnico}\gdef\tcc@tipo{relatoriotecnico}}
\DeclareOption{oneside}{\gdef\frenteVerso{nao}\gdef\tcc@frenteVerso{nao}\PassOptionsToClass{oneside}{article}}
\DeclareOption{twoside}{\gdef\frenteVerso{sim}\gdef\tcc@frenteVerso{sim}\PassOptionsToClass{twoside}{article}}

\def\iff@parseoption#1=#2=#3\@nil{%
  \ifx\relax#2\relax
    \PassOptionsToClass{#1}{article}%
  \else
    \expandafter\gdef\csname tcc@#1\endcsname{#2}%
    \expandafter\gdef\csname #1\endcsname{#2}%
  \fi
}
\DeclareOption*{%
  \expandafter\iff@parseoption\CurrentOption=\relax=\@nil
}

\ProcessOptions\relax

\LoadClass[12pt,a4paper]{article}

% =============================================================================
% NÚCLEO PREPARADO DE METADADOS ACADÊMICOS (ifftese.cls)
% =============================================================================
\makeatletter

% Primitiva oficial: Armazena o dado puramente em uma macro interna estável
\newcommand{\@criarMetadoBase}[2]{%
  \expandafter\gdef\csname tcc@#1\endcsname{#2}% Valor padrão
  \expandafter\gdef\csname #1\endcsname##1{\expandafter\gdef\csname tcc@#1\endcsname{##1}}% Comando de atribuição
}

\newcommand{\@declararCondicional}[2]{%
  \@ifundefined{tcc@#1}{%
    \expandafter\gdef\csname tcc@#1\endcsname{#2}% Default interno seguro
  }{}%
  \expandafter\edef\csname #1\endcsname{\csname tcc@#1\endcsname}% Inicializa público expandido
  \expandafter\gdef\csname #1\endcsname##1{%
    \expandafter\gdef\csname tcc@#1\endcsname{##1}% Atualiza memória interna
    \expandafter\edef\csname #1\endcsname{##1}% Atualiza e força expansão imediata da string pura
  }%
}

% -----------------------------------------------------------------------------
% INICIALIZAÇÃO DAS VARIÁVEIS COMPORTAMENTAIS
% -----------------------------------------------------------------------------
\@declararCondicional{figuracaminho}{img}
\@declararCondicional{tipo}{tcc}
\@declararCondicional{numeracaoPorSecao}{sim}
\@declararCondicional{cabecalho}{sim}
\@declararCondicional{rodape}{sim}
\@declararCondicional{corlink}{sim}
\@declararCondicional{legendacurta}{sim}
\@declararCondicional{sumarioescada}{sim}
\@declararCondicional{frenteVerso}{sim}
\@declararCondicional{capaiff}{nao}

% Atribuição de Textos Estruturados
\@criarMetadoBase{max}{5}
\@criarMetadoBase{numero}{}
\@criarMetadoBase{aluno}{}
\@criarMetadoBase{abreviaturanome}{}
\@criarMetadoBase{abreviaturanomecompleto}{}
\@criarMetadoBase{email}{\href{mailto:}{}}
\@criarMetadoBase{curso}{}
\@criarMetadoBase{areaconcentracao}{}
\@criarMetadoBase{disciplinaFormatada}{}
\@criarMetadoBase{professor}{}
\@criarMetadoBase{abrevprof}{}
\@criarMetadoBase{instituicao}{}
\@criarMetadoBase{shortinstituicao}{}
\@criarMetadoBase{siglainstituicao}{}
\@criarMetadoBase{campus}{}
\@criarMetadoBase{local}{}
\@criarMetadoBase{estado}{}
\@criarMetadoBase{estadocompleto}{}
\@criarMetadoBase{ano}{}

\@criarMetadoBase{titulo}{}
\@criarMetadoBase{subtitulo}{}
\@criarMetadoBase{tituloingles}{}
\@criarMetadoBase{subtituloingles}{}
\@criarMetadoBase{shortitulo}{}
\@criarMetadoBase{shortitle}{}
\@criarMetadoBase{palavraschave}{}
\@criarMetadoBase{keywords}{}

\@criarMetadoBase{orientador}{}
\@criarMetadoBase{abreviaturaorientador}{}
\@criarMetadoBase{siglainstituicaoorientador}{}
\@criarMetadoBase{coorientador}{}
\@criarMetadoBase{siglainstituicaocoorientador}{}
\@criarMetadoBase{coorientadorsegundo}{}
\@criarMetadoBase{siglainstituicaocoorientadorsegundo}{}
\@criarMetadoBase{membrobancaum}{}
\@criarMetadoBase{siglainstituicaomembroum}{}
\@criarMetadoBase{membrobancadois}{}
\@criarMetadoBase{siglainstituicaomembrodois}{}
\@criarMetadoBase{dataaprovacao}{\today}

\@criarMetadoBase{CCSEC}{}
\@criarMetadoBase{siglaccsec}{{}}
\@criarMetadoBase{ccsecend}{}
\@criarMetadoBase{cepunb}{}
\@criarMetadoBase{ccsectelefone}{}
\@criarMetadoBase{ccsecurl}{\href{}{}}
\@criarMetadoBase{ccsecemail}{\href{mailto:}{}}
\@criarMetadoBase{coordccsec}{}
\@criarMetadoBase{diretorgeral}{}
\@criarMetadoBase{diretorensino}{}
\@criarMetadoBase{diretorpesquisa}{}

\@criarMetadoBase{dadosrelatorio}{Dados do relatório técnico e/ou científico}
\@criarMetadoBase{classificacaoseguranca}{}
\@criarMetadoBase{tiporelatorio}{}
\@criarMetadoBase{datarelatorio}{}
\@criarMetadoBase{numeroprojeto}{}
\@criarMetadoBase{resumotexto}{}
\@criarMetadoBase{palavraschavesrel}{}
\@criarMetadoBase{edicao}{}
\@criarMetadoBase{versao}{}
\@criarMetadoBase{numpaginas}{}
\@criarMetadoBase{numvolumeparte}{}
\@criarMetadoBase{numclassificacao}{}
\@criarMetadoBase{issn}{}
\@criarMetadoBase{tiragem}{}
\@criarMetadoBase{preco}{}
\@criarMetadoBase{observacoes}{}

\@criarMetadoBase{tccCodigo}{}
\@criarMetadoBase{tccBiblioteca}{}
\@criarMetadoBase{tccBib}{}
\@criarMetadoBase{tccSistema}{}
\@criarMetadoBase{bolsistas}{}

% -----------------------------------------------------------------------------
% REAPONTAMENTO TEXTUAL DINÂMICO PARA AS MACROS INTERNAS DA CLASSE
% -----------------------------------------------------------------------------
%\newcommand{\campus}{\textit{Campus} \tcc@local}
\newcommand{\subnivel}{\tcc@max}
% Primitiva segura para campos com comandos LaTeX internos (protege contra loops)
\newcommand{\@declararMetadadoComplexo}[2]{%
  \expandafter\gdef\csname tcc@#1\endcsname{#2}% Valor padrão
  \expandafter\gdef\csname #1\endcsname##1{\expandafter\gdef\csname tcc@#1\endcsname{##1}}% Atribuidor
}

% --- REAPONTAMENTOS ESTÁTICOS AGORA EDITÁVEIS ---
\@declararMetadadoComplexo{ccsec}{\tcc@siglaccsec}
\@declararMetadadoComplexo{filiacaoccsec}{{\small \tcc@siglaccsec/DEC/DGCBJESUS/REIT/IFFLU}}
\@declararMetadadoComplexo{txtIFFBJI}{}
\@declararMetadadoComplexo{iffbji}{}
\@declararMetadadoComplexo{tituloprojeto}{\tcc@titulo}
\@declararMetadadoComplexo{autores}{\tcc@aluno}
\@declararMetadadoComplexo{instituicaoexecutora}{\tcc@instituicao}
\@declararMetadadoComplexo{instituicaopatrocinadora}{\tcc@instituicao}
\@declararMetadadoComplexo{distribuidor}{\tcc@instituicao}
\@declararMetadadoComplexo{equipe}{}
\@declararMetadadoComplexo{coord}{}
\@declararMetadadoComplexo{pesquisadores}{}

\@declararMetadadoComplexo{naturezatrabalho}{%
  Trabalho de Conclusão de Curso apresentado ao \tcc@instituicao\ \textit{Campus} \tcc@local\ como requisito parcial para obtenção do título de Bacharel em \tcc@areaconcentracao.%
}
\@declararMetadadoComplexo{naturezatrabalhorelatorio}{%
  Relatório apresentado ao \tcc@instituicao\ \textit{Campus} \tcc@local\ como requisito parcial para aprovação na disciplina de \tcc@disciplinaFormatada.%
}

\@declararMetadadoComplexo{tccAutora}{\tcc@abreviaturanomecompleto}
\@declararMetadadoComplexo{tccTitulo}{\tcc@aluno. --- \tcc@estadocompleto\ : \tcc@siglainstituicao/\tcc@siglaccsec, \tcc@ano.}
\@declararMetadadoComplexo{tccCoorientadora}{\tcc@coorientador}
\@declararMetadadoComplexo{tccOrientador}{Orientadores: \tcc@orientador\ \tcc@tccCoorientadora}
\@declararMetadadoComplexo{tccCurso}{Trabalho de conclusão de curso (graduação) --- \tcc@siglainstituicao/\tcc@siglaccsec/\tcc@curso, \tcc@ano.}

\@declararMetadadoComplexo{tccPaginas}{%
  \pageref{LastPage}~\ifdefstring{\tcc@frenteVerso}{sim}{p.}{f.} : \hyperref[refIlustracoes]{il.;} color, 29,7cm.%
}
\@declararMetadadoComplexo{tccReferencia}{%
  Refer\^{e}ncias Bibliogr\'{a}ficas: \ifdefstring{\tcc@frenteVerso}{sim}{p.:}{f.:}~\pageref{refInicio} -- \pageref{refFim}.%
}
\@declararMetadadoComplexo{citacaoautores}{\tcc@abreviaturaorientador\ \textit{et al}.}
\@declararMetadadoComplexo{tccDescritores}{1.klkl 2.klk I. \tcc@citacaoautores\ II. \tcc@shortinstituicao, \tcc@siglaccsec, \tcc@curso\ III. Título}

\newcommand{\tcc@natureza}{%
  \ifdefstring{\tcc@tipo}{relatorio}{\tcc@naturezatrabalhorelatorio}{\tcc@naturezatrabalho}%
}

\makeatother

\RequirePackage{metadados}

% Garantir fallbacks de segurança caso não existam nos metadados
% \providecommand{\subnivel}{5} 
% \providecommand{\sumarioescada}{sim}
% \providecommand{\frenteVerso}{sim}
% \providecommand{\numeracaoPorSecao}{sim}

% =============================================================================
% BLOCO B — PRÉ-AMBULO E PACOTES BASE
% =============================================================================

% --- ABREVIAÇÕES DE REVISTAS DE ASTRONOMIA ---
\gdef\textdegree{$^º$}

\makeatletter
\let\jnl@style=\rm
\def\ref@jnl#1{{\jnl@style#1}}
\makeatother

\gdef\aas{American Astronomical Society Meeting Abstracts}
\gdef\aj{Astronomical Journal}
\gdef\actaa{Acta Astronomica}
\gdef\araa{Annual Review of Astron and Astrophysis}
\gdef\apj{Astrophysical Journal}
\gdef\apjl{Astrophysical Journal, Letters}
\gdef\apjs{Astrophysical Journal, Supplement}
\gdef\ao{Applied Optics}
\gdef\apss{Astrophysics and Space Science}
\gdef\aap{Astronomy and Astrophysics}
\gdef\aapr{Astronomy and Astrophysics Reviews}
\gdef\aaps{Astronomy and Astrophysics, Supplement}
\gdef\aplett{Astrophysics Letters}
\gdef\apspr{Astrophysics Space Physics Research}
\gdef\azh{Astronomicheskii Zhurnal}
\gdef\baas{Bulletin of the AAS}
\gdef\bain{Bulletin Astronomical Institute of the Netherlands}
\gdef\caa{Chinese Astronomy and Astrophysics}
\gdef\cjaa{Chinese Journal of Astronomy and Astrophysics}
\gdef\dps{American Astronomical Society/Division for Planetary Sciences Meeting Abstracts}
\gdef\fcp{Fundamental Cosmic Physics}
\gdef\gca{Geochimica Cosmochimica Acta}
\gdef\grl{Geophysics Research Letters}
\gdef\iaucirc{IAU Cirulars}
\gdef\icarus{Icarus}
\gdef\jaavso{Journal of the American Association of Variable Star Observers}
\gdef\jcap{Journal of Cosmology and Astroparticle Physics}
\gdef\jcp{Journal of Chemical Physics}
\gdef\jgr{Journal of Geophysics Research}
\gdef\jqsrt{Journal of Quantitiative Spectroscopy and Radiative Transfer}
\gdef\jrasc{Journal of the RAS of Canada}
\gdef\maps{Meteoritics and Planetary Science}
\gdef\memras{Memoirs of the RAS}
\gdef\memsai{Mem. Societa Astronomica Italiana}
\gdef\mnras{Monthly Notices of the RAS}
\gdef\na{New Astronomy}
\gdef\nar{New Astronomy Review}
\gdef\nat{Nature}
\gdef\nphysa{Nuclear Physics A}
\gdef\pasa{Publications of the Astronomical Society of Australia}
\gdef\pasp{Publications of the ASP}
\gdef\pasj{Publications of the ASJ}
\gdef\physrep{Physics Reports}
\gdef\physscr{Physica Scripta}
\gdef\planss{Planetary Space Science}
\gdef\pra{Physical Review A: General Physics}
\gdef\prb{Physical Review B: Solid State}
\gdef\prc{Physical Review C}
\gdef\prd{Physical Review D}
\gdef\pre{Physical Review E}
\gdef\prl{Physical Review Letters}
\gdef\procspie{Proceedings of the SPIE}
\gdef\psj{Planetary Science Journal}
\gdef\qjras{Quarterly Journal of the RAS}
\gdef\rmxaa{Revista Mexicana de Astronomia y Astrofisica}
\gdef\skytel{Sky and Telescope}
\gdef\solphys{Solar Physics}
\gdef\sovast{Soviet Astronomy}
\gdef\ssr{Space Science Reviews}
\gdef\zap{Zeitschrift fuer Astrophysik}
\gdef\eprint{e--print}

% --- B.1 — PACOTES DE IDIOMA E TIPOGRAFIA ---
\RequirePackage[T1]{fontenc}
\RequirePackage[brazilian]{babel}
%\RequirePackage{times} 
%\RequirePackage{lmodern} % Substitui a Computer Modern por uma versão mais polida

%\RequirePackage{helvet}             % Carrega a Helvetica (similar à Arial)
%\renewcommand{\familydefault}{\sfdefault} % Define a fonte Sem Serifa como padrão do documento

\RequirePackage{lipsum} 

% --- B.2 — PACOTES DE LEIAUTE E GEOMETRIA ---
\RequirePackage{lastpage}
\RequirePackage{refcount}
\RequirePackage{geometry} 
\RequirePackage{setspace} 
\RequirePackage{titlesec} 
\RequirePackage{titletoc}
\RequirePackage{adjustbox}
\RequirePackage{fancyhdr}
\RequirePackage{indentfirst} 
\RequirePackage[none]{hyphenat} 
\RequirePackage{ragged2e} 
\RequirePackage{changepage} 
\RequirePackage{multicol}
\RequirePackage{multirow}
\RequirePackage{eso-pic} 

% --- B.3 — PACOTES DE CONTEÚDO (TABELAS, FIGURAS, CÓDIGO) ---
\RequirePackage{graphicx} 
\RequirePackage{float} 
\RequirePackage{subcaption} 
\RequirePackage{booktabs} 
\RequirePackage{tabularx} 
\RequirePackage{tikz}       
\RequirePackage{enumitem} 
\RequirePackage{environ} 
\RequirePackage{etoolbox} 
\RequirePackage{siunitx} 
\RequirePackage{xstring} 
\RequirePackage{textcase} 
\RequirePackage{keyval}
\RequirePackage{listings} 

% --- B.4 — PACOTES DE REFERÊNCIAS CRUZADAS E HIPERLINKS ---
\RequirePackage{xcolor} 
\definecolor{ocre}{RGB}{29,152,66} 
\definecolor{chapterhead}{RGB}{14,69,31}
\colorlet{CHAPTERHEAD}{chapterhead}
% Paleta de Cores Sóbrias para Documentos Técnicos
\definecolor{academicGray}{RGB}{245, 245, 245}   % Cinza padrão neutro
\definecolor{academicBlue}{RGB}{240, 244, 250}   % Azul claro (ótimo para Teoremas/Definições)
\definecolor{academicGreen}{RGB}{242, 248, 245}  % Verde sutil (ótimo para Demonstrações/Exercícios)
\definecolor{academicYellow}{RGB}{255, 253, 235} % Amarelo palha (perfeito para Atenção/Notas)
\definecolor{academicRed}{RGB}{254, 242, 242}    % Vermelho suave (ótimo para Respostas/Avisos Críticos)
\definecolor{academicOrange}{RGB}{254, 246, 240} % Laranja pastel (bom para Desafios)
\definecolor{pureWhite}{RGB}{255, 255, 255}      % Branco puro para caixas vazadas

% --- PROTEÇÃO E CRIPTOGRAFIA NATIVA DO PDF ---
%\special{pdf:encrypt ownerpw(abc) userpw(xyz) length 128}

\RequirePackage[titles]{tocloft}
\RequirePackage{hyperref}

\pdfstringdefDisableCommands{%
  \let\MakeTextUppercase\relax
  \let\MakeUppercase\relax
}

\RequirePackage{caption} 
\RequirePackage{hypcap} 
\RequirePackage{bookmark} 
\RequirePackage{url}

\makeatletter
\hypersetup{
  % --- METADADOS ---
 pdfauthor={\tcc@aluno},
  pdftitle={\tcc@shortitulo},
  pdfsubject={\tcc@subtitulo},
  pdfkeywords={\tcc@palavraschave},
  pdfcreator={\tcc@aluno},
  pdfproducer={pdfTeX},
  % --- COMPORTAMENTO DO LINKTOC ---
  linktoc=page,             % Links apenas no número da página no Sumário/Listas
  %
  % --- ATIVAÇÃO GLOBAL DE BORDAS ---
  colorlinks=false,         % Usa o modo de caixas/bordas
  pdfborder={0 0 1},        % Define a espessura padrão da borda como 1pt
  %
  % --- CONFIGURAÇÃO PADRÃO (Bordas Ocultas / Branco Invisível) ---
  citebordercolor={1 1 1},  
  linkbordercolor={1 1 1},  
  urlbordercolor={1 1 1},   
  filebordercolor={1 1 1},  
  runbordercolor={1 1 1}    
}
\makeatother

% ==============================================================================
% VALIDAÇÃO DINÂMICA DO COMANDO \corlink
% ==============================================================================
\ifdefstring{\corlink}{sim}{%
  \hypersetup{
    citebordercolor={0 1 0},  % Troca para Verde Puro (RGB) nas citações
    linkbordercolor={1 0 0}   % Troca para Vermelho Puro (RGB) no Sumário/Links internos
  }%
}{}


\RequirePackage[alf, 
                %abnt-show-options=list,
                abnt-emphasize=bf,
                abnt-title-command=yes,
                abnt-etal-list=4,
                abnt-etal-text=emph,
                abnt-full-initials=yes,
                abnt-missing-year=void,
                abnt-last-names=abnt,
                abnt-repeated-author-omit=yes,
                abnt-repeated-title-omit=yes,
                abnt-thesis-year=both,
                abnt-refinfo=yes,
                %abnt-verbatim-entry=yes,
                abnt-doi=doi, 
]{abntex2cite}

% --- B.5 — PACOTES DE ÍNDICE E UTILITÁRIOS AUXILIARES ---
\PassOptionsToPackage{nowarn}{tracklang}
\RequirePackage{datatool}
\RequirePackage{refcount}

% --- B.6 — CONFIGURAÇÃO GLOBAL DE LISTINGS ---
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
\renewcommand{\lstlistingname}{Algoritmo}
\renewcommand{\lstlistlistingname}{Lista de Algoritmos}


% --- B.7 — ÍNDICE REMISSIVO (IMAKEIDX) FLUXO E CABEÇALHO SEGUROS ---
\RequirePackage{imakeidx}
\makeindex[columns=2]

\newif\ifhasindex
\makeatletter
\newcommand{\MarkHasIndex}{%
  \global\hasindextrue
  \protected@write\@auxout{}{\string\global\string\hasindextrue}%
}

% Intercepta chamadas de índice para ligar a flag
\let\origindex\index
\renewcommand{\index}{\MarkHasIndex\origindex}
\makeatother

\newcommand{\addindice}[1]{\index{#1|hyperpage}}

\makeatletter
% Salvamos o \clearpage original da classe para poder restaurá-lo depois
\let\globalorigclearpage\clearpage

\renewenvironment{theindex}{%
  % RESTAURAÇÃO CRÍTICA: Devolvemos o \clearpage original aqui dentro.
  % Isso permite que o multicols* feche e calcule as páginas perfeitamente no final!
  \let\clearpage\globalorigclearpage
  \let\newpage\globalorigclearpage
  \imki@maybeaddtotoc 
  \imki@indexheaders 
  \thispagestyle{posttextualfinal}% <--- Garante o seu cabeçalho na página do índice
  \ifnum\imki@columns>\@ne 
    \columnsep \imki@columnsep 
    \ifx\imki@idxprologue\relax 
      \begin{multicols*}{\imki@columns} 
    \else 
      \begin{multicols*}{\imki@columns}[\imki@idxprologue] 
    \fi 
  \else 
    \imki@idxprologue 
  \fi
  \global\let\imki@idxprologue\relax 
  \parindent\z@ 
  \parskip\z@ \@plus .3\p@\relax 
  \columnseprule \ifKV@imki@columnseprule.4\p@\else\z@\fi 
  \raggedright 
  \let\item\@idxitem 
  \imki@othercode
}{%
  \ifnum\imki@columns>\@ne
    \end{multicols*}%
  \fi
}
\makeatother

\newcommand{\imprimirIndice}{%
  \ifhasindex
    \capitulosumario{Índice Remissivo}%
    \begingroup 
      \renewcommand{\indexname}{}%
      % Bloqueio temporário: Anula a quebra que o \printindex tenta dar ANTES de abrir o arquivo de termos
      \let\clearpage\relax
      \let\newpage\relax
      \printindex 
    \endgroup
  \fi
}
% --- B.8 — AJUSTES TIPOGRÁFICOS GLOBAIS ---
\tolerance=1 
\emergencystretch=\maxdimen 
\hyphenpenalty=10000 
\hbadness=10000

\sisetup{
  output-decimal-marker = {,}, 
  range-phrase = { a }
}

\renewcommand{\sin}{\,\textrm{sen} }
\newcommand{\phra}[1]{{\textcolor{teal}{[PHRA: #1]}}}

\hfuzz=1000pt 
\vfuzz=1000pt

\bookmarksetup{
  open, 
  numbered, 
  addtohook={%
    \ifnum\bookmarkget{level}=0 
      \bookmarksetup{bold}%
    \fi 
    \ifnum\bookmarkget{level}=-1 
      \bookmarksetup{color=ocre,bold}%
    \fi
  }
}

% =============================================================================
% BLOCO C — FORMATAÇÃO ABNT 
% =============================================================================
%\setlength{\parskip}{0cm}
\RequirePackage[hang,flushmargin]{footmisc} 

\makeatletter
% 1. Força a nota de rodapé a "colar" no término do texto, eliminando o buraco
\skip\footins=1.5em plus 4pt minus 2pt % Espaçamento controlado entre o texto e a linha do rodapé

% 2. Configura o tamanho, espaçamento simples e limpa distorções de fontes de tela
\renewcommand\footnotesize{%
   \@setfontsize\footnotesize{10}{12}% Fonte 10pt, entrelinhas 12pt
   \linespread{1.0}% Espaçamento SIMPLES estrito dentro da nota
   \selectfont
}
\makeatother

% 3. Ajusta o recuo inteligente para alinhar as linhas (Substitui o footmisc problemático se houver)
\setlength{\footnotemargin}{1em} 

\setlength{\parindent}{1.25cm} 
%\flushbottom
%\setlength{\parskip}{0pt}
%\raggedbottom

%\onehalfspacing
\setstretch{1.5}
\linespread{1.5}

% Salva o comando original com outro nome
\let\oldtextsc\textsc

% Redefine \textsc aplicando o tamanho menor automaticamente
\renewcommand{\textsc}[1]{\oldtextsc{\small #1}}

% --- C.3 — DEFINIÇÃO DOS NÍVEIS 4 E 5 DE TÍTULO ---
\titleclass{\subsubsubsection}{straight}[\subsubsection]
\titleclass{\subsubsubsubsection}{straight}[\subsubsubsection]

\newcounter{subsubsubsection}[subsubsection]
\renewcommand{\thesubsubsubsection}{\thesubsubsection.\arabic{subsubsubsection}}

\newcounter{subsubsubsubsection}[subsubsubsection]
\renewcommand{\thesubsubsubsubsection}{\thesubsubsubsection.\arabic{subsubsubsubsection}}

% --- C.4 — FORMATAÇÃO VISUAL DOS TÍTULOS ---
\newlength{\titlelabelwidth} 
\setlength{\titlelabelwidth}{1em}

\titleformat{\section}[hang]
  {\normalfont\bfseries\fontsize{12}{14}\selectfont}
  {\thesection}{\titlelabelwidth}{\MakeUppercase}

\titleformat{\subsection}[hang]
  {\normalfont\fontsize{12}{14}\selectfont} % <--- Removido o \bfseries daqui
  {\thesubsection}{\titlelabelwidth}{}

\titleformat{\subsubsection}[hang]
  {\normalfont\slshape\fontsize{12}{14}\selectfont}
  {\thesubsubsection}{\titlelabelwidth}{}

\titleformat{\subsubsubsection}[hang]
  {\normalfont\bfseries\fontsize{12}{14}\selectfont}
  {\thesubsubsubsection}{\titlelabelwidth}{}

\titleformat{\subsubsubsubsection}[hang]
  {\normalfont\bfseries\slshape\fontsize{12}{14}\selectfont}
  {\thesubsubsubsubsection}{\titlelabelwidth}{}


%% Alterar para \baselineskip se quiser espacamento de 1,5
% \titlespacing*{\section}{0pt}{6pt}{6pt}
% \titlespacing*{\subsection}{0pt}{6pt}{6pt}
% \titlespacing*{\subsubsection}{0pt}{6pt}{6pt}
% \titlespacing*{\subsubsubsection}{0pt}{6pt}{6pt}
% \titlespacing*{\subsubsubsubsection}{0pt}{6pt}{6pt}

% \titlespacing*{\section}{0pt}{\baselineskip}{6pt}
% \titlespacing*{\subsection}{0pt}{\baselineskip}{6pt}
% \titlespacing*{\subsubsection}{0pt}{\baselineskip}{6pt}
% \titlespacing*{\subsubsubsection}{0pt}{\baselineskip}{6pt}
% \titlespacing*{\subsubsubsubsection}{0pt}{\baselineskip}{6pt}

\titlespacing*{\section}{0pt}{12pt}{12pt}
\titlespacing*{\subsection}{0pt}{12pt}{12pt}
\titlespacing*{\subsubsection}{0pt}{12pt}{12pt}
\titlespacing*{\subsubsubsection}{0pt}{12pt}{12pt}
\titlespacing*{\subsubsubsubsection}{0pt}{12pt}{12pt}

\setcounter{secnumdepth}{\numexpr\subnivel\relax}
\setcounter{tocdepth}{\numexpr\subnivel\relax}

\makeatletter
\providecommand*{\toclevel@subsubsubsection}{4} 
\providecommand*{\toclevel@subsubsubsubsection}{5}
\providecommand*{\toclevel@anexo}{1} 
\providecommand*{\toclevel@apendice}{1}
\providecommand*{\Hy@toclevel@anexo}{1} 
\providecommand*{\Hy@toclevel@apendice}{1}
\makeatother

% =============================================================================
% BLOCO D — FLOATS SECUNDÁRIOS E AGREGADOS DE ENTRADA
% =============================================================================
\newsavebox{\inserirbox}
\newlength{\lastinserirwidth}
\setlength{\lastinserirwidth}{0pt}

\newcommand{\fonte}[1]{%
  \par\addvspace{0.5em}%
  \ifdim\lastinserirwidth>0pt
    \noindent\makebox[\linewidth][c]{%
      \makebox[\lastinserirwidth][l]{%
        \setstretch{1}\fontsize{10}{12}\selectfont Fonte: #1%
      }%
    }%
    \setlength{\lastinserirwidth}{0pt}%
  \else 
    {\setstretch{1}\noindent\fontsize{10}{12}\selectfont Fonte: #1\par}%
  \fi
}

\DeclareCaptionLabelSeparator{travessao}{~---~}

% --- CORREÇÃO: CAPTION INTELIGENTE (Centralizado pequeno, justificado longo) ---
\captionsetup{
  format=plain,
  justification=centerlast, 
  singlelinecheck=true, % <--- Isso faz a mágica acontecer perfeitamente
  labelsep=travessao, 
  labelfont=bf
}

\DeclareCaptionFont{capfont}{\setstretch{1}\fontsize{10}{12}\selectfont}
\captionsetup{font=capfont}

\makeatletter
\@ifundefined{fps@table}{}{%
  \captionsetup[table]{name=Tabela,position=above}%
}
\@ifundefined{fps@figure}{}{%
  \captionsetup[figure]{name=Figura,position=above}%
}
\makeatother

\newfloat{quadro}{htbp}{loq} 
\floatname{quadro}{Quadro}
\def\quadroautorefname{Quadro}

\newfloat{grafico}{htbp}{lgr} 
\floatname{grafico}{Gráfico}
\def\graficoautorefname{Gráfico}

\newfloat{fluxograma}{htbp}{lfl} 
\floatname{fluxograma}{Fluxograma}
\def\fluxogramaautorefname{Fluxograma}

\newfloat{diagrama}{htbp}{lod} 
\floatname{diagrama}{Diagrama}
\def\diagramaautorefname{Diagrama}

\newfloat{esquema}{htbp}{loe} 
\floatname{esquema}{Esquema}
\def\esquemaautorefname{Esquema}

\newfloat{pseudocodigo}{htbp}{lop} 
\floatname{pseudocodigo}{Pseudocódigo}

\newfloat{saida}{htbp}{loo} 
\floatname{saida}{Saída}

\newfloat{algoritmo}{htbp}{loa} 
\floatname{algoritmo}{Algoritmo}

\floatstyle{plaintop}
\restylefloat{quadro} 
\restylefloat{grafico} 
\restylefloat{algoritmo} 
\restylefloat{fluxograma} 
\restylefloat{diagrama}
\restylefloat{esquema}
\restylefloat{pseudocodigo} 
\restylefloat{saida}

\makeatletter
\@ifundefined{fps@quadro}{}{%
  \captionsetup[quadro]{name=Quadro,position=top,format=plain,justification=centerlast,singlelinecheck=true,labelsep=travessao,labelfont=bf,list=no}%
}
\@ifundefined{fps@grafico}{}{%
  \captionsetup[grafico]{name=Gráfico,position=top,format=plain,justification=centerlast,singlelinecheck=true,labelsep=travessao,labelfont=bf,list=no}%
}
\@ifundefined{fps@fluxograma}{}{%
  \captionsetup[fluxograma]{name=Fluxograma,position=top,format=plain,justification=centerlast,singlelinecheck=true,labelsep=travessao,labelfont=bf,list=no}%
}
\@ifundefined{fps@diagrama}{}{%
  \captionsetup[diagrama]{name=Diagrama,position=top,format=plain,justification=centerlast,singlelinecheck=true,labelsep=travessao,labelfont=bf,list=no}%
}
\@ifundefined{fps@esquema}{}{%
  \captionsetup[esquema]{name=Esquema,position=top,format=plain,justification=centerlast,singlelinecheck=true,labelsep=travessao,labelfont=bf,list=no}%
}
\@ifundefined{fps@saida}{}{%
  \captionsetup[saida]{name=Saída,position=top,format=plain,justification=centerlast,singlelinecheck=true,labelsep=travessao,labelfont=bf,list=no}%
}
\makeatother

\newcommand{\listofquadros}{\listof{quadro}{Quadros}}
\newcommand{\listofgraficos}{\listof{grafico}{Gráficos}}
\newcommand{\listofgrafico}{\listofgraficos}

\providecommand{\listofalgoritmos}{\listof{algoritmo}{Algoritmos}}
\providecommand{\listoffluxogramas}{\listof{fluxograma}{Fluxogramas}}
\providecommand{\listofdiagramas}{\listof{diagrama}{Diagramas}}
\providecommand{\listofesquemas}{\listof{esquema}{Esquemas}}
\providecommand{\listofpseudocodigos}{\listof{pseudocodigo}{Pseudocódigos}}
\providecommand{\listofsaidas}{\listof{saida}{Lista de Saídas}}

\lstdefinelanguage{Pseudo}{
  keywords={Entrada,Enquanto,FimEnquanto,Retorna,Se,Entao,Senão,Para,FimPara}, 
  sensitive=false, 
  morecomment=[l]{//}, 
  morestring=[b]"
}

\lstdefinelanguage{output}{
  keywords={Entrada,Variaveis,Saida}, 
  sensitive=true, 
  morecomment=[l]{//}, 
  morestring=[b]"
}

\lstdefinestyle{latex}{
  language={[LaTeX]TeX}, % Carrega o motor nativo de LaTeX do listings
  basicstyle=\ttfamily\scriptsize, 
  columns=fixed, 
  keepspaces=true, 
  showstringspaces=false, 
  breaklines=true, 
  breakatwhitespace=true, 
  postbreak=\mbox{\textcolor{gray}{$\hookrightarrow$}\ }, 
  frame=single, 
  framesep=3pt, 
  rulecolor=\color{black!30}, 
  backgroundcolor=\color{gray!6}, 
  numbers=none, 
  xleftmargin=0pt, 
  linewidth=\linewidth, 
  %aboveskip=0pt, 
  %belowskip=0pt, 
  upquote=true
}


\lstdefinestyle{saidaoutput}{
  basicstyle=\ttfamily\scriptsize, 
  columns=fixed, 
  keepspaces=true, 
  showstringspaces=false, 
  breaklines=true, 
  breakatwhitespace=true, 
  postbreak=\mbox{\textcolor{gray}{$\hookrightarrow$}\ }, 
  frame=single, 
  framesep=3pt, 
  rulecolor=\color{black!30}, 
  backgroundcolor=\color{gray!6}, 
  numbers=none, 
  xleftmargin=0pt, 
  linewidth=\linewidth, 
  %aboveskip=0pt, 
  %belowskip=0pt, 
  upquote=true
}

\lstdefinestyle{saidaoutputsmall}{
  basicstyle=\ttfamily\tiny, 
  columns=fullflexible, 
  keepspaces=true, 
  showstringspaces=false, 
  breaklines=true, 
  breakatwhitespace=true, 
  breakindent=0pt, 
  postbreak=\mbox{\textcolor{gray}{$\hookrightarrow$}\ }, 
  frame=single, 
  framesep=3pt, 
  rulecolor=\color{black!30}, 
  backgroundcolor=\color{gray!6}, 
  numbers=none, 
  xleftmargin=0pt, 
  xrightmargin=0pt, 
  linewidth=\dimexpr\textwidth-2\fboxsep-2\fboxrule\relax, 
  %aboveskip=0pt, 
  %belowskip=0pt, 
  upquote=true
}

\makeatletter
\newif\ifhasfiguras 
\newcommand{\MarkHasFiguras}{%
  \global\hasfigurastrue
  \protected@write\@auxout{}{\string\global\string\hasfigurastrue}%
}

\newif\ifhastabelas 
\newcommand{\MarkHasTabelas}{%
  \global\hastabelastrue
  \protected@write\@auxout{}{\string\global\string\hastabelastrue}%
}

\newif\ifhasgraficos 
\newcommand{\MarkHasGraficos}{%
  \global\hasgraficostrue
  \protected@write\@auxout{}{\string\global\string\hasgraficostrue}%
}

\newif\ifhasquadros 
\newcommand{\MarkHasQuadros}{%
  \global\hasquadrostrue
  \protected@write\@auxout{}{\string\global\string\hasquadrostrue}%
}

\newif\ifhasfluxogramas 
\newcommand{\MarkHasFluxogramas}{%
  \global\hasfluxogramastrue
  \protected@write\@auxout{}{\string\global\string\hasfluxogramastrue}%
}

\newif\ifhasdiagramas 
\newcommand{\MarkHasDiagramas}{%
  \global\hasdiagramastrue
  \protected@write\@auxout{}{\string\global\string\hasdiagramastrue}%
}

\newif\ifhasesquemas 
\newcommand{\MarkHasEsquemas}{%
  \global\hasesquemastrue
  \protected@write\@auxout{}{\string\global\string\hasesquemastrue}%
}

\newif\ifhasalgoritmos 
\newcommand{\MarkHasAlgoritmos}{%
  \global\hasalgoritmostrue
  \protected@write\@auxout{}{\string\global\string\hasalgoritmostrue}%
}

\newif\ifhaspseudocodigos 
\newcommand{\MarkHasPseudocodigos}{%
  \global\haspseudocodigostrue
  \protected@write\@auxout{}{\string\global\string\haspseudocodigostrue}%
}

\newif\ifhassaidas 
\newcommand{\MarkHasSaidas}{%
  \global\hassaidastrue
  \protected@write\@auxout{}{\string\global\string\hassaidastrue}%
}

\newif\ifhasequationlist 
\newcommand{\MarkHasEquationList}{%
  \global\hasequationlisttrue
  \protected@write\@auxout{}{\string\global\string\hasequationlisttrue}%
}
\makeatother

\newcommand{\addtoequationlist}[1]{%
  \MarkHasEquationList
  \addcontentsline{loe}{equationlist}{\protect\numberline{\theequation}\protect\text{#1}}%
}

% --- INICIALIZAÇÃO SEGURA DO AMBIENTE DE EQUAÇÕES ---
\newlistof{equationlist}{loe}{Equações}

% --- COMANDO DE IMPRESSÃO BLINDADO ---
\makeatletter
\renewcommand{\listofequationlist}{%
  \ifhasequationlist
    \clearpage
    \capitulo{Lista de Equações}
    % Força a configuração da largura da coluna antes de ler o arquivo .loe
    \settowidth{\cftcalcnumwidth}{\cftequationlistpresnum 99\cftequationlistaftersnum}
    \setlength{\cftequationlistnumwidth}{\cftcalcnumwidth}
    
    \@starttoc{loe}
  \fi
}
\makeatother

% =====================================
% SIGLAS/SÍMBOLOS DINÂMICOS E ORDENADOS
% =====================================

% 1. Inicializa os bancos de dados dinâmicos
\DTLnewdb{siglasdb}
\DTLnewdb{simbolosdb}

\makeatletter
% 2. Registra os itens salvando a chave de ordenação (#1)
\newcommand{\PrismRegisterSigla}[3]{%
  \DTLnewrow{siglasdb}%
  \DTLnewdbentry{siglasdb}{key}{#1}%
  \DTLnewdbentry{siglasdb}{sigla}{#2}%
  \DTLnewdbentry{siglasdb}{desc}{#3}%
}

\newcommand{\PrismRegisterSimbolo}[3]{%
  \DTLnewrow{simbolosdb}%
  \DTLnewdbentry{simbolosdb}{key}{#1}%
  \DTLnewdbentry{simbolosdb}{simbolo}{#2}%
  \DTLnewdbentry{simbolosdb}{desc}{#3}%
}

% 3. Escreve no .aux exatamente como você já fazia
\newcommand{\addtoSiglas}[3]{%
  \protected@write\@auxout{}{%
    \string\PrismRegisterSigla{\unexpanded{#1}}{\unexpanded{#2}}{\unexpanded{#3}}%
  }%
}

\newcommand{\addtoSimbolos}[3]{%
  \protected@write\@auxout{}{%
    \string\PrismRegisterSimbolo{\unexpanded{#1}}{\unexpanded{#2}}{\unexpanded{#3}}%
  }%
}
\makeatother

% 4. Comandos de impressão atualizados com ordenação ativa
\newcommand{\imprimirSiglas}{%
  \DTLifdbempty{siglasdb}{%
    {\setstretch{1}\noindent\fontsize{10}{12}\selectfont\par}%
  }{%
    \clearpage
    \capitulo{Lista de Abreviaturas}
    \DTLsort{key}{siglasdb}% <--- A MÁGICA ACONTECE AQUI: Ordena pela chave (#1)
    \begin{siglas}
      \DTLforeach{siglasdb}{\thesigla=sigla,\thedesc=desc}{%
        \item[\thesigla] \thedesc
      }%
    \end{siglas}%
  }%
}

\newcommand{\imprimirSimbolos}{%
  \DTLifdbempty{simbolosdb}{%
    {\setstretch{1}\noindent\fontsize{10}{12}\selectfont\par}%
  }{%
    \clearpage
    \capitulo{Lista de Símbolos}
    \DTLsort{key}{simbolosdb}% <--- Ordena os símbolos pela chave (#1)
    \begin{simbolos}
      \DTLforeach{simbolosdb}{\thesimbolo=simbolo,\thedesc=desc}{%
        \item[\thesimbolo] \thedesc
      }%
    \end{simbolos}%
  }%
}

% ----------------------------------------
% D.8 — Glossário dinâmico (datatool)
% ----------------------------------------

\DTLnewdb{glossariodb}

% adicionar entrada ao glossário
\newcommand{\addtoGlossario}[2]{%
  \DTLnewrow{glossariodb}%
  \DTLnewdbentry{glossariodb}{label}{#1}%
  \DTLnewdbentry{glossariodb}{desc}{#2}%
}

% imprimir lista de glossário (ordenada)
\newcommand{\listaGlossario}{%
  % Verifica se o banco de dados do glossário está vazio
  \DTLifdbempty{glossariodb}{%
    % Se estiver vazio, não faz absolutamente nada (deixa em branco)
  }{%
  % Ordena o banco por rótulo e imprime cada entrada no formato:
  % Termo: Definição
  % Espaçamento de 1.5 entre linhas dentro do bloco e parskip razoável entre itens.
  \capitulosumario{Glossário}
  \DTLsort{label}{glossariodb}%
  \begingroup
    \setstretch{1.5}% espaçamento entre linhas
    \setlength{\parskip}{0.5\baselineskip}% espaço vertical entre itens
    \setlength{\parindent}{0pt}% sem indentação de parágrafo
    \DTLforeach{glossariodb}{\label=label,\desc=desc}{%
      \noindent\textbf{\label:}\ \justifying \desc\par
    }%
  \endgroup
  }
}

% ----------------------------------------
% D.9 — Listas especiais e ambientes (siglas, símbolos, alíneas)
% ----------------------------------------

% Listas especiais
% Ambientes manuais para siglas e símbolos.
% Uso:
%  \begin{siglas}
%    \item[ABC] Descrição...
%  \end{siglas}
% Espaçamento aumentado entre rótulo e descrição (labelsep maior).
\newenvironment{siglas}{%
  \begin{description}[labelwidth=4em,labelsep=0.5em,leftmargin=*,style=standard,font=\normalfont]
}{%
  \end{description}
}

\newenvironment{simbolos}{%
  \begin{description}[labelwidth=4em,labelsep=0.5em,leftmargin=*,style=standard,font=\normalfont]
}{%
  \end{description}
}

\newlist{glossario}{description}{1}
\setlist[glossario]{labelwidth=4em,labelsep=0.5em,leftmargin=*,style=standard,font=\normalfont}


\newlist{alineas}{enumerate}{1} 
\setlist[alineas]{%
  label=\alph*), 
  ref=\alph*), 
  labelindent=1.25cm, 
  labelsep=\fontdimen2\font, 
  labelwidth=1.25em, 
  leftmargin=\dimexpr1.25cm+1.25em+\fontdimen2\font\relax, 
  itemsep=0pt, 
  topsep=0pt, 
  parsep=0pt, 
  partopsep=0pt, 
  align=left, 
  font=\normalfont
}

\newlist{subalineas}{itemize}{1} 
\setlist[subalineas]{%
  label=--, 
  ref=--, 
  labelindent=0cm, 
  labelwidth=1.25em, 
  labelsep=\fontdimen2\font, 
  leftmargin=\dimexpr1.25em+\fontdimen2\font\relax, 
  itemsep=0pt, 
  topsep=0pt, 
  parsep=0pt, 
  partopsep=0pt, 
  align=left, 
  font=\normalfont
}

\newlist{subsubalineas}{itemize}{1} 
\setlist[subsubalineas]{%
  label=\textbullet, 
  ref=\textbullet, 
  labelindent=0.5em, 
  labelwidth=1.25em, 
  labelsep=\fontdimen2\font, 
  leftmargin=\dimexpr1.25em+\fontdimen2\font\relax, 
  itemsep=0pt, 
  topsep=0pt, 
  parsep=0pt, 
  partopsep=0pt, 
  align=left, 
  font=\normalfont
}

\newlength{\sumarioespacamento}

% =============================================================================
% BLOCO E — LEIAUTE DE PÁGINA E REGRAS DO SUMÁRIO
% =============================================================================
\RequirePackage{pdfpages}
\geometry{a4paper,left=3cm,right=2cm,top=3cm,bottom=2cm,headsep=1cm,footskip=1cm}

\makeatletter

% --- DECLARAÇÃO PRÉVIA DE COMPRIMENTOS DE MEDIÇÃO (IMPEDE UNDEFINED SEQUENCE) ---
\newlength{\cftcalcnumwidth}
\newlength{\cftanexonumwidth}
\newlength{\cftapendicenumwidth}

% --- DEFINIÇÃO SEGURA DE TODOS OS PREFIXOS ---
\@ifundefined{cftalgoritmoindent}{\newlength{\cftalgoritmoindent}}{}
\setlength{\cftalgoritmoindent}{0pt}
\@ifundefined{cftalgoritmonumwidth}{\newlength{\cftalgoritmonumwidth}}{}
\providecommand{\cftalgoritmopresnum}{Algoritmo~}
\providecommand{\cftalgoritmoaftersnum}{~}
\renewcommand{\cftalgoritmopresnum}{Algoritmo~}
\renewcommand{\cftalgoritmoaftersnum}{~}

\@ifundefined{cftquadroindent}{\newlength{\cftquadroindent}}{}
\setlength{\cftquadroindent}{0pt}
\@ifundefined{cftquadronumwidth}{\newlength{\cftquadronumwidth}}{}
\providecommand{\cftquadropresnum}{Quadro~}
\providecommand{\cftquadroaftersnum}{~}
\renewcommand{\cftquadropresnum}{Quadro~}
\renewcommand{\cftquadroaftersnum}{~}

\@ifundefined{cftgraficoindent}{\newlength{\cftgraficoindent}}{}
\setlength{\cftgraficoindent}{0pt}
\@ifundefined{cftgraficonumwidth}{\newlength{\cftgraficonumwidth}}{}
\providecommand{\cftgraficopresnum}{Gráfico~}
\providecommand{\cftgraficoaftersnum}{~}
\renewcommand{\cftgraficopresnum}{Gráfico~}
\renewcommand{\cftgraficoaftersnum}{~}

\@ifundefined{cftfluxogramaindent}{\newlength{\cftfluxogramaindent}}{}
\setlength{\cftfluxogramaindent}{0pt}
\@ifundefined{cftfluxogramanumwidth}{\newlength{\cftfluxogramanumwidth}}{}
\providecommand{\cftfluxogramapresnum}{Fluxograma~}
\providecommand{\cftfluxogramaaftersnum}{~}
\renewcommand{\cftfluxogramapresnum}{Fluxograma~}
\renewcommand{\cftfluxogramaaftersnum}{~}

\@ifundefined{cftdiagramaindent}{\newlength{\cftdiagramaindent}}{}
\setlength{\cftdiagramaindent}{0pt}
\@ifundefined{cftdiagramanumwidth}{\newlength{\cftdiagramanumwidth}}{}
\providecommand{\cftdiagramapresnum}{Diagrama~}
\providecommand{\cftdiagramaaftersnum}{~}
\renewcommand{\cftdiagramapresnum}{Diagrama~}
\renewcommand{\cftdiagramaaftersnum}{~}

\@ifundefined{cftesquemaindent}{\newlength{\cftesquemaindent}}{}
\setlength{\cftesquemaindent}{0pt}
\@ifundefined{cftesquemanumwidth}{\newlength{\cftesquemanumwidth}}{}
\providecommand{\cftesquemapresnum}{Esquema~}
\providecommand{\cftesquemaaftersnum}{~}
\renewcommand{\cftesquemapresnum}{Esquema~}
\renewcommand{\cftesquemaaftersnum}{~}

\@ifundefined{cftpseudocodigoindent}{\newlength{\cftpseudocodigoindent}}{}
\setlength{\cftpseudocodigoindent}{0pt}
\@ifundefined{cftpseudocodigonumwidth}{\newlength{\cftpseudocodigonumwidth}}{}
\providecommand{\cftpseudocodigopresnum}{Pseudocódigo~}
\providecommand{\cftpseudocodigoaftersnum}{~}
\renewcommand{\cftpseudocodigopresnum}{Pseudocódigo~}
\renewcommand{\cftpseudocodigoaftersnum}{~}

\@ifundefined{cftsaidaindent}{\newlength{\cftsaidaindent}}{}
\setlength{\cftsaidaindent}{0pt}
\@ifundefined{cftsaidanumwidth}{\newlength{\cftsaidanumwidth}}{}
\providecommand{\cftsaidapresnum}{Saída~}
\providecommand{\cftsaidaaftersnum}{~}
\renewcommand{\cftsaidapresnum}{Saída~}
\renewcommand{\cftsaidaaftersnum}{~}

\@ifundefined{cftfigindent}{\newlength{\cftfigindent}}{}
\setlength{\cftfigindent}{0pt}
\renewcommand{\cftfigpresnum}{Figura~}
\renewcommand{\cftfigaftersnum}{~}

\@ifundefined{cfttabindent}{\newlength{\cfttabindent}}{}
\setlength{\cfttabindent}{0pt}
\renewcommand{\cfttabpresnum}{Tabela~}
\renewcommand{\cfttabaftersnum}{~}

\@ifundefined{cftequationlistindent}{\newlength{\cftequationlistindent}}{}
\setlength{\cftequationlistindent}{0pt}
\@ifundefined{cftequationlistnumwidth}{\newlength{\cftequationlistnumwidth}}{}
\providecommand{\cftequationlistpresnum}{Equação~}
\providecommand{\cftequationlistaftersnum}{~}
\renewcommand{\cftequationlistpresnum}{Equação~}
\renewcommand{\cftequationlistaftersnum}{~}

% =============================================================================
% BLOCO E — CONFIGURAÇÃO DEFINITIVA DE LISTAS FLUIDAS (SEM CONFLITOS)
% =============================================================================

% 1. Limpamos os prefixos do tocloft para ele não atrapalhar ou duplicar textos
\renewcommand{\cftfigpresnum}{}
\renewcommand{\cfttabpresnum}{}
\renewcommand{\cftfigaftersnum}{}
\renewcommand{\cfttabaftersnum}{}
\@ifundefined{cftquadropresnum}{}{\renewcommand{\cftquadropresnum}{}}
\@ifundefined{cftgraficopresnum}{}{\renewcommand{\cftgraficopresnum}{}}
\@ifundefined{cftalgoritmopresnum}{}{\renewcommand{\cftalgoritmopresnum}{}}
\@ifundefined{cftfluxogramapresnum}{}{\renewcommand{\cftfluxogramapresnum}{}}
\@ifundefined{cftpseudocodigopresnum}{}{\renewcommand{\cftpseudocodigopresnum}{}}
\@ifundefined{cftsaidapresnum}{}{\renewcommand{\cftsaidapresnum}{}}
\@ifundefined{cftequationlistpresnum}{}{\renewcommand{\cftequationlistpresnum}{}}

% =============================================================================
% RENDERIZAÇÃO FLUIDA DE LISTAS (ALINHAMENTO DEFINITIVO E INFALÍVEL)
% =============================================================================
\newlength{\myglobalbox}

\makeatletter
\newcommand{\listagemfluida}[3]{%
  \par\addvspace{4pt}% Espaçamento limpo entre itens diferentes
  \begingroup
    \setstretch{1.0}% Espaçamento simples para as linhas do mesmo item
    \parindent\z@
    
    % 1. Mede a largura exata de "Elemento X.X --- " para fixar a primeira coluna
    \begingroup
      \def\numberline##1{\global\setbox\myglobalbox=\hbox{#1~##1~---~}}%
      \sbox0{#2}% Roda no escuro para extrair o texto do rótulo
    \endgroup
    
    \newdimen\colunalargura
    \colunalargura=\wd\myglobalbox
    
    % 2. Calcula quanto sobra na área de texto para a coluna do título
    \newdimen\titulolargura
    \titulolargura=\textwidth
    \advance\titulolargura by -\colunalargura
    
    % 3. Monta a estrutura sem mexer em margens globais do parágrafo
    \noindent
    \begin{tabular*}{\textwidth}{@{} p{\colunalargura} @{} p{\titulolargura} @{}}
      % Coluna 1: O Rótulo ("Elemento 1 --- ")
      \def\numberline##1{#1~##1~---~}\usebox\myglobalbox & 
      
      % Coluna 2: O Título (quebra linha mantendo o recuo à esquerda) + Pontilhados + Página
      \def\numberline##1{}% Limpa para não duplicar no #2
      #2\nobreak
      \cftdotfill{\cftdotsep}\nobreak
      \hb@xt@\@pnumwidth{\hfil\normalfont #3}%
    \end{tabular*}%
    \par
  \endgroup
}

% Aplica a todas as listas com segurança ao iniciar o documento
\AtBeginDocument{%
  \renewcommand*{\l@figure}[2]{\listagemfluida{Figura}{#1}{#2}}
  \renewcommand*{\l@table}[2]{\listagemfluida{Tabela}{#1}{#2}}
  \renewcommand*{\l@quadro}[2]{\listagemfluida{Quadro}{#1}{#2}}
  \renewcommand*{\l@grafico}[2]{\listagemfluida{Gráfico}{#1}{#2}}
  \renewcommand*{\l@fluxograma}[2]{\listagemfluida{Fluxograma}{#1}{#2}}
  \renewcommand*{\l@saida}[2]{\listagemfluida{Saída}{#1}{#2}}
  \renewcommand*{\l@pseudocodigo}[2]{\listagemfluida{Pseudocódigo}{#1}{#2}}
  \renewcommand*{\l@algoritmo}[2]{\listagemfluida{Algoritmo}{#1}{#2}}
  \renewcommand*{\l@equationlist}[2]{\listagemfluida{Equação}{#1}{#2}}
}
\makeatother

% --- CONTROLE DINÂMICO DE NUMERAÇÃO DE FLOATS (X.1 vs CONTÍNUA) ---
\ifdefstring{\numeracaoPorSecao}{sim}{
  \counterwithin{figure}{section}
  \counterwithin{table}{section}
  \counterwithin{quadro}{section}
  \counterwithin{grafico}{section}
  \counterwithin{algoritmo}{section}
  \counterwithin{pseudocodigo}{section}
  \counterwithin{fluxograma}{section}
  \counterwithin{diagrama}{section}
  \counterwithin{esquema}{section}
  \counterwithin{saida}{section}
  \counterwithin{equation}{section}
}{}

\newcommand{\applyTextualMargins}{%
  \ifdefstring{\frenteVerso}{sim}{%
    \newgeometry{inner=3cm,outer=2cm,top=3cm,bottom=2cm,twoside}%
  }{%
    \newgeometry{left=3cm,right=2cm,top=3cm,bottom=2cm}%
  }%
}

\newcommand{\resetMargins}{\restoregeometry}

\makeatletter
% --- CONFIGURAÇÃO UNIFICADA DE RECTOSECTIONS (ANVERSO) ---
\newcommand{\forcarAnverso}{%
  \clearpage % Despacha a última página do capítulo anterior (com o header dela intacto)
  \ifdefstring{\frenteVerso}{sim}{%
    % Se cair em uma página par, ela se torna o verso físico que deve ficar em branco
    \ifodd\value{page}\else
      \thispagestyle{empty}% Limpa estritamente esta página par intermediária
      \null
      \clearpage % Pula para a próxima página, que obrigatoriamente será o anverso (ímpar)
    \fi
  }{}%
}

\newcommand{\enableRectoSections}{%
  \let\origSectionForRecto\section  
  \renewcommand{\section}{\@ifstar{\Section@star}{\Section@nostar}}% 
  
  \newcommand{\Section@star}[1]{% 
    \forcarAnverso
    \origSectionForRecto*{##1}% 
  }% 
  
  \newcommand{\Section@nostar}{\@ifnextchar[{\Section@withopt}{\Section@noopt}}% 
  
  \newcommand{\Section@withopt}[2]{% 
    \forcarAnverso
    \origSectionForRecto[##1]{##2}% 
  }% 
  
  \newcommand{\Section@noopt}[1]{% 
    \forcarAnverso
    \origSectionForRecto{##1}% 
  }% 
}
\makeatother

\newcommand{\disableRectoSections}{\let\section\origSectionForRecto}
\makeatother

\setlength{\headheight}{15pt}

% --- FORÇAR MAPEAMENTO AGRESSIVO NA CLASSE ARTICLE ---
\renewcommand{\sectionmark}[1]{%
  \markboth{\thesection.~#1}{}% Força a Section a ir para o \leftmark com o número
}
\renewcommand{\subsectionmark}[1]{%
  \markright{\thesubsection.~#1}% Mantém a Subsection no \rightmark
}

\fancypagestyle{textualbar}{%
  \fancyhf{}%
  \ifdefstring{\cabecalho}{sim}{%
    % ==========================================================================
    % CONFIGURAÇÃO PADRÃO (CABECALHO ATIVO)
    % ==========================================================================
    \ifdefstring{\frenteVerso}{sim}{%
      % --- CONFIGURAÇÃO FRENTE E VERSO (ALTEADO) ---
      % Páginas Ímpares (Anverso / Frente): Seção ao Centro, Página à Direita
      \fancyhead[RO]{\small\thepage}%
      \fancyhead[CO]{\scriptsize\slshape Seção \rightmark}% 
      
      % Páginas Pares (Verso / Atrás): Seção ao Centro, Página à Esquerda
      \fancyhead[LE]{\small\thepage}%
      \fancyhead[CE]{\scriptsize\slshape Seção \rightmark}%
    }{%
      % --- CONFIGURAÇÃO APENAS FRENTE (SÓ ANVERSO) ---
      \fancyhead[R]{\small\normalfont\thepage}%
      \fancyhead[C]{\scriptsize\slshape Seção \rightmark}%
    }%
    \renewcommand{\headrulewidth}{0.7pt}%
  }{%
    % ==========================================================================
    % CONFIGURAÇÃO REDUZIDA (CABECALHO MUDADO/OCULTO)
    % Quando não for "sim", remove Seções e força Página estritamente na ESQUERDA
    % ==========================================================================
    \ifdefstring{\frenteVerso}{sim}{%
      \fancyhead[RO,LE]{\small\thepage}% Para Frente e Verso (Ímpar e Par na Esquerda)
    }{%
      \fancyhead[R]{\small\normalfont\thepage}% Para Apenas Frente (Na Esquerda)
    }%
    \renewcommand{\headrulewidth}{0.0pt}% Zera a linha horizontal pois não há texto
  }%
}

\fancypagestyle{posttextualfinal}{%
  \fancyhf{}%
  \ifdefstring{\cabecalho}{sim}{%
    % ==========================================================================
    % CONFIGURAÇÃO PADRÃO (CABECALHO ATIVO)
    % ==========================================================================
    \ifdefstring{\frenteVerso}{sim}{%
      \fancyhead[RO]{\thepage}%
      \fancyhead[C]{\scriptsize\slshape\rightmark}%
      \fancyhead[LE]{\thepage}%
    }{%
      \fancyhead[R]{\thepage}%
      \fancyhead[C]{\scriptsize\slshape\rightmark}%
    }%
    \renewcommand{\headrulewidth}{0.7pt}%
  }{%
    % ==========================================================================
    % CONFIGURAÇÃO REDUZIDA (CABECALHO MUDADO/OCULTO)
    % ==========================================================================
    \ifdefstring{\frenteVerso}{sim}{%
      \fancyhead[RO,LE]{\thepage}%
    }{%
      \fancyhead[R]{\thepage}%
    }%
    \renewcommand{\headrulewidth}{0.0pt}%
  }%
}

\newcounter{anexo} 
\newcounter{apendice}

\newcommand{\capitulo}[1]{%
  \phantomsection
  \begin{center}%
    \textbf{\MakeUppercase{#1}}%
    \vspace{\baselineskip}%
  \end{center}%
}

\newcommand{\capitulolista}[1]{%
  \phantomsection
  \begin{flushleft}%
    \textbf{\MakeUppercase{#1}}%
    \vspace{\baselineskip}%
  \end{flushleft}%
}

% \newcommand{\capitulosumario}[1]{%
%   \forcarAnverso
%   \phantomsection
%   \gdef\theHchapter{cap.\thepage}%
%   \addtocontents{toc}{\protect\setcounter{tocdepth}{\subnivel}}% <--- RESTAURA PROFUNDIDADE PADRÃO
%   \begin{center}%
%     \textbf{\MakeUppercase{#1}}%
%     \vspace{\baselineskip}%
%   \end{center}%
%   \markright{#1}%
%   \addcontentsline{toc}{section}{\protect\numberline{}\protect{#1}}%
% }

\makeatletter
\newcommand{\capitulosumario}[1]{%
  \forcarAnverso
  \phantomsection
  \gdef\theHchapter{cap.\thepage}%
  % Antes de imprimir o título do sumário, devolve a profundidade máxima configurada
  \addtocontents{toc}{\protect\setcounter{tocdepth}{\subnivel}}%
  \begin{center}%
    \textbf{\MakeUppercase{#1}}%
    \vspace{\baselineskip}%
  \end{center}%
  \markright{#1}%
  \addcontentsline{toc}{section}{\protect\numberline{}\protect{#1}}%
}

\newcommand{\capituloanexo}[1]{%
  \forcarAnverso
  \refstepcounter{anexo}%
  \gdef\theHchapter{anexo.\theanexo}% 
  \disableRectoSections
  
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \renewcommand{\thesection}{\Alph{anexo}.\arabic{section}}%
  \renewcommand{\thesubsection}{\Alph{anexo}.\arabic{section}.\arabic{subsection}}%
  
  % --- RECONSTRUÇÃO DINÂMICA DOS CONTADORES DE FLOATS ---
  \setcounter{lstlisting}{0}%
  \setcounter{algoritmo}{0}%
  \setcounter{figure}{0}%
  \setcounter{table}{0}%
  \setcounter{grafico}{0}% 
  \setcounter{quadro}{0}%  
  \setcounter{equation}{0}%
  
  \ifdefstring{\numeracaoPorSecao}{sim}{%
    % SEGREDO DE OURO: Se a section for 0 (nenhuma criada ainda), força a impressão visual de 1
    \renewcommand{\thelstlisting}{\Alph{anexo}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{lstlisting}}%
    \renewcommand{\thealgoritmo}{\Alph{anexo}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{algoritmo}}%
    \renewcommand{\thefigure}{\Alph{anexo}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{figure}}%
    \renewcommand{\thetable}{\Alph{anexo}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{table}}%
    \renewcommand{\thegrafico}{\Alph{anexo}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{grafico}}% 
    \renewcommand{\thequadro}{\Alph{anexo}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{quadro}}%
    \renewcommand{\theequation}{\Alph{anexo}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{equation}}%
  }{%
    \renewcommand{\thelstlisting}{\Alph{anexo}.\arabic{lstlisting}}%
    \renewcommand{\thealgoritmo}{\Alph{anexo}.\arabic{algoritmo}}%
    \renewcommand{\thefigure}{\Alph{anexo}.\arabic{figure}}%
    \renewcommand{\thetable}{\Alph{anexo}.\arabic{table}}%
    \renewcommand{\thegrafico}{\Alph{anexo}.\arabic{grafico}}% 
    \renewcommand{\thequadro}{\Alph{anexo}.\arabic{quadro}}%
    \renewcommand{\theequation}{\Alph{anexo}.\arabic{equation}}%
  }%
  
  \phantomsection
  \begin{center}%
    \textbf{\MakeUppercase{Anexo \Alph{anexo} --- #1}}%
    \vspace{\baselineskip}%
  \end{center}%
  
  % CORREÇÃO DE ORDEM: Primeiro mede e envia pro sumário com a profundidade aberta
  \settowidth{\cftcalcnumwidth}{\cftsecfont\hspace*{\cftsecnumwidth}\MakeTextUppercase{Anexo \Alph{anexo} --- }}%
  \addtocontents{toc}{\protect\setlength{\protect\cftanexonumwidth}{\the\cftcalcnumwidth}}%
  \addtocontents{toc}{\protect\setcounter{tocdepth}{\subnivel}}%
  \addcontentsline{toc}{anexo}{\protect\numberline{\protect\hspace*{\cftsecnumwidth}\MakeTextUppercase{Anexo \Alph{anexo} --- }}{\MakeTextUppercase{#1}}}%
  
  % Só depois de enviado o título principal, nós silenciamos as seções internas no .toc
  \addtocontents{toc}{\protect\setcounter{tocdepth}{0}}% 
  \markright{Anexo~\Alph{anexo} --- #1}%
}

\newcommand{\capituloapendice}[1]{%
  \forcarAnverso
  \refstepcounter{apendice}%
  \gdef\theHchapter{apendice.\theapendice}%
  \disableRectoSections
  
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \renewcommand{\thesection}{\Alph{apendice}.\arabic{section}}%
  \renewcommand{\thesubsection}{\Alph{apendice}.\arabic{section}.\arabic{subsection}}%
  
  % --- RECONSTRUÇÃO DINÂMICA DOS CONTADORES DE FLOATS ---
  \setcounter{lstlisting}{0}%
  \setcounter{algoritmo}{0}%
  \setcounter{figure}{0}%
  \setcounter{table}{0}%
  \setcounter{grafico}{0}% 
  \setcounter{quadro}{0}%  
  \setcounter{equation}{0}%
  
  \ifdefstring{\numeracaoPorSecao}{sim}{%
    % SEGREDO DE OURO: Se a section for 0 (nenhuma criada ainda), força a impressão visual de 1
    \renewcommand{\thelstlisting}{\Alph{apendice}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{lstlisting}}%
    \renewcommand{\thealgoritmo}{\Alph{apendice}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{algoritmo}}%
    \renewcommand{\thefigure}{\Alph{apendice}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{figure}}%
    \renewcommand{\thetable}{\Alph{apendice}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{table}}%
    \renewcommand{\thegrafico}{\Alph{apendice}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{grafico}}% 
    \renewcommand{\thequadro}{\Alph{apendice}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{quadro}}%
    \renewcommand{\theequation}{\Alph{apendice}.\ifnum\value{section}>0 \arabic{section}\else 1\fi.\arabic{equation}}%
  }{%
    \renewcommand{\thelstlisting}{\Alph{apendice}.\arabic{lstlisting}}%
    \renewcommand{\thealgoritmo}{\Alph{apendice}.\arabic{algoritmo}}%
    \renewcommand{\thefigure}{\Alph{apendice}.\arabic{figure}}%
    \renewcommand{\thetable}{\Alph{apendice}.\arabic{table}}%
    \renewcommand{\thegrafico}{\Alph{apendice}.\arabic{grafico}}% 
    \renewcommand{\thequadro}{\Alph{apendice}.\arabic{quadro}}%
    \renewcommand{\theequation}{\Alph{apendice}.\arabic{equation}}%
  }%
  
  \phantomsection
  \begin{center}%
    \textbf{\MakeUppercase{Apêndice \Alph{apendice} --- #1}}%
    \vspace{\baselineskip}%
  \end{center}%
  
  % CORREÇÃO DE ORDEM: Primeiro mede e envia pro sumário com a profundidade aberta
  \settowidth{\cftcalcnumwidth}{\cftsecfont\hspace*{\cftsecnumwidth}\MakeTextUppercase{Apêndice \Alph{apendice} ---- }}%
  \addtocontents{toc}{\protect\setlength{\protect\cftapendicenumwidth}{\the\cftcalcnumwidth}}%
  \addtocontents{toc}{\protect\setcounter{tocdepth}{\subnivel}}%
  \addcontentsline{toc}{apendice}{\protect\numberline{\protect\hspace*{\cftsecnumwidth}\MakeTextUppercase{Apêndice \Alph{apendice} --- }}{\MakeTextUppercase{#1}}}%
  
  % Só depois de enviado o título principal, nós silenciamos as seções internas no .toc
  \addtocontents{toc}{\protect\setcounter{tocdepth}{0}}% 
  \markright{Apêndice~\Alph{apendice} --- #1}%
}
\makeatother

\providecommand{\currentparttocname}{}

% --- CAPTURA DINÂMICA DE NUMERAÇÃO NO HEADER ---
\renewcommand{\sectionmark}[1]{%
  \markright{\thesection~--- #1}%
  \makeatletter
  \ifx\currentparttocname\@empty
  \else
    \begingroup
      \edef\ptcname{\currentparttocname}%
      \expandafter\addtocontents\expandafter{\ptcname}{%
        \protect\contentsline{section}{\protect\numberline{\thesection}#1}{\thepage}%
      }%
    \endgroup
  \fi
  \makeatother
}

\let\defaultsectionmark\sectionmark 
\renewcommand{\subsectionmark}[1]{\markright{\thesubsection~--- #1}} 
\renewcommand{\subsubsectionmark}[1]{\markright{\thesubsubsection~--- #1}}

\addto\captionsbrazilian{%
  \renewcommand{\listfigurename}{\bfseries\MakeUppercase{Figuras}}%
  \renewcommand{\listtablename}{}%
}

\makeatletter

\renewcommand{\listoffigures}{%
  \ifhasfiguras
    \forcarAnverso % Garante início no anverso (página ímpar)
    %\applyTextualMargins % Ativa frente e verso se configurado como 'sim'
    \clearpage
    \capitulo{Lista de Figuras}%
    \renewcommand{\cftfigpresnum}{Figura~}%
    \@starttoc{lof}%
  \fi
}

\renewcommand{\listoftables}{%
  \ifhastabelas
    %\forcarAnverso
    %\applyTextualMargins
    \clearpage
    \capitulo{Lista de Tabelas}% <--- Nome limpo para a lista de tabelas
    \renewcommand{\cfttabpresnum}{Tabela~}%
    \@starttoc{lot}%
  \fi
}

\renewcommand{\listofgraficos}{%
  \ifhasgraficos
    %\forcarAnverso
    %\applyTextualMargins
    \clearpage
    \capitulo{Lista de Gráficos}%
    \renewcommand{\cftgraficopresnum}{Gráfico~}%
    \@starttoc{lgr}%
  \fi
}

\renewcommand{\listofquadros}{%
  \ifhasquadros
    %\forcarAnverso
    %\applyTextualMargins
    \clearpage
    \capitulo{Lista de Quadros}%
    %\applyTextualMargins
    \renewcommand{\cftquadropresnum}{Quadro~}%
    \@starttoc{loq}%
  \fi
}

\renewcommand{\listofalgoritmos}{%
  \ifhasalgoritmos
    %\forcarAnverso
    %\applyTextualMargins
    \clearpage
    \capitulo{Lista de Algoritmos}%
    \renewcommand{\cftalgoritmopresnum}{Algoritmo~}%
    \@starttoc{loa}%
  \fi
}

\renewcommand{\listoffluxogramas}{%
  \ifhasfluxogramas
    %\forcarAnverso
    %\applyTextualMargins
    \clearpage
    \capitulo{Lista de Fluxogramas}%
    \renewcommand{\cftfluxogramapresnum}{Fluxograma~}%
    \@starttoc{lfl}%
  \fi
}

\renewcommand{\listofdiagramas}{%
  \ifhasdiagramas
    \clearpage
    \capitulo{Lista de Diagramas}%
    \renewcommand{\cftdiagramapresnum}{Diagrama~}%
    \@starttoc{lod}%
  \fi
}

\renewcommand{\listofesquemas}{%
  \ifhasesquemas
    \clearpage
    \capitulo{Lista de Esquemas}%
    \renewcommand{\cftesquemapresnum}{Esquema~}%
    \@starttoc{loe}%
  \fi
}

\renewcommand{\listofsaidas}{%
  \ifhassaidas
    %\forcarAnverso
    \clearpage
    \capitulo{Lista de Saídas}%
    \renewcommand{\cftsaidapresnum}{Saída~}%
    \applyTextualMargins
    \@starttoc{loo}%
    \disableRectoSections
  \fi
}

\renewcommand{\listofpseudocodigos}{%
  \ifhaspseudocodigos
    \forcarAnverso
    %\applyTextualMargins
    \capitulo{Lista de Pseudocódigos}%
    \renewcommand{\cftpseudocodigopresnum}{Pseudocódigo~}%
    \@starttoc{lop}%
  \fi
}
\makeatother

\newlength{\cftsubsubsubsectionindent} 
\newlength{\cftsubsubsubsectionnumwidth}
\newlength{\cftsubsubsubsubsectionindent} 
\newlength{\cftsubsubsubsubsectionnumwidth}
\newlength{\sumarioescadapasso} 
\newlength{\sumariosecshift} 
\newlength{\sumariosubsecshift}
\newlength{\sumariosubsubsecshift} 
\newlength{\sumariosubsubsubsecshift} 
\newlength{\sumariosubsubsubsubsecshift}

% % --- DEFINIÇÃO PRÉVIA DAS FONTES ---
% \newcommand{\cftsubsubsubsectionfont}{\normalfont}
% \newcommand{\cftsubsubsubsubsectionfont}{\normalfont\itshape\bfseries}

% --- CONFIGURAÇÃO DE PROFUNDIDADE DINÂMICA BASEADA EM \SUBNIVEL ---
\setcounter{secnumdepth}{\numexpr\subnivel\relax}
\setcounter{tocdepth}{\numexpr\subnivel\relax}

% --- DEFINIÇÃO UNIFICADA DAS FONTES DO SUMÁRIO (IGUAL AOS TÍTULOS) ---
\renewcommand{\cftsecfont}{\normalfont\bfseries}
\renewcommand{\cftsubsecfont}{\normalfont}
\renewcommand{\cftsubsubsecfont}{\normalfont\itshape}
\newcommand{\cftsubsubsubsectionfont}{\normalfont\bfseries}
\newcommand{\cftsubsubsubsubsectionfont}{\normalfont\bfseries\itshape}

\renewcommand{\cftsecpagefont}{\normalfont\bfseries}
\renewcommand{\cftsubsecpagefont}{\normalfont}
\renewcommand{\cftsubsubsecpagefont}{\normalfont\itshape}
\newcommand{\cftsubsubsubsectionpagefont}{\normalfont\bfseries}
\newcommand{\cftsubsubsubsubsectionpagefont}{\normalfont\bfseries\itshape}

% --- CÁLCULO ESTRUTURAL DO SUMÁRIO (ESCADA OU LINEAR) ---
\makeatletter
\setlength{\sumarioespacamento}{\dimexpr4.\subnivel em\relax}
\setlength{\cftanexonumwidth}{\sumarioespacamento}
\setlength{\cftapendicenumwidth}{\sumarioespacamento}

\ifdefstring{\sumarioescada}{sim}{%
  \setlength{\sumarioescadapasso}{\dimexpr\sumarioespacamento/3\relax}
  \renewcommand{\cftsecpresnum}{}
  \renewcommand{\cftsubsecpresnum}{}
  \renewcommand{\cftsubsubsecpresnum}{}
  \renewcommand{\cftsecaftersnum}{}
  \renewcommand{\cftsubsecaftersnum}{}
  \renewcommand{\cftsubsubsecaftersnum}{}
  
  \settowidth{\cftcalcnumwidth}{\cftsecfont 99\hspace{0.35em}}
  \setlength{\cftsecnumwidth}{\cftcalcnumwidth}
  
  \settowidth{\cftcalcnumwidth}{\cftsubsecfont 99.99\hspace{0.35em}}
  \setlength{\cftsubsecnumwidth}{\cftcalcnumwidth}
  
  \settowidth{\cftcalcnumwidth}{\cftsubsubsecfont 99.99\hspace{0.35em}}
  \setlength{\cftsubsubsecnumwidth}{\cftcalcnumwidth}
  
  \settowidth{\cftcalcnumwidth}{\cftsubsubsubsectionfont 99.99.9\hspace{0.15em}}
  \setlength{\cftsubsubsubsectionnumwidth}{\cftcalcnumwidth}
  
  \settowidth{\cftcalcnumwidth}{\cftsubsubsubsubsectionfont 99.99.99\hspace{0.45em}}
  \setlength{\cftsubsubsubsubsectionnumwidth}{\cftcalcnumwidth}
  
  \setlength{\sumariosecshift}{0pt}
  \setlength{\sumariosubsecshift}{\cftsecnumwidth}
  \setlength{\sumariosubsubsecshift}{\dimexpr\sumariosubsecshift+\cftsubsecnumwidth\relax}
  \setlength{\sumariosubsubsubsecshift}{\dimexpr\sumariosubsecshift+\cftsubsecnumwidth+\cftsubsubsecnumwidth\relax}
  \setlength{\sumariosubsubsubsubsecshift}{\dimexpr\sumariosubsecshift+\cftsubsecnumwidth+\cftsubsubsecnumwidth+\cftsubsubsubsectionnumwidth\relax}
  
  \setlength{\cftsecindent}{\sumariosecshift}
  \setlength{\cftsubsecindent}{\sumariosubsecshift}
  \setlength{\cftsubsubsecindent}{\sumariosubsubsecshift}
  \setlength{\cftsubsubsubsectionindent}{\sumariosubsubsubsecshift}
  \setlength{\cftsubsubsubsubsectionindent}{\sumariosubsubsubsubsecshift}
}{%
  \setlength{\sumariosecshift}{0pt}
  \setlength{\sumariosubsecshift}{0pt}
  \setlength{\sumariosubsubsecshift}{0pt}
  \setlength{\sumariosubsubsubsecshift}{0pt}
  \setlength{\sumariosubsubsubsubsecshift}{0pt}
  \renewcommand{\cftsecpresnum}{}
  \renewcommand{\cftsubsecpresnum}{}
  \renewcommand{\cftsubsubsecpresnum}{}
  \renewcommand{\cftsubsecaftersnum}{}
  \renewcommand{\cftsubsubsecaftersnum}{}
  
  \setlength{\cftsecindent}{0pt}
  \setlength{\cftsecnumwidth}{\sumarioespacamento}
  
  \setlength{\cftsubsecindent}{0pt}
  \setlength{\cftsubsecnumwidth}{\sumarioespacamento}
  
  \setlength{\cftsubsubsecindent}{0pt}
  \setlength{\cftsubsubsecnumwidth}{\sumarioespacamento}

  \setlength{\cftsubsubsubsectionindent}{0pt}
  \setlength{\cftsubsubsubsectionnumwidth}{\sumarioespacamento}

  \setlength{\cftsubsubsubsubsectionindent}{0pt}
  \setlength{\cftsubsubsubsubsectionnumwidth}{\sumarioespacamento}
}
\makeatother

\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsubsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsubsubsecleader}{\cftdotfill{\cftdotsep}}
\newcommand{\cftsubsubsubsectionleader}{\cftdotfill{\cftdotsep}}
\newcommand{\cftsubsubsubsubsectionleader}{\cftdotfill{\cftdotsep}}

\setlength{\cftbeforesecskip}{0pt}
\setlength{\cftbeforesubsecskip}{0pt}

% --- RENDERIZAÇÃO ESTILIZADA DAS LINHAS DO SUMÁRIO (TOC) ---
\makeatletter
\renewcommand*{\l@section}[2]{%
  \@dottedtocline{1}{\cftsecindent}{\cftsecnumwidth}{\cftsecfont\hspace*{\sumariosecshift}\MakeTextUppercase{#1}}{\cftsecpagefont #2}%
}

\renewcommand*{\l@subsection}[2]{%
  \@dottedtocline{2}{\cftsubsecindent}{\cftsubsecnumwidth}{\cftsubsecfont\hspace*{\sumariosubsecshift}#1}{\cftsubsecpagefont #2}%
}

\renewcommand*{\l@subsubsection}[2]{%
  \@dottedtocline{3}{\cftsubsubsecindent}{\cftsubsubsecnumwidth}{\cftsubsubsecfont\hspace*{\sumariosubsubsecshift}#1}{\cftsubsubsecpagefont #2}%
}

\providecommand*{\l@subsubsubsection}{}
\renewcommand*{\l@subsubsubsection}[2]{%
  \@dottedtocline{4}{\cftsubsubsubsectionindent}{\cftsubsubsubsectionnumwidth}{\cftsubsubsubsectionfont\hspace*{\sumariosubsubsubsecshift}#1}{\cftsubsubsubsectionpagefont #2}%
}

\providecommand*{\l@subsubsubsubsection}{}
\renewcommand*{\l@subsubsubsubsection}[2]{%
  \@dottedtocline{5}{\cftsubsubsubsubsectionindent}{\cftsubsubsubsubsectionnumwidth}{\cftsubsubsubsubsectionfont\hspace*{\sumariosubsubsubsubsecshift}#1}{\cftsubsubsubsubsectionpagefont #2}%
}

\providecommand*{\l@anexo}{}
\renewcommand*{\l@anexo}[2]{%
  \@dottedtocline{1}{\cftsecindent}{\cftanexonumwidth}{\cftsecfont\MakeTextUppercase{#1}}{\cftsecpagefont #2}%
}

\providecommand*{\l@apendice}{}
\renewcommand*{\l@apendice}[2]{%
  \@dottedtocline{1}{\cftsecindent}{\cftapendicenumwidth}{\cftsecfont\MakeTextUppercase{#1}}{\cftsecpagefont #2}%
}

\providecommand*{\l@quadro}{}
\renewcommand*{\l@quadro}[2]{%
  \@dottedtocline{1}{0pt}{\cftquadronumwidth}{#1}{#2}%
}

\providecommand*{\l@grafico}{}
\renewcommand*{\l@grafico}[2]{%
  \@dottedtocline{1}{0pt}{\cftgraficonumwidth}{#1}{#2}%
}

\providecommand*{\l@fluxograma}{}
\renewcommand*{\l@fluxograma}[2]{%
  \@dottedtocline{1}{0pt}{\cftfluxogramanumwidth}{#1}{#2}%
}

\providecommand*{\l@diagrama}{}
\renewcommand*{\l@diagrama}[2]{%
  \@dottedtocline{1}{0pt}{\cftdiagramanumwidth}{#1}{#2}%
}

\providecommand*{\l@esquema}{}
\renewcommand*{\l@esquema}[2]{%
  \@dottedtocline{1}{0pt}{\cftesquemanumwidth}{#1}{#2}%
}

\providecommand*{\l@saida}{}
\renewcommand*{\l@saida}[2]{%
  \@dottedtocline{1}{0pt}{\cftsaidanumwidth}{#1}{#2}%
}

\providecommand*{\l@pseudocodigo}{}
\renewcommand*{\l@pseudocodigo}[2]{%
  \@dottedtocline{1}{0pt}{\cftpseudocodigonumwidth}{#1}{#2}%
}

\providecommand*{\l@algoritmo}{}
\renewcommand*{\l@algoritmo}[2]{%
  \@dottedtocline{1}{0pt}{\cftalgoritmonumwidth}{#1}{#2}%
}

\providecommand*{\l@part}{}
\renewcommand*{\l@part}[2]{%
  \addvspace{8pt}%
  \noindent
  \begingroup
    \parindent=0pt
    \leavevmode
    \makebox[\textwidth]{%
      \hfil{\large\bfseries\textcolor{chapterhead}{\MakeTextUppercase{#1}}}%
      \hfil\cftdotfill{\cftdotsep}\cftsecpagefont #2%
    }%
  \endgroup
  \par
}

\setlength{\cftbeforesecskip}{8pt}
\setlength{\cftbeforesubsecskip}{5pt}
\makeatother

% =============================================================================
% BLOCO F — PERSONALIZAÇÕES BIBLIOGRÁFICAS
% =============================================================================
\makeatletter
\renewcommand{\tableofcontents}{%
  %\forcarAnverso % Sumário começa rigorosamente no anverso
  \applyTextualMargins % Mantém espelhamento frente/verso caso passe de 1 página
  \cleardoublepage
  \capitulo{Sumário}%
  \addtocontents{toc}{\protect\setcounter{tocdepth}{\subnivel}}% Garante leitura dos níveis normais
  \@starttoc{toc}%
}
\makeatother

\makeatletter
\renewenvironment{thebibliography}[1]{%
  \label{refInicio} % Captura a página onde começam as referências
  \renewcommand{\bibname}{Referências}%
  \capitulosumario{\bibname}%
  \list{\@biblabel{\@arabic\c@enumiv}}{%
    \setstretch{1.0}% Espaçamento interno de cada item (Simples)
    % --- AJUSTE DE ESPAÇAMENTO ENTRE ITENS ---
    \setlength{\itemsep}{\baselineskip}% Adiciona exatamente um espaço simples entre as referências
    \setlength{\parsep}{0pt}% Garante que parágrafos extras dentro do mesmo item não criem folgas
    % -----------------------------------------
    \settowidth\labelwidth{\@biblabel{#1}}%
    \leftmargin\labelwidth
    \advance\leftmargin\labelsep
    \@openbib@code
    \usecounter{enumiv}%
    \let\p@enumiv\@empty
    \renewcommand\theenumiv{\@arabic\c@enumiv}%
  }%
  \sloppy
  \clubpenalty4000
  \@clubpenalty \clubpenalty
  \widowpenalty4000%
  \sfcode`\.\@m
  \label{refFim} % Captura a última página das referências
}{%
  \def\@noitemerr{}%
  \endlist
}
\makeatother

\endinput