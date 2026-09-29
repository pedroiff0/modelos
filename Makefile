# =============================================================================
# MAKEFILE RAIZ — ECOSSISTEMA DE MODELOS INSTITUCIONAIS IFFLU
# Compilação e limpeza unificada de todos os modelos acadêmicos
# =============================================================================

SUBDIRS = modelo-relatorio modelo-slides modelo-tcc modelo-artigo modelo-banner

.PHONY: help all clean distclean lint $(SUBDIRS)

help: ## Exibe a lista de comandos disponíveis
	@echo "Comandos disponíveis em Modelos IFF:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-18s\033[0m %s\n", $$1, $$2}'

all: $(SUBDIRS) ## Compila todos os modelos em PDF

$(SUBDIRS):
	@echo "================================================================="
	@echo "===> Compilando modelo: $@..."
	@echo "================================================================="
	@$(MAKE) -C $@

lint: ## Valida existência de classes institucionais e arquivos raiz
	@test -d classes-iff || (echo "classes-iff faltando" && exit 1)
	@echo "Estrutura dos modelos IFF válida."

clean: ## Limpa arquivos auxiliares em todos os subdiretórios
	@for dir in $(SUBDIRS); do \
		echo "===> Limpando arquivos auxiliares em $$dir..."; \
		$(MAKE) -C $$dir clean; \
	done

distclean: ## Limpeza completa (incluindo PDFs) em todos os subdiretórios
	@for dir in $(SUBDIRS); do \
		echo "===> Limpeza completa (incluindo PDFs) em $$dir..."; \
		$(MAKE) -C $$dir distclean; \
	done
