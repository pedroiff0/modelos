# Template: Pôster EAMC 2027 (eamc-poster)

Pôster do Encontro Acadêmico de Modelagem Computacional (LNCC), tema beamerposter **Gemini**, em um único `main.tex`.

## Estrutura

| Onde | O que editar |
|---|---|
| `main.tex` | Título, autores, instituições e blocos do pôster. |
| `poster.bib` | Referências (`\cite`). |
| `logos/` | `titulo_poster.png` (faixa do título), `logo.png`, `example.png` (substitua pelas suas figuras). |
| `latexmkrc` | Força **LuaLaTeX** (o tema Gemini usa `fontspec`). Não apague. |

## Como compilar

Compilador **LuaLaTeX** via latexmk (definido no `latexmkrc`). Se o Overleaf usar outro compilador, escolha **LuaLaTeX** no menu do projeto.
Origem: modelo oficial `EAMC_2027_Poster.zip`; tema Gemini de Anish Athalye (licença MIT).
