# HANDOFF — Modelos Institucionais IFF

## 1. Contexto Rápido
- **Repositório:** `pedroiff0/modelos` (`~/Repositorios/academicos/modelos`).
- **Função Principal:** Suíte de modelos padronizados em LaTeX para documentos acadêmicos do IFF (artigo, banner, relatório, slides e TCC).
- **Classes Base:** Subdiretório `classes-iff/` contendo as implementações `.cls` compartilhadas.

## 2. Arquitetura de Diretórios
- `classes-iff/`: `iffartigo.cls`, `iffposter.cls`, `iffslides.cls`, `ifftese.cls`.
- `modelo-artigo/`: Artigo para periódicos e congressos.
- `modelo-banner/`: Pôster científico.
- `modelo-relatorio/`: Relatórios técnicos e de estágio.
- `modelo-slides/`: Apresentações e defesas.
- `modelo-tcc/`: Monografias de conclusão de curso e dissertações.

## 3. Estado Atual & Diretrizes Operacionais
- **Governança:** AGENTS.md, DESIGN.md, Makefile e templates do GitHub ativos.
- **Comandos Principais:**
  - `make help`: Lista comandos disponíveis.
  - `make all`: Compila todos os modelos em sequência.
  - `make clean`: Limpa arquivos intermediários TeX em todos os modelos.
  - `make distclean`: Remove arquivos intermediários e PDFs compilados.
- **Próximos Passos:**
  - Manter paridade das classes com a distribuição no `relatex` (`texmf/tex/latex/iff/`).
