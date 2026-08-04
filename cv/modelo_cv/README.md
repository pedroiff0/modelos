# Curriculum Vitae

---

## Build multi-idioma (Makefile)

Este repositório inclui um `Makefile` com alvos para compilar o CV nos quatro
idiomas suportados:

```bash
make englishCV      # inglês
make portugueseCV   # português
make spanishCV      # espanhol
make frenchCV       # francês
make all            # compila os quatro
make clean          # remove auxiliares (mantém .pdf e .tex)
make distclean      # remove PDFs e auxiliares
```

### Arquivos por idioma

| Idioma     | Conteúdo (`\input`) | Documento principal | Sidebar       |
|------------|---------------------|---------------------|---------------|
| Português  | `portuguese.tex`    | `portugueseCV.tex`  | `page1sidebar.tex` |
| Inglês     | `english.tex`       | `englishCV.tex`     | `page1sidebar.tex` |
| Espanhol   | `spanish.tex`       | `spanishCV.tex`     | `page1sidebarES.tex` |
| Francês    | `french.tex`        | `frenchCV.tex`      | `page1sidebarFR.tex` |

> `page1sidebar` (PT/EN), `page1sidebarES` e `page1sidebarFR` são traduções
> diretas uma das outras (Premiações/Premios/Prix, Estatísticas, Programação,
> Línguas).

O `main.tex` é um wrapper legado que compila PT + EN juntos; para um idioma
específico, use o respectivo `*CV.tex`.

### Dependências

- `latexmk` + LuaLaTeX (`lualatex`).
- Fonte Carlito (via `\setmainfont` quando XeLaTeX/LuaLaTeX) ou Lato (`[default]`).
- Font Awesome + academicons (ícones `\fa...` / `\ai...`).

### Notas

- Edição de dados pessoais e conteúdo: altere `\\name`, `\\tagline`,
  `\\personalinfo` e as seções (`\\cvsection`, `\\cvevent`, `\\cvtag`,
  `\\cvskill`) no arquivo de idioma correspondente.
- Foto: `\\photo{<tamanho>}{<arquivo>}` (atualmente `curriculo` / `curriculo.jpeg`).
- Bibliografia: `sample.bib` (`biblatex`); use `\\nocite{*}` para listar tudo.
- Não remova as macros `\\fa...`/`\\ai...`; se um ícone não renderizar, troque o
  motor para LuaLaTeX ou instale as fontes.

---

## CV em Markdown

Versão em texto puro (gerada a partir do conteúdo de `portuguese.tex`,
espelhada em `english.tex` / `spanish.tex` / `french.tex`).

### Pedro H. R. de Andrade
**Engenharia de Computação**

- Email: pedroiff0@gmail.com
- Local: Bom Jesus do Itabapoana, Brasil
- Página: https://pedroiff0.github.io/webpage
- LinkedIn: https://www.linkedin.com/in/pedroiff0/
- Google Scholar: https://scholar.google.com.br/citations?user=qG9tHGEAAAAJ&hl=pt-BR
- GitHub: https://github.com/pedroiff0
- ORCID: https://orcid.org/0009-0003-6724-4640
- Lattes: http://lattes.cnpq.br/6818168089966785

#### Formação Acadêmica
- **Bacharelado em Engenharia de Computação** — Instituto Federal Fluminense *Campus* Bom Jesus do Itabapoana — Agosto 2023 -- presente — Rio de Janeiro, Brasil
- **Técnico em Informática** — Instituto Federal Fluminense *Campus* Bom Jesus do Itabapoana — Fev. 2020 -- Dez. 2022 — Rio de Janeiro, Brasil

#### Projetos de Pesquisa
- **Análise de simulações dinâmicas de aglomerados de galáxias em fusão**
  Instituto Federal Fluminense *Campus* Bom Jesus do Itabapoana — Setembro 2022 -- Março 2023
  Bolsista (Iniciação Científica Júnior - CNPq). Orientadora: Dra. Ana Cecília Soja.
- **MobFog no IFFMaker**
  Instituto Federal Fluminense *Campus* Bom Jesus do Itabapoana — Agosto 2023 -- Fevereiro 2024
  Bolsista (Iniciação Científica - IFF). Orientadora: Dra. Ana Cecília Soja.
- **Simulando o Impacto de Satélites em Observações Astronômicas**
  Instituto Federal Fluminense *Campus* Bom Jesus do Itabapoana — 2025 -- presente
  Bolsista (Iniciação Científica - CNPq). Orientadora: Dra. Ana Cecília Soja.
- **Detecção de Anomalias em Estrelas da Via Láctea: Explorando Dados do Gaia e Outros Surveys com Aprendizado de Máquina**
  Instituto Federal Fluminense *Campus* Bom Jesus do Itabapoana — 2024 -- presente
  Bolsista (Iniciação Científica - CNPq). Orientadoras: Dra. Ana Cecília Soja e Dra. Maria Luiza Linhares Dantas.

#### Eventos
**Feiras de Ciências**
- 21ª Feira Brasileira de Ciências e Engenharia — Pôster (USP) — Março 2023 — São Paulo, Brasil
- 40ª Mostra Internacional de Ciências e Tecnologia — Pôster (Fundação Libelato) — Outubro 2023 — Rio Grande do Sul, Brasil
- IX Feira Brasileira de Iniciação Científica — Pôster (Pomerode) — Setembro 2024 — Santa Catarina, Brasil
- XVI Mostra Científica e Tecnologia do Instituto Açaí — Pôster (UFPA) — Dezembro 2025 — Belém, Brasil

**Congressos**
- XLVIII Reunião Anual da Sociedade Astronômica Brasileira — Pôster (Caxambu) — Setembro 2025 — Minas Gerais, Brasil

#### Áreas de Interesse
Estrelas · Via Láctea · Arqueologia Galática · Evolução Estelar · Quântica · Física Computacional · Aprendizado de Máquina

#### Premiações (sidebar)
- IX FEBIC — 3º Lugar (Graduação) com "Simulando o Impacto de Satélites em Observações Astronômicas"
- XVI MCTIA — 1º Lugar (Graduação) com "Simulando o Impacto de Satélites em Observações Astronômicas"

#### Estatísticas (sidebar)
- 1 Apresentação Oral (Congressos Nacionais)
- 6 Pôsteres (Eventos Nacionais e Internacionais)
- 5 Feiras de Ciências/Congressos

#### Programação (sidebar)
Python · Git · GitHub · LaTeX · C++ · Java · NodeJS

#### Línguas (sidebar)
- Português (5/5)
- Inglês (4/5)
- Espanhol (2/5)

#### Publicações
- Link NASA ADS: https://ui.adsabs.harvard.edu/public-libraries/lIX355U5T0-y1Y-ic8QO5Q
- (artigo em proceedings — ver `sample.bib`)

Última atualização: 4 de agosto de 2026
