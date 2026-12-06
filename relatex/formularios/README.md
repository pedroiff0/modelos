# Modelo: formularios

Formulário em A4 paisagem com 5 colunas, derivado do projeto `formularios-ea`. O `forms.sty` traz as caixas `\formulabox`, `\subformulabox`, `\calcbox`, `\constbox` e o ambiente `deducao` com `\deducaostep` para deduções passo a passo.

O conteúdo entra depois do marcador `% CONTEUDO-FORMULARIO` do `main.tex`, normalmente dentro de `\begin{multicols*}{5} ... \end{multicols*}`.

## Modos

A opção da classe escolhe o estilo: `\documentclass[detalhado]{formulario}` mostra descrições, exemplos resolvidos (`\calcbox`) e deduções; `\documentclass[compacto]{formulario}` (padrão do modelo) gera uma página só com título e fórmula de cada caixa, em 6 colunas. Texto que só deve aparecer no modo detalhado vai em `\detalhe{...}`.
