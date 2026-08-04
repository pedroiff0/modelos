# Modelo de Relatório de Auditoria Técnica (LaTeX)

Modelo de relatório técnico corporativo com faixa hexagonal no topo de todas as
páginas, capa centrada na empresa emitente, ficha de identificação, seções
numeradas em três níveis, registro de não conformidades com grau de risco,
folha de assinaturas e contracapa.

Compila sem nenhuma imagem externa e sem pacote fora do TeX Live padrão — a
logomarca é desenhada em TikZ enquanto a arte oficial não for colocada em
`figuras/`.

**Principais pontos**

- Todos os dados variáveis ficam em [`empresa.sty`](empresa.sty) — é o único
  arquivo que se edita para trocar de cliente.
- Os números do levantamento também ficam lá, de modo que texto, tabelas e
  conclusão não possam divergir entre si.
- Dois modos de compilação: `rascunho` (destaca pendências) e `entrega`.
- **Legenda sempre acima do elemento, fonte sempre abaixo** — figuras, tabelas,
  quadros e qualquer flutuante novo.

## Como compilar

```bash
make            # três passadas de pdflatex
make final      # versão de entrega: sem as marcações de pendência
make view       # compila e abre o PDF
make zip        # pacote pronto para o Overleaf
make clean      # remove arquivos auxiliares
```

Sem `make`:

```bash
pdflatex modelo.tex && pdflatex modelo.tex && pdflatex modelo.tex
```

São **três** passadas porque o rodapé traz `página / total` via
`\pageref{LastPage}`: o total só estabiliza depois que a paginação para de
mudar. Com duas passadas o rodapé sai com `??`.

No Overleaf: subir o `.zip`, definir `modelo.tex` como documento principal,
compilador pdfLaTeX.

## Estrutura

| Arquivo | Conteúdo |
|---|---|
| `modelo.tex` | Documento principal: monta capa, ficha, sumário, seções e pós-textuais. |
| `empresa.sty` | **Comece por aqui.** Empresa, equipe, objeto auditado, datas, códigos e números do levantamento. |
| `dados/levantamento-patrimonial.tex` | Tabelas do levantamento. |
| `secoes/*.tex` | Texto, um arquivo por seção (01 a 15). |
| `figuras/` | Fotografias e `logo.png`. |
| `relatorioauditoria.cls` | Leiaute: faixa, margens, títulos, tabelas, capa, não conformidades. Raramente precisa de ajuste. |
| `marca.sty` | Logomarca. |

## Convenções do modelo

### Legenda acima, fonte abaixo

Vale para todo elemento flutuante. Os comandos prontos já fazem isso:

```latex
\inserirfigura[0.8\textwidth]{foto.jpg}{Legenda da figura.}{\fontepadrao}{rotulo}
\inserirtabela{Legenda da tabela.}{rotulo}{<tabular>}{\fontepadrao}
\inserirquadro{Legenda do quadro.}{rotulo}{<tabular>}{\fontepadrao}
```

Rótulos gerados: `fig:rotulo`, `tab:rotulo`, `qua:rotulo`.

Para um ambiente novo, siga a mesma ordem — `\caption` antes do conteúdo,
`\raFonte` depois:

```latex
\begin{figure}[H]
  \centering
  \caption{Legenda.}\label{fig:x}
  <conteúdo>
  \raFonte{\fontepadrao}
\end{figure}
```

`\fontepadrao` expande para "Elaborado pela equipe de auditoria (ano)".

### Marca d'água de pendências

- `\dado{valor}` — valor a confirmar. Sai em laranja no modo `rascunho`, normal
  no modo `entrega`.
- `\nota{recado}` — recado interno da equipe. Some por completo na entrega.

Ambos são robustos a `\MakeUppercase`, de modo que podem ser usados até em
campos que a capa eleva para caixa alta (título, instituição, campus).

### Não conformidades

```latex
\naoconformidade{NC-01}{Título}{ALTO}{\abnt{5410}; \nr{10}}{15 dias}
...texto da constatação...
\acaocorretiva{ação recomendada.}
```

O terceiro argumento aceita `ALTO`, `MEDIO` ou `BAIXO` — **sem acento**, porque
é a chave da comparação interna; o rótulo impresso sai acentuado e colorido. O
comando gera o cabeçalho da NC e o rótulo `sec:NC-01`, referenciável com
`\ref{sec:NC-01}`.

O mesmo `\selorisco{...}` é usado no quadro-resumo e nos blocos individuais, de
forma que o grau exibido nos dois lugares nunca divirja.

### Tabelas

`\racab{...}` para célula de cabeçalho (fundo azul, texto branco) e
`\rasub{...}` para linha de subtotal ou faixa de agrupamento. Colunas `L{}`,
`C{}` e `R{}` são versões de `p{}` com alinhamento.

## Disciplina de auditoria embutida no modelo

O esqueleto das seções carrega, em `\nota{}`, os pontos onde relatórios deste
tipo costumam se contradizer:

1. **Escopo prometido vs. escopo entregue.** Todo item listado na abertura de
   uma seção precisa ser respondido nela. Se a metodologia diz que usuários
   foram ouvidos, os achados têm de aparecer.
2. **Nada é presumido conforme.** O que não foi medido vai para
   *Limitações de escopo* (seção 4.3) e vira recomendação de verificação —
   nunca "presume-se que esteja adequado".
3. **Deficiência descrita é não conformidade registrada.** Se o texto afirma que
   falta algo exigido por norma ou lei, isso entra no registro de NCs com grau e
   prazo, e não numa lista paralela de sugestões.
4. **Grau coerente com a descrição.** Se o texto fala em partes energizadas
   acessíveis, o grau é ALTO.
5. **Números vêm de um lugar só.** `empresa.sty` alimenta texto, tabelas e
   conclusão.
6. **Uma evidência por constatação.** Não reaproveite a foto do ambiente geral
   como evidência específica de uma NC; se o detalhe não foi fotografado,
   registre a pendência com `\nota{}`.

## Exemplo preenchido

Um relatório completo construído sobre este modelo está em
`~/Documentos/latex/Auditoria-2/latex/` (auditoria de laboratório de
informática, 65 páginas, 11 não conformidades).
