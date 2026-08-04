# Modelo TCC (LaTeX)

Breve template para Trabalho de Conclusão de Curso (TCC) em LaTeX, preparado para a estrutura ABNT-like usada neste repositório.

**Principais pontos**
- Projeto organizado em: metadados (configurações e estilos), pretextuais, textuais e postextuais.
- Usa `pdfpages` para incluir PDFs (ex.: ficha catalográfica) e `abntex2`/BibTeX para bibliografia.
- Variáveis de ativação/controle estão em [metadados/03-variaveis.sty](metadados/03-variaveis.sty).

**Estrutura (resumo)**
- `modelo.tex` — arquivo principal que monta o documento.
- `PedroH_5EC.tex` — wrapper com preâmbulo que carrega `metadados/*.sty` e chama `modelo.tex`.
- `metadados/` — estilos e variáveis (preambulo, leiaute, listas, formatações).
- `pretextuais/`, `textuais/`, `postextuais/` — conteúdo dividido por seções do trabalho.
- `bib/` — arquivo(s) de bibliografia (`referencias.bib`).

**Requisitos**
- TeX Live / MacTeX (macOS): pdflatex, bibtex, latexmk.
- Pacotes usados (exemplos): `pdfpages`, `hyperref`, `abntex2`, `graphicx`, `geometry`, `fancyhdr`.

**Como compilar**
Recomendado (automatizado):

```
latexmk -pdf -interaction=nonstopmode PedroH_5EC.tex
```

Fluxo manual equivalente (BibTeX usado neste template):

```
pdflatex PedroH_5EC.tex
bibtex PedroH_5EC
pdflatex PedroH_5EC.tex
pdflatex PedroH_5EC.tex
```

Obs.: rodar somente `pdflatex` não gera a bibliografia (arquivo `.bbl`) quando o projeto usa BibTeX.

**Variáveis e ativação de itens**
- Abra [metadados/03-variaveis.sty](metadados/03-variaveis.sty) e altere flags como `\capa`, `\fichacatalografica`, `\resumo`, `\introducao`, etc. — valor `sim` ativa a inclusão.

**Ficha catalográfica (PDF)**
- O template inclui `pretextuais/fichaCatalografica.pdf` via `\includepdf` (pacote `pdfpages`).
- Se o PDF for incluído mas não deve contar no somatório de páginas, o template já aplica `pagecommand={\thispagestyle{empty}\addtocounter{page}{-1}}` para não incrementar o contador de páginas.
- Se houver erro “reading image failed”, verifique:
  - caminho e nome do arquivo (`pretextuais/fichaCatalografica.pdf`) — atenção a maiúsculas/minúsculas;
  - arquivo não estar corrompido ou protegido por senha;
  - compilador ser `pdflatex` (ou XeLaTeX/LuaLaTeX), não fluxo DVI→PS.

**Listas / alíneas**
- Ajustes de alíneas e subalíneas estão em [metadados/04-listas.sty](metadados/04-listas.sty).
- Por padrão as `alíneas` usam marcadores `a)`, `b)` e left margin configurada (ajustável). As `subalíneas` usam travessão (—) como marcador neste template.

**Personalização rápida**
- Títulos e leiaute: editar [metadados/05-leiaute.sty](metadados/05-leiaute.sty).
- Texto do documento: editar arquivos em `textuais/` e `pretextuais/`.
- Bibliografia: editar `bib/referencias.bib` (formato BibTeX compatível com `abntex2-alf.bst`).

**Dicas de troubleshooting**
- Se citações aparecem como [?], rode `bibtex` e recompila o `pdflatex` duas vezes.
- Para problemas de pacotes, verifique instalação do TeX Live / MacTeX e atualize com `tlmgr` (ou reinstale distribuição).

**Contribuição / notas**
- Modifique os arquivos em `metadados/` para ajustar padrões do seu curso/instituição, mantendo a separação logicamente entre estilos e conteúdo.
- Abra um PR ou envie issues com problemas específicos de compilação ou templates.

----
Arquivo criado/atualizado automaticamente pelo assistente. Se quiser, posso: compilar o projeto, gerar uma versão PDF de exemplo, ou ajustar o README com exemplos de edição mais específicos.

## Sobre este modelo

Este repositório contém um modelo de TCC preparado para a instituição e curso do autor, com exemplos de pré-textuais, textuais e pós-textuais prontos para uso e personalização.

