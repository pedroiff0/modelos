# Guia de Contribuição — Modelos IFF

Agradecemos o interesse em contribuir com os **Modelos Institucionais IFF**!

---

## 1. Diretrizes de Contribuição

- **Normas e Padrões:** Todos os modelos devem seguir estritamente as diretrizes de identidade visual do IFF e normas técnicas da ABNT.
- **Commits:** Seguir Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`).
- **Estrutura de Modelos:**
  - Cada modelo deve conter seu arquivo principal (ex: `artigo.tex`), metadados em diretório dedicado (`metadados/`) e Makefile local.

---

## 2. Testes de Compilação

Antes de submeter um Pull Request, certifique-se de validar a compilação localmente:
```bash
make -C modelo-artigo
make -C modelo-slides
make clean
```
