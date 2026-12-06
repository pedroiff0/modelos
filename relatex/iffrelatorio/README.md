# Template: Relatório técnico/científico (iffrelatorio)

Projeto ReLaTeX com a classe `iffrelatorio` (normas ABNT NBR 14724, 6023, 6024, 10520).

## Estrutura de arquivos

| Onde | O que editar |
|---|---|
| `main.tex` | Metadados no topo (`\aluno`, `\titulo`, `\orientador`, `\curso`...), pré-textuais e a ordem dos capítulos (`\input{capitulos/...}`). |
| `capitulos/` | Um `.tex` por capítulo (`introducao`, `metodologia`, `desenvolvimento`, `conclusao`). Para criar outro, crie o arquivo e adicione `\input{capitulos/nome}` no `main.tex`. |
| `referencias.bib` | Base BibTeX (todas as obras citadas). |
| `img/` | Figuras (`.png`, `.jpg`, `.pdf`), sem espaços ou acentos no nome. |
| `codes/` | Códigos-fonte para listagens. |
| `latexmkrc` | Configuração do latexmk/bibtex8. Não apague. |

## Como compilar

- Clique em **Recompilar** (canto superior do editor). O compilador padrão é **pdfLaTeX** via **latexmk**.
- Se algo parecer "preso" (sumário, referências, listas): menu **Recompilar > Recompilar do zero** e compile de novo.
- O arquivo `latexmkrc` na raiz já configura o `bibtex8` para o estilo ABNT; não apague.
- Erros aparecem no painel de logs; o primeiro erro costuma ser o real, corrija-o e recompile.

## Elementos pré-textuais obrigatórios (ABNT)

No `main.tex`, nesta ordem (blocos marcados `[OBRIGATÓRIO]`):

1. **Capa** e **folha de rosto**: geradas dos metadados (`\titulo`, `\aluno`, `\orientador`...).
2. **Ficha catalográfica / folha de aprovação**: preencha os metadados correspondentes.
3. **Resumo + palavras-chave** em português: `\resumo{texto}{palavras}` (150 a 250 palavras).
4. **Abstract + keywords** em inglês: `\abstractabnt{text}{keywords}` (obrigatório, tradução do resumo).
5. **Sumário**: `\tableofcontents`.
Opcionais: dedicatória, agradecimentos, epígrafe, listas (`\imprimirListas`). Apague o bloco se não usar.

## Como citar

1. Adicione a entrada BibTeX em `referencias.bib` (ex.: `@book{silva2020, author={...}, title={...}, ...}`).
2. No texto: `\cite{silva2020}` (autor-data, ex.: "Silva (2020)" ou "(SILVA, 2020)" conforme a classe) ou `\citeonline{silva2020}` quando disponível.
3. Só aparecem nas referências as obras efetivamente citadas. Recompile 2x se a citação sair como `?`.

## Figuras, tabelas e listas

- **Figuras**: coloque o arquivo em `img/` e use `\inserirfigura` (veja `img/LEIAME.md`). Referencie com `\ref{fig:rotulo}`.
- **Tabelas**: use o snippet do botão IFF ou `\begin{table}...\end{table}` com `\caption`, `\label` e fonte logo abaixo.
- **Código**: ponha o arquivo em `codes/` (exemplo em `codes/exemplo.txt`) e inclua com o ambiente de listagem da classe.
- **Listas de figuras/tabelas/siglas/símbolos**: `\imprimirListas` só imprime o que tiver itens; registre siglas com `\addtoSiglas{IFF}{IFF}{Instituto Federal Fluminense}`.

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

## `metadados.sty` e opções de formatação (obrigatório)

Todo projeto `iffrelatorio` nasce com **`metadados.sty`** na raiz e **nunca deve ser removido**: a classe o carrega automaticamente e ele concentra as condicionais do documento (valores `sim` | `nao`). Padrões: `sumarioescada=nao`, `numeracaoPorSecao=nao`, `cabecalho=nao`, `rodape=nao`, `corlink=sim`, `legendacurta=nao`, `capaiff=nao`, `figuracaminho=img`, `frenteVerso=sim`.

- Para mudar uma opção, edite o valor em `metadados.sty` (por exemplo `\sumarioescada{sim}`) **ou** declare-a no `\documentclass[...]` do `main.tex` (por exemplo `\documentclass[relatorio,sumarioescada=sim]{iffrelatorio}`). A opção do `\documentclass` tem precedência.
- Não use `twoside`/`oneside`: use `frenteVerso=sim|nao`.
- Em `metadados.sty` também ficam as macros científicas (`\feh`, `\mgfe`, `\teff`, `\logg`, `\sel`, `\estrela`) e os campos do estudante, banca e ficha catalográfica.
- Agentes: ao criar o projeto, confirme que `/metadados.sty` existe (`POST /agent-gateway/projects/:id/metadados` o cria se faltar). Mudanças nas opções `sim`/`nao` são propostas em `/metadados.sty` (mode `replace`, âncora = a linha atual, ex.: `\cabecalho{nao}`). A linha `\documentclass` só aceita troca de opções, mantendo a mesma classe.

## Elementos pré e pós-textuais por chaves (`\preTextuais` / `\posTextuais`)

O `main.tex` não monta mais a sequência de páginas à mão. Duas chamadas fazem tudo, na ordem ABNT (capa, folha de rosto, ficha, errata, folha de aprovação, dedicatória, agradecimentos, epígrafe, resumo, abstract, listas, sumário; depois referências, glossário, apêndices, anexos, índice):

```
\preTextuais{ ficha=sim, errata=auto, banca=sim, dedicatoria=auto, agradecimentos=auto, epigrafe=auto,
              resumo=sim, abstract=sim, listas=auto, sumario=sim }
\posTextuais{ referencias=referencias, glossario=nao, apendices=nao, anexos=nao, indice=auto }
```

- `sim` imprime, `nao` não imprime, `auto` imprime só se o campo estiver preenchido.
- Os campos ficam no preâmbulo: `\dedicatoriatexto{}`, `\agradecimentostexto{}`, `\epigrafetexto{}`, `\epigrafeautor{}`, `\erratatexto{}`, `\resumotexto{}`, `\palavraschave{}`, `\abstracttexto{}`, `\keywords{}`. Vazio = o elemento não aparece e não gera página em branco.
- `apendices`/`anexos`: nome de um arquivo em `capitulos/` (sem `.tex`); dentro dele use `\capituloapendice{Título}` ou `\capituloanexo{Título}`.
- Se alguém esquecer a transição para o corpo do texto, a classe a faz sozinha e avisa no log. Os comandos antigos (`\pretex`, `\capa`, `\resumo`...) continuam funcionando.
- Agentes: edite os campos e as chaves por proposta no `main.tex`; não monte a sequência de páginas manualmente.

## Modo avançado (somente na criação do projeto)

Na página "Novo projeto IFF", usuários experientes podem marcar "quero ter acesso à classe e aos macros". Há uma confirmação ("qualquer modificação pode entrar em desacordo com a ABNT/IFF e não é de responsabilidade do ReLaTeX"). O projeto recebe cópias editáveis de `iffrelatorio.cls`, `macros.sty`, `iaparagrafo.sty` e `abntex2-alf.bst`, com um aviso no topo e um `LEIAME-modo-avancado.md`. Sem isso, a classe é a oficial e fica protegida. O modo avançado não está disponível pela API do gateway.