- **Autor:** Pedro Henrique Rocha de Andrade
- **Instituição:** Instituto Federal de Educação, Ciência e Tecnologia Fluminense (IFF)
- **Curso:** Bacharelado em Engenharia de Computação
- **Orientador:** Prof. Dr.a Ana Cecília Soja
- **Ano:** 2026

Use as variáveis em `metadados/03-variaveis.sty` para alterar título, autor, orientador e flags de inclusão.

## Estrutura e conteúdo adaptado do modelo Hackathon

O README anterior continha um esqueleto de projeto tipo "Hackathon". Substituí esse bloco por informações relevantes ao TCC.

- Inclui descrição do propósito do template, instruções de compilação e notas sobre inclusão de PDFs (ficha catalográfica).
- Mantém seções que orientam personalização rápida dos estilos e listas.

## NBRs (normas ABNT) usadas e referência rápida
As normas listadas abaixo são as referências adotadas pelo template. Use-as como guia para formatação, citações e estrutura do trabalho.

### NBR 14724 - Trabalhos acadêmicos (Ago/2002)
- Escopo: padroniza apresentação de trabalhos acadêmicos (TCC, dissertações, teses).
- Pontos chave: elementos pré-textuais, textuais e pós-textuais; margens, fontes e organização geral.
- Relevância no template: controla a estrutura de capítulos, sumário, capas e ordem dos elementos.

### NBR 10520 - Citações em documentos (Jul/2023)
- Escopo: regras para citações diretas e indiretas, notas de rodapé e indicação de fontes no texto.
- Pontos chave: formatação de citações curtas/longas, uso de aspas, indicação de autor/ano/página.
- Relevância no template: guia o uso de `\cite{}` e o estilo de apresentação nas seções de texto.

### NBR 6028 - Resumo, resenha e recensão (Mai/2021)
- Escopo: define apresentação e conteúdo mínimo de resumos e resenhas.
- Pontos chave: tamanho, linguagem, palavras-chave e estrutura do resumo.
- Relevância no template: orienta `pretextuais/12-resumo.tex` e campos de `\resumotexto` e `\palavraschave`.

### NBR 6027 - Sumário (Jan/2013)
- Escopo: apresenta regras para elaboração do sumário e níveis de seção.
- Pontos chave: numeração, recuo e alinhamento de entradas no sumário.
- Relevância no template: controlado por `metadados/04-listas.sty` e `05-leiaute.sty` para gerar o TOC.

### NBR 6024 - Numeração progressiva das seções (Fev/2012)
- Escopo: regras de numeração de seções e subseções.
- Pontos chave: estilo de numeração, alinhamento e profundidade de níveis.
- Relevância no template: define `\subnivel` e como os níveis são apresentados no sumário.

### NBR 6023 - Referências (Nov/2018)
- Escopo: padroniza a elaboração de referências bibliográficas.
- Pontos chave: ordem e elementos essenciais (autor, título, edição, local, editora, ano).
- Relevância no template: usado pelo arquivo `bib/referencias.bib` e estilo `abntex2-alf.bst` para gerar `postextuais/01-referencias.tex`.

### NBR 6022 - Artigo em publicação periódica (Mai/2018)
- Escopo: formatação de artigos científicos em periódicos.
- Pontos chave: elementos de referência específicos para artigos (volume, número, páginas, DOI).
- Relevância no template: referência para citações e entrada de artigos em `referencias.bib`.

----
Se quiser, eu posso:
- adicionar links externos oficiais ou sumários das NBRs;
- gerar um PDF de exemplo com o template preenchido;
- adaptar o README para inglês/português conforme necessidade.

----
## NBRs (normas ABNT) — detalhes, links oficiais e exemplos

Fontes oficiais: Associação Brasileira de Normas Técnicas (ABNT) — catálogo de normas e portal:

- ABNT (site institucional): https://www.abnt.org.br
- Catálogo oficial ABNT (busca por norma): https://www.abntcatalogo.com.br

Obs.: os textos completos das NBRs são publicados e comercializados pela ABNT; as páginas acima permitem localizar e adquirir cada norma.

### NBR 14724 — Trabalhos acadêmicos (Apresentação)
- Objetivo: padronizar apresentação dos trabalhos acadêmicos (TCC, dissertações, teses).
- Itens relevantes (exemplos aplicados neste template):
  - Margens: esquerda 3 cm, direita 2 cm, superior 3 cm, inferior 2 cm (configurado em `metadados/05-leiaute.sty`).
  - Fonte: Times/Latin Modern; tamanho do corpo do texto geralmente 12 pt; notas de rodapé 10 pt.
  - Espaçamento: 1,5 entre linhas no corpo do texto; espaçamento simples para elementos específicos (resumo, citações longas, notas de rodapé).
  - Paginação: páginas numeradas no canto superior direito nas páginas textuais (ajustável por `fancyhdr`).

