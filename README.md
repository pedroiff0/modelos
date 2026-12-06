# Ecossistema de Modelos e Classes Institucionais \LaTeX{} — IFFlu

Repositório central de classes tipográficas e modelos acadêmicos oficiais do **Instituto Federal de Educação, Ciência e Tecnologia Fluminense (IFFlu)**.

Desenvolvido para assegurar o cumprimento rigoroso e automatizado das normas da **ABNT** (NBR 14724, NBR 6022, NBR 6023, NBR 6028) e normas tabulares do **IBGE**, permitindo que o pesquisador, docente ou discente concentre seus esforços exclusivamente no conteúdo científico sob o paradigma **WYSIWYM** (*What You See Is What You Mean*).

---

## Estrutura do Repositório

```text
modelos/
├── Makefile                     # Compilação e limpeza global de todos os modelos
├── README.md                    # Guia geral do ecossistema e instruções de uso
├── classes-iff/                 # FONTE ÚNICA DA VERDADE (Classes e Estilos)
│   ├── ifftese.cls              # Classe para TCC, Teses, Dissertações e Relatórios
│   ├── iffslides.cls            # Classe Beamer para Apresentações (Padrão CONEPE 2026)
│   ├── iffartigo.cls            # Classe para Artigos Científicos (2 colunas, ABNT NBR 6022)
│   ├── iffposter.cls            # Classe para Pôsteres e Banners (70x100cm / 90x120cm)
│   ├── macros.sty               # Núcleo semântico de comandos, caixas e ilustrações
│   └── metadados.sty            # Folha de preenchimento de variáveis e metadados
│
├── modelo-tcc/                  # Modelo Canônico de TCC / Monografia (ABNT NBR 14724)
├── modelo-relatorio/            # Modelo de Relatório Técnico (Manual do Usuário Oficial)
├── modelo-slides/               # Modelo de Apresentação de Slides (Widescreen 16:9)
├── modelo-artigo/               # Modelo de Artigo Científico (Duas Colunas)
└── modelo-banner/               # Modelo de Pôster / Banner para Mostras Científicas
```

---

## Modelos Prontos para Uso (*Copy-Paste Workflow*)

Cada pasta de modelo é totalmente **autocontida**. Para iniciar um novo trabalho acadêmico:

```bash
# 1. Clone o repositório
git clone https://github.com/pedroiff0/modelos.git
cd modelos

# 2. Copie o modelo desejado para sua pasta de trabalho
cp -r modelo-tcc ~/meu-tcc
cd ~/meu-tcc

# 3. Compile com um único comando
make
```

### Resumo dos Modelos

| Diretório | Classe Base | Finalidade | Principais Recursos |
|---|---|---|---|
| `modelo-tcc/` | `ifftese.cls` (`tipo=tcc`) | TCC, Dissertações e Teses | Pré-textuais completos (capa, folha de rosto, aprovação, dedicatória, agradecimentos, epígrafe, resumo, abstract), capítulos modulares e 7 listas de ToC independentes. |
| `modelo-relatorio/` | `ifftese.cls` (`tipo=relatorio`) | Relatórios Técnicos e Acadêmicos | Contém o **Manual do Usuário Oficial** do ecossistema em 21 páginas explicativas com dados de catalogação e convênio. |
| `modelo-slides/` | `iffslides.cls` (Beamer) | Apresentações e Defesas | Formato 16:9 widescreen, régua verde institucional, rodapé `autor \| título \| X/Y`, capa automática, frame wallpaper e encerramento com QR Code. |
| `modelo-artigo/` | `iffartigo.cls` | Artigos de Periódicos e Congressos | Formato em duas colunas com cabeçalho de título e resumo em largura total (*full-width top header*), cabeçalhos `fancyhdr` e ABNT NBR 6022. |
| `modelo-banner/` | `iffposter.cls` | Pôsteres e Banners Científicos | Formato 70\,cm $\times$ 100\,cm (ou 90\,cm $\times$ 120\,cm com opção `maior`), caixas de seção em `tcolorbox`, logos de agências (CNPq, FAPERJ) e legendas inteligentes. |

---

## Modelos do ReLaTeX (`relatex/`)

A pasta `relatex/` traz, diretamente, os modelos usados pelo sistema ReLaTeX (cada um com `main.tex`, classe/estilos e `template.json` com nome, categoria e descrição). Servem também fora do sistema: copie a pasta e compile com `latexmk -pdf main.tex`.

