# Modelo: resumo-estudo

Resumo de estudo de disciplina com a identidade do IFF (cores do `iff-cores.sty`) e sem as regras da ABNT: nada de capa, folha de rosto, resumo/abstract ou ficha. A 1ª página abre com a faixa de `\cabecalhoestudo` e um sumário curto, e o conteúdo começa logo abaixo. Primeiro uso: "Resumo da 1ª prova — Comunicação de Dados (cap. 3)".

## Classe `resumoestudo`

Opções: `gabaritofim` (padrão, respostas reunidas em `\imprimirgabarito`), `gabaritojunto` (resposta abaixo de cada questão), `gabaritooculto` (lista para treinar), `semsumario`, `10pt`/`11pt`/`12pt`.

Metadados: `\titulo`, `\subtitulo`, `\disciplina`, `\professor`, `\periodo`, `\data`, `\autor`, `\origem` (linha em itálico sobre a origem do material, por exemplo o uso de IA).

## Ambientes (`estudo.sty`)

- Caixas: `definicao`, `formula`, `dica`, `pegadinha`, `resumo`, todas com título opcional `[...]`.
- `exemplo[número ou título]` com `\resolucao` e `\resposta{...}`.
- `formulario[colunas]` com `\item[Nome] fórmula`.
- `questao[assunto]` seguida de `gabarito`; `\imprimirgabarito` no fim do documento.
- Código: `lstlisting[language=Java|SQL|Python|C]`, com acentos.
- Ondas digitais: `\begin{ondas}{0,1,0,1} \onda{NRZ-L}{1}{1,-1,1,-1} \onda{Manchester}{2}{1,-1,-1,1,1,-1,-1,1} \end{ondas}`; o 2º argumento é quantos níveis por bit e os níveis são 1, 0 e -1.
- TikZ carregado com `arrows.meta`, `positioning` e `calc`.

Seções em `secoes/NN-nome.tex`, incluídas por `\input` no `main.tex`.
