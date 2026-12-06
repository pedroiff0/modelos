# Diário de Bordo (`diariobordo.cls`)

Classe LaTeX embutida no sistema (`texmf/tex/latex/iff/`), colorida, enxuta e livre das regras da ABNT, inspirada na identidade visual do `ifftese`. Sem pré-textuais nem pós-textuais obrigatórios.

## Opções da classe (compatíveis com `ifftese`)

- **Papel (margens padrão 2 cm):** `a4` (padrão) | `b5` | `a5` (ou `papel=a4|b5|a5`)
- **Frente e verso:** `oneside` (padrão) | `twoside` | `frenteVerso=sim|nao`
- **Cabeçalho:** `header` / `cabecalho=sim` (padrão) | `noheader` / `cabecalho=nao`
- **Rodapé:** `footer` / `rodape=sim` (padrão) | `nofooter` / `rodape=nao`
- **Sumário (1 coluna):** `sumario` / `sumario=sim` (padrão) | `nosumario` / `semsumario` / `sumario=nao`
- **Tema:** `tema=verde` (padrão IFF) | `tema=azul` | `tema=roxo` | `tema=escuro`
- **Corpo e espaçamento:** `10pt` | `11pt` (padrão) | `12pt` | `compacto`
- **Imagens:** `figuracaminho=img` (padrão)

## Ambientes e macros

- **Estrutura:** `\cabecalhodiario`, `\semana[objetivo]{título}`, `\entrada{DD/MM/AAAA}{título}`.
- **Tarefas:** `\begin{tarefas}[Título] ... \end{tarefas}` com `\feito`, `\fazendo`, `\todo`, `\bloqueado`, `\cancelado`, além de `\status{...}` e `\progresso{0..100}`.
- **Caixas do diário:** `reuniao`, `discussao`, `decisao`, `problema`, `ideia`, `nota`.
- **Cronograma (Gantt):** `cronograma` sobre `pgfgantt` (`expand chart=\linewidth`), com `\ganttfase`, `\gantttarefa` e `\ganttmarco`.
- **Ambientes do `ifftese` incluídos:** `iff-codigo` (`lstlisting`, `Pseudo`, `output`, `latex`), `iff-floats` (`quadro`, `grafico`, `fluxograma`, `diagrama`, `esquema`, `algoritmo`, `saida`, `\fonte`), `iff-inserir` (`\inserirfigura`, `\inserirtabela`, `\inserirquadro`, `\inserirgrafico`) e `iff-ambientes` (`atencao`, `importante`, `definicao`, `exemplo`, `teorema`, `desafio`, `observacao`, etc.).