Exemplo de configuração (LaTeX, já presente no template):
```
% geometry settings (exemplo)
\geometry{a4paper,left=3cm,right=2cm,top=3cm,bottom=2cm}
% corpo do texto: 12pt, espaçamento 1.5
\setlength{\parskip}{0pt}
\linespread{1.15} % ajuste fino para 1.5 equivalência depende da classe
```

Referência oficial (ABNT): pesquise por "NBR 14724" no catálogo ABNT: https://www.abntcatalogo.com.br

---
### NBR 10520 — Citações (Jul/2023)
- Objetivo: regras para citações no texto e notas de rodapé.
- Pontos práticos do template:
  - Citação curta (até 3 linhas): entre aspas no corpo do parágrafo com indicação autor (ano, p.).
  - Citação longa (mais de 3 linhas): recuo, espaçamento simples, fonte menor (10 pt), sem aspas.

Exemplo LaTeX (citação direta curta):
```
Segundo \citeonline{autor2010}{Autor (2010, p. 10)}: "texto citado".
```
Exemplo LaTeX (citação longa):
```
\begin{quotation}
\small\singlespacing
Texto da citação com recuo e espaçamento simples (usar ambiente quotation ou bloco com \leftskip).
\end{quotation}
```

Referência oficial: buscar "NBR 10520" no catálogo ABNT: https://www.abntcatalogo.com.br

---
### NBR 6028 — Resumo (Mai/2021)
- Objetivo: padronizar conteúdo e apresentação do resumo.
- Regras práticas:
  - Texto conciso (entre 150 e 500 palavras, conforme instituição);
  - Fonte e tamanho: geralmente 12 pt ou 10 pt para resumo estendido; espaçamento simples;
  - Incluir palavras-chave (3–5) logo abaixo do resumo.

Exemplo no template (`pretextuais/12-resumo.tex`):
```
\begin{resumo}
\resumotexto
\vspace{\baselineskip}
	extbf{Palavras-chave:} palavra1; palavra2; palavra3.
\end{resumo}
```

Referência oficial: buscar "NBR 6028" no catálogo ABNT: https://www.abntcatalogo.com.br

---
### NBR 6027 — Sumário (Jan/2013)
- Objetivo: orientação para elaboração do sumário (TOC).
- Pontos práticos:
  - Entradas com numeração e recuos adequados por nível;
  - O sumário não lista a capa, folha de rosto ou folhas em branco; lista-se a partir dos elementos desejados conforme NBR.

No template o sumário é gerado automaticamente (tocloft) e o estilo está em `metadados/05-leiaute.sty`.

Referência oficial: buscar "NBR 6027" no catálogo ABNT: https://www.abntcatalogo.com.br

---
### NBR 6024 — Numeração progressiva das seções (Fev/2012)
- Objetivo: regras para numeração de seções/subseções.
- Pontos práticos:
  - Numeração sequencial nos níveis desejados (ex.: 1, 1.1, 1.1.1);
  - Espaçamento e alinhamento da numeração coerentes no sumário;
  - Profundidade de níveis controlada por `tocdepth`/`\subnivel` no template.

Referência oficial: buscar "NBR 6024" no catálogo ABNT: https://www.abntcatalogo.com.br

---
### NBR 6023 — Referências (Nov/2018)
- Objetivo: padronizar referências bibliográficas.
- Pontos centrais e exemplos (formatos aplicáveis):

- Livro (elementos básicos): Autor(es). Título: subtítulo. Edição. Local: Editora, ano.

Exemplo BibTeX (book):
```
@book{halliday2012,
  author = {Halliday, David and Resnick, Robert},
  title = {Fundamentos de Física},
  edition = {10},
  address = {São Paulo},
  publisher = {Livraria Moderna},
  year = {2012},
}
```
Formatação ABNT esperada (modelo):
Halliday, D.; Resnick, R. Fundamentos de Física. 10. ed. São Paulo: Livraria Moderna, 2012.

- Artigo de periódico: Autor(es). Título do artigo. Título do periódico, v. X, n. Y, p. A–B, ano. DOI (se houver).

Exemplo BibTeX (article):
```
@article{nussenzveig2014,
  author = {Nussenzveig, H.},
  title = {Exemplo de artigo},
  journal = {Revista Exemplo},
  volume = {12},
  number = {3},
  pages = {123-130},
  year = {2014}
}
```

