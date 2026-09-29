---
name: iff-classes
description: Diretrizes de customização e manutenção das classes LaTeX institucionais do IFF.
---

# IFF Classes Skill — Modelos IFF

Instruções para edição de classes `.cls`:

1. **Localização Canônica:**
   - As classes residem em `classes-iff/`.
2. **Atualização de Versão:**
   - Incrementar versão e data na declaração `\ProvidesClass{iff...}[YYYY/MM/DD vX.X.X]` no cabeçalho do arquivo.
3. **Distribuição para o ReLaTeX:**
   - Sempre que uma classe for atualizada aqui, sincronizar com `relatex/texmf/tex/latex/iff/`.
