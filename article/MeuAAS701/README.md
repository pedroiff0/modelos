# MeuAAS701 — Template mínimo inspirado em AASTeX

Estrutura criada para separar conteúdo em `pretex/`, `tex/` e `postex/`, e prover um pacote `metadata.sty` para metadados do artigo.

Arquivos principais:

- `main.tex` — exemplo de uso (inclui `metadata.sty` e usa `myaaastyle.cls`).
- `myaaastyle.cls` — classe mínima inspirada no padrão AASTeX.
- `metadata.sty` — comandos: `\settitle`, `\setauthors`, `\setaffiliations`, `\setshorttitle`, `\setshortauthors`, `\setkeywords`, `\setdate`.

Estrutura de conteúdo:

- `pretex/` — pré-textos (ex.: `abstract.tex`, `title.tex`).
- `tex/` — capítulos/seções principais (`introduction.tex`, `methods.tex`, ...).
- `postex/` — pós-textos (acknowledgements, referências).

Como usar:

1. Copie a pasta `MeuAAS701` para seu projeto ou aponte `TEXINPUTS` para ela.
2. Compile `main.tex` com `pdflatex` + `bibtex` (ou seu fluxo preferido).

Exemplo rápido de compilação:

```bash
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
```