Referência oficial: buscar "NBR 6023" no catálogo ABNT: https://www.abntcatalogo.com.br

---
### NBR 6022 — Artigo em periódico (Mai/2018)
- Objetivo: regras específicas para referências de artigos em periódicos.
- Pontos práticos: incluir volume, número, páginas e DOI quando disponível; ordem autor (sobrenome, iniciais), título do artigo, periódico em itálico.

Referência oficial: buscar "NBR 6022" no catálogo ABNT: https://www.abntcatalogo.com.br

----
Se desejar, eu posso:
- adicionar links diretos às páginas de cada NBR no catálogo ABNT (posso inserir as URLs específicas caso você confirme que quer que eu as adicione);
- gerar exemplos práticos do documento final (PDF) mostrando cada regra aplicada;
- incluir um pequeno checklist resumido para conferência antes da entrega (margens, fonte, espaçamento, numeração, referências).

## Exemplos de uso dos ambientes e comandos do projeto
Esta seção mostra trechos de LaTeX usando os ambientes e comandos definidos em `metadados/04-listas.sty` e outros helpers do template.

### Alíneas e subalíneas
Use o ambiente `alineas` (enumerate customizado) e `subalineas` (itemize customizado):

```latex
\begin{alineas}
  \item Primeiro item da alínea.
  \item Segundo item da alínea, com subalíneas:
    \begin{subalineas}
      \item Subitem 1 (marcador: travessão).
      \item Subitem 2.
    \end{subalineas}
  \item Terceiro item.
\end{alineas}
```

### Lista de símbolos
Use o ambiente `simbolos` (description) para listar símbolos e suas descrições:

```latex
\begin{simbolos}
  \item[$\alpha$] Constante relacionada à amostra.
  \item[$\beta$] Outro símbolo com breve descrição.
\end{simbolos}
```

### Lista de siglas
Use o ambiente `siglas` para listar acrônimos e definições:

```latex
\begin{siglas}
  \item[IPP] Instituto de Pesquisa X.
  \item[IFF] Instituto Federal Fluminense.
\end{siglas}
```

### Glossário
Use o ambiente `glossario` (description) para definições mais longas:

```latex
\begin{glossario}
  \item[Aprendizado de Máquina] Campo que estuda algoritmos que aprendem com dados.
\end{glossario}
```

### Lista de equações (adicionar à lista de equações)
Para inserir uma entrada na lista de equações (`loe`) use `\\addtoequationlist{Texto da entrada}` logo após a equação ou no caption apropriado:

```latex
\begin{equation}
  E = mc^2
  \label{eq:energia}
\end{equation}
\\addtoequationlist{Equação da energia (\\ref{eq:energia})}
```

### Inserir figuras, tabelas, quadros e gráficos (helpers)
O template fornece comandos utilitários para padronizar figuras, tabelas, quadros e gráficos.

Exemplo de figura:
```latex
\\inserirfigura[width=0.6\\textwidth]{img/exemplo.png}{Legenda da figura}{Fonte: autor}{fig:exemplo}
```

Exemplo de tabela (o terceiro argumento é o código da tabela — `tabular`):
```latex
\\inserirtabela{Legenda da tabela}{tab:exemplo}{%
  \\begin{tabular}{ll}
    A & B \\\
  \\end{tabular}%
}{Fonte: autor}
```

Exemplo de quadro:
```latex
\\inserirquadro{Título do quadro}{qua:ex}{Texto do quadro}{Fonte: autor}
```

Exemplo de gráfico (usando `inserirgrafico`):
```latex
\\inserirgrafico[width=0.8\\textwidth]{img/grafico.png}{Legenda do gráfico}{Fonte: dados}{gr:ex}
```

Exemplo de elemento gráfico genérico (passar o tipo de ambiente: `grafico` ou `quadro` etc):
```latex
\\inserirelementografico[width=\\linewidth]{grafico}{img/grafico.png}{Legenda}{Fonte}{gr:label}
```

### Algoritmos / blocos de código
Use `\\algoritmocaption{Título}{rotulo}` para registrar o algoritmo na lista e rotulá-lo; em seguida inclua o bloco `lstlisting`:

```latex
\\algoritmocaption{Algoritmo Exemplo}{alg:ex}
\\begin{lstlisting}[language=Python]
def exemplo():
    print("Olá mundo")
\\end{lstlisting}
```

### Helpers adicionais
- `\\notarodape{texto}`: atalho para inserir nota de rodapé.
- `\\fonte{texto}`: insere a legenda de fonte abaixo de figuras/tabelas/quadros.

----