# Pasta de imagens

Coloque aqui as imagens (figuras, gráficos, diagramas) referenciadas no seu
relatório. Use nomes de arquivo sem espaço e sem acento (ex: `diagrama-fluxo.png`,
não `Diagrama Fluxo.png`).

Para inserir uma figura no texto, use a macro `\inserirfigura`:

```latex
\inserirfigura[opts]{nome-do-arquivo.png}{legenda longa}{legenda curta}{fonte}{fig:label}
```

Onde:
- `[opts]` (opcional): opções passadas ao `\includegraphics`, ex: `width=0.8\linewidth`.
- `{nome-do-arquivo.png}`: caminho do arquivo relativo a esta pasta `img/`.
- `{legenda longa}`: legenda completa que aparece sob a figura.
- `{legenda curta}`: legenda curta que aparece na Lista de Figuras.
- `{fonte}`: fonte da figura (ex: "O autor, 2026" ou uma referência bibliográfica).
- `{fig:label}`: rótulo para referenciar a figura no texto com `\ref{fig:label}`.
