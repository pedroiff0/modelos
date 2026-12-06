# Template: Pôster científico (iffposter)

Pôster com a classe `iffposter`, em um único `main.tex`.

## Estrutura de arquivos

| Onde | O que editar |
|---|---|
| `main.tex` | Metadados (`\title`, `\author`, `\institute`) e os blocos do pôster (introdução, métodos, resultados, conclusão, referências). |
| `latexmkrc` | Configuração do latexmk/bibtex8. Não apague. |

Imagens: suba em uma pasta `img/` e use `\includegraphics[width=\linewidth]{img/arquivo.png}`. Referências: crie `referencias.bib` se for citar com `\cite`.

## Como compilar

- Clique em **Recompilar** (canto superior do editor). O compilador padrão é **pdfLaTeX** via **latexmk**.
- Se algo parecer "preso" (sumário, referências, listas): menu **Recompilar > Recompilar do zero** e compile de novo.
- O arquivo `latexmkrc` na raiz já configura o `bibtex8` para o estilo ABNT; não apague.
- Erros aparecem no painel de logs; o primeiro erro costuma ser o real, corrija-o e recompile.

## Dicas

- Texto curto, fontes grandes e figuras legíveis a 1 m de distância; ajuste o conteúdo por bloco em vez de reduzir fonte.
- Keywords são opcionais em pôsteres; resumo/abstract não são exigidos.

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
