# Template: Carta de motivação (cartamotivacaoon)

Carta de motivação em `article` (12 pt, A4).

## Estrutura de arquivos

| Onde | O que editar |
|---|---|
| `main.tex` | Corpo da carta. |
| `variaveis.sty` | Seus dados (nome, destinatário, data...). Edite aqui primeiro. |
| `config.sty` | Fontes, margens e pacotes. |
| `carta_cabecalho.tex` | Cabeçalho. |
| `assinatura_normal.tex` | Bloco de assinatura. |
| `references.bib` | Referências, se houver. |


## Como compilar

- Clique em **Recompilar**. O compilador padrão é **pdfLaTeX**.
- Se algo parecer "preso": **Recompilar > Recompilar do zero**.

## Dica

Mantenha a carta em uma página; revise o tom e os dados em `variaveis.sty` antes de exportar o PDF.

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
