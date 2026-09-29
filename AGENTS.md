# AGENTS.md — Modelos Institucionais IFF

> Diretrizes e regras operacionais para Agentes de IA no repositório `modelos`.

---

## 1. Visão Geral
- **Repositório:** `pedroiff0/modelos` (`~/Repositorios/academicos/modelos`).
- **Propósito:** Coleção de modelos e templates institucionais em LaTeX para documentos acadêmicos do Instituto Federal Fluminense (IFF).
- **Modelos:** Artigos (`modelo-artigo/`), Banners (`modelo-banner/`), Relatórios (`modelo-relatorio/`), Slides (`modelo-slides/`), TCC/Monografias (`modelo-tcc/`), além das classes base em `classes-iff/`.

---

## 2. Regras para Agentes

1. **Integridade das Classes Institucionais:**
   - As classes em `classes-iff/` (`iffartigo.cls`, `ifftese.cls`, `iffposter.cls`, `iffslides.cls`) são a fonte canônica para os modelos.
   - Qualquer alteração de layout visual ou norma ABNT deve ser refletida na respectiva classe `.cls`.
2. **Isolamento de Compilação:**
   - Cada pasta de modelo possui seu próprio `Makefile` autônomo com alvos `all`, `clean` e `distclean`.
3. **CI/CD:**
   - Workflow rápido com timeout estrito de 5 minutos (`timeout-minutes: 5`).
