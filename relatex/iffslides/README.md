# Template: Slides de apresentação (iffslides)

Apresentação Beamer com a classe `iffslides` (16:9).

## Estrutura de arquivos

| Onde | O que editar |
|---|---|
| `main.tex` | Metadados (`\title`, `\subtitle`, `\author`, `\institute`, `\email`) e os slides (`\begin{frame}...\end{frame}`). |

Imagens: crie `img/` e use `\includegraphics[width=0.8\linewidth]{img/arquivo.png}`.

## Como compilar

- Clique em **Recompilar**. O compilador padrão é **pdfLaTeX**.
- Se algo parecer "preso": **Recompilar > Recompilar do zero**.

## Dicas

- Um frame = uma ideia; use `\begin{itemize}`, `\pause` e blocos (`block`, `alertblock`).
- Para citar, crie `referencias.bib` e use `\cite` + `\printbibliography`/`\bibliography` conforme o exemplo do `main.tex`.
- Resumo/abstract não são exigidos em slides.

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
