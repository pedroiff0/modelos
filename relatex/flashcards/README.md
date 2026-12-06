# Modelo: flashcards

Cartas de revisão sobre a classe `iffslides`, derivadas do projeto "Revisão de POO I — Flashcards". Cada frame é uma carta: a pergunta aparece primeiro e a resposta no clique seguinte (`\pause`).

## Comandos (`flashcards.sty`)

- `\cartasimples{Seção}{Tipo}{pergunta}{resposta}`: carta curta, sem código.
- `\carta{Tipo}`: numera a carta e põe o subtítulo "Carta N • Tipo" num frame montado à mão.
- Ambientes `frente` (pergunta), `verso` (resposta, com `\pause`) e `aviso[título]`.
- Código: `lstlisting` dentro de `\begin{frame}[fragile]`; a linguagem padrão sai de `\lstset{language=...}` no `main.tex`.

## Opções úteis da classe

`handout` imprime pergunta e resposta na mesma página; `tema=escuro`/`claro`; `aspectratio=169` (padrão do modelo).