| Pasta | Modelo |
|---|---|
| `relatex/iffdoc/` | Documentação de projeto |
| `relatex/iffdoc-modelagem/` | Modelagem de sistema (ASOO) |
| `relatex/iffrelatorio/` | Relatório |
| `relatex/ifftese/` | Tese / TCC |
| `relatex/iffartigo/` | Artigo |
| `relatex/iffslides/` e `relatex/iffslides-filosofia/` | Slides |
| `relatex/iffposter/` | Pôster |
| `relatex/apostila-abnt/` | Apostila ABNT |
| `relatex/resumo-estudo/` | Resumo de estudo |
| `relatex/flashcards/` | Flashcards (revisão) |
| `relatex/formularios/` | Formulário (folha de fórmulas) |
| `relatex/diario-bordo/` | Diário de bordo |
| `relatex/cartamotivacaoon/` | Carta de motivação |
| `relatex/eamc-poster/` e `relatex/eamc-resumo/` | Pôster e resumo EAMC |
| `relatex/hpc-resumo/` | Resumo HPC (ESD) |

---

## Diferenciação e Listas de Ilustrações Técnicas

O ecossistema implementa separação taxonômica e catalográfica estrita para cada modalidade de elemento visual, garantindo a geração de listas sumárias (**ToC**) dedicadas e condicionais (impressas automaticamente apenas quando o elemento existe no trabalho):

| Elemento | Macro de Inserção | Lista Gerada no Sumário | Norma / Regra de Diagramação |
|---|---|---|---|
| **Figura** | `\inserirfigura[opc]{arq}{legenda}{curta}{fonte}{label}` | `\listoffigures` (Lista de Figuras) | Fotografias, capturas e ilustrações gerais. |
| **Gráfico** | `\inserirgrafico[opc]{arq}{legenda}{curta}{fonte}{label}` | `\listofgraficos` (Lista de Gráficos) | Séries estatísticas, curvas analíticas e histogramas. |
| **Fluxograma** | `\inserirfluxograma[opc]{arq}{legenda}{curta}{fonte}{label}` | `\listoffluxogramas` (Lista de Fluxogramas) | Encadeamentos lógicos e processos operacionais. |
| **Diagrama** | `\inserirdiagrama[opc]{arq}{legenda}{curta}{fonte}{label}` | `\listofdiagramas` (Lista de Diagramas) | Arquiteturas conceituais e diagramas de blocos. |
| **Esquema** | `\inseriresquema[opc]{arq}{legenda}{curta}{fonte}{label}` | `\listofesquemas` (Lista de Esquemas) | Topologias físicas, hardware e circuitos. |
| **Tabela** | `\inserirtabela{legenda}{curta}{label}{conteudo}{fonte}` | `\listoftables` (Lista de Tabelas) | Séries numéricas puras (**sem linhas verticais laterais**, padrão IBGE). |
| **Quadro** | `\inserirquadro{legenda}{curta}{label}{conteudo}{fonte}` | `\listofquadros` (Lista de Quadros) | Dados prioritariamente textuais e conceituais (**bordas fechadas**, padrão ABNT). |

> [!TIP]
> O comando unificado `\imprimirListas` avalia o documento e imprime apenas as listas que de fato contêm ilustrações, evitando páginas em branco ou listas vazias.

---

## Automação com Makefile

Todos os modelos e a raiz do repositório contam com scripts de compilação rápida:

- `make`: Compila o trabalho completo (`latexmk -pdf`), resolvendo automaticamente citações bibliográficas (BibTeX), índices remissivos e referências cruzadas.
- `make watch`: Modo interativo de desenvolvimento (*live-reload* contínuo a cada salvamento).
- `make clean`: Remove arquivos auxiliares temporários (`.aux`, `.log`, `.toc`, `.lof`, `.bbl`, etc.), preservando o PDF final.
- `make distclean`: Remove todos os arquivos gerados, inclusive os arquivos `.pdf`.

---

## Opções Comportamentais das Classes

As classes preservam flexibilidade total através de opções configuráveis tanto na declaração `\documentclass` quanto em `metadados.sty`:

- `corlink={sim|nao}`: Ativa hiperlinks com a paleta de cores institucional verde IFFlu (`#1E823C`) ou mantém preto para impressão oficial.
- `sumarioescada={sim|nao}`: Alterna entre sumário hierárquico com recuo progressivo (*escada*) ou sumário alinhado tradicional.
- `noheader`: Suprime cabeçalhos superiores para diagramações minimalistas.
- `nofooter`: Suprime números de página e rodapés.
- `frenteVerso={sim|nao}`: Formatação de margens alternadas (espelhadas) e início de capítulos em páginas ímpares (recto) para impressão gráfica frente e verso.

---

## Tecnologias

![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white)
![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat&logo=latex&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat&logo=githubactions&logoColor=white)
![Make](https://img.shields.io/badge/Make-6D00CC?style=flat&logo=gnu&logoColor=white)

## Autoria e Licença

Desenvolvido por **Pedro Henrique Rocha de Andrade** no âmbito do **Instituto Federal Fluminense (IFFlu)**, Campus Bom Jesus do Itabapoana.

Distribuído sob licença livre para a comunidade acadêmica e científica.
