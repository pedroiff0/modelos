# Template: Artigo científico (iffartigo)

Artigo em duas colunas com a classe `iffartigo` (resumo e abstract na primeira página).

## Estrutura de arquivos

| Onde | O que editar |
|---|---|
| `main.tex` | Metadados no topo (`\title`, `\author`, `\instituicao`, `\email`, `\evento`), `\resumotexto`/`\palavraschave`, `\abstractexto`/`\keywords` e as seções do texto. |
| `referencias.bib` | Base BibTeX. |
| `latexmkrc` | Força `bibtex8` para o estilo ABNT. Não apague. |

Para organizar em arquivos, crie `secoes/` e use `\input{secoes/nome}`; imagens podem ir em `img/` (crie a pasta ao subir o primeiro arquivo).

## Como compilar

- Clique em **Recompilar** (canto superior do editor). O compilador padrão é **pdfLaTeX** via **latexmk**.
- Se algo parecer "preso" (sumário, referências, listas): menu **Recompilar > Recompilar do zero** e compile de novo.
- O arquivo `latexmkrc` na raiz já configura o `bibtex8` para o estilo ABNT; não apague.
- Erros aparecem no painel de logs; o primeiro erro costuma ser o real, corrija-o e recompile.

## Elementos obrigatórios

- **Título, autor(es), instituição e e-mail**: metadados no topo.
- **Resumo + palavras-chave** em português: `\resumotexto{...}` e `\palavraschave{a, b, c}`.
- **Abstract + keywords** em inglês: `\abstractexto{...}` e `\keywords{a, b, c}`.
- Introdução, desenvolvimento, conclusão e **referências** (`\bibliography{referencias}`).

## Como citar

1. Adicione a entrada BibTeX em `referencias.bib` (ex.: `@book{silva2020, author={...}, title={...}, ...}`).
2. No texto: `\cite{silva2020}` (autor-data, ex.: "Silva (2020)" ou "(SILVA, 2020)" conforme a classe) ou `\citeonline{silva2020}` quando disponível.
3. Só aparecem nas referências as obras efetivamente citadas. Recompile 2x se a citação sair como `?`.

## Figuras e tabelas

Use o botão IFF (snippets) ou `\begin{figure}...\includegraphics{img/arquivo.png}...\caption{}\label{fig:x}`; em duas colunas, `figure*`/`table*` ocupam a página toda. Referencie com `\ref{fig:x}`.

## Propostas de IA (`iaparagrafo`)

Agentes de IA não editam seu texto direto: eles enviam **propostas**. Você revisa e aprova em
`/ai-proposals`; o trecho aprovado entra no documento dentro de
`\begin{iaparagrafo} ... \end{iaparagrafo}` (pacote `iaparagrafo`, já carregado no `main.tex`).
Leia, ajuste e depois remova o ambiente quando o texto for definitivamente seu.

## Dica: botão IFF

Na toolbar do editor há o botão **IFF** com snippets prontos (figura, tabela, equação, citação,
quadro, algoritmo etc.). Use-o em vez de decorar a sintaxe.

## Documentação

Guia completo das classes IFF e do ReLaTeX: https://planck.dwelf-bull.ts.net (página inicial e guias); detalhes das classes em `docs/` do repositório relatex
