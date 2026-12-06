# Apostila ABNT para LaTeX (`apostila-abnt`)

Material de referência do curso de **LaTeX e Escrita Acadêmica** (IFFlu, *Campus* Bom Jesus do Itabapoana), aplicado ao ReLaTeX. Usa a classe `ifftese` (capa, folha de rosto, resumo, sumário, seções numeradas, uma coluna). Cada capítulo traz uma norma da ABNT em exemplos prontos para copiar.

Capítulos atuais: **NBR 6023:2025 (referências)** — 286 exemplos dos itens 7, 8 e 9 da norma. Esqueleto das próximas normas em `capitulos/proximas-normas.tex`.

## Como cada exemplo aparece

1. título descritivo e item da norma (`NBR 6023:2025, item 7.1.1 · essenciais`);
2. **Entrada BibTeX** (chave legível, ex.: `monografia-no-todo-ess-01`; `ess` = elementos essenciais, `comp` = complementares);
3. **Citação no texto**: `\cite` e `\citeonline` com o resultado;
4. **Referência na lista final**, como a norma pede (a lista completa, gerada por `abntex2-alf`, fecha o documento).

## Estrutura

| Onde | O que é |
|---|---|
| `main.tex` | Metadados (classe `ifftese`), pré-textuais e `\input` dos capítulos. |
| `apostila.sty` | Blocos de exemplo (`exemploabnt`, `entradabib`, `\citacao`, `refnorma`). |
| `capitulos/apresentacao.tex` | Como ler a apostila, convenções e campos do estilo. |
| `capitulos/nbr6023/modelos.tex`, `elementos.tex`, `ordenacao.tex` | Capítulos da NBR 6023; cada um faz `\input` dos grupos `NN-NN-*.tex`. |
| `bib/NN-NN-*.bib` | Entradas BibTeX de cada grupo (acentos em TeX: o `bibtex8` não lê UTF-8). |
| `metadados.sty`, `latexmkrc` | Do modelo `ifftese`; `latexmkrc` força `bibtex8`. |

## Convenções do estilo (`abntex2-alf`)

- Lista: SOBRENOME em maiúsculas; texto (`\cite`, `\citeonline`): Pascal case.
- Autor pessoal `Sobrenome, Prenome`; sobrenome composto hispânico entre chaves; `Filho`, `Neto`, `Sobrinho`, `Júnior` acompanham o sobrenome anterior.
- Autor institucional `author = {BRASIL}`; sem autor, a entrada começa pelo título.
- Palavras de título com maiúscula própria entre chaves: `{Tucujús}`.
- `address`/`publisher` ausentes viram `[S. l.]` e `[s. n.]`.
- `urlaccessdate = {AAAA-MM-DD}` vira `Acessado em: D de mês de AAAA`; URL sem `<>`.
- Mais de 4 autores saem com `et al.` (opção das classes IFF).

Tipos extras: `@periodical`, `@legislation`, `@jurisprudence`, `@audiovisual`, `@patent`. Campos extras: `furtherresp`, `paralleltitle`, `bookauthor`, `bookresp`, `booknote`, `inlabel`, `legtype`, `legsummary`, `legnote`, `court`, `journalsubtitle`, `applicant`, `attorney`, `holder`, `filed`, `granted`, `ipc`, `doi`, `urlaccessdate`.

## Como esta apostila é gerada

Gerada por `scripts/nbr6023/build.py` (repositório do ReLaTeX) a partir da transcrição da norma (`scripts/nbr6023/src/*.nbr`); `check.py` compila todas as entradas e confere cada referência com o texto da norma (286/286). Não edite os arquivos gerados à mão.
