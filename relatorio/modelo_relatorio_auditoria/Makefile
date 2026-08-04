# =============================================================================
# Relatório de auditoria — modelo genérico
# =============================================================================
DOC   = modelo
TEX   = pdflatex -interaction=nonstopmode -file-line-error
ZIP   = $(DOC).zip

.PHONY: all final view zip clean distclean

# Três passadas: sumário, referências cruzadas e o total de páginas do rodapé
# (\pageref{LastPage}), que só estabiliza depois que a paginação para de mudar.
all:
	$(TEX) $(DOC).tex
	$(TEX) $(DOC).tex
	$(TEX) $(DOC).tex

# Versão de entrega: sem as marcações de pendência.
final:
	sed -i 's/\[rascunho\]{relatorioauditoria}/[entrega]{relatorioauditoria}/' $(DOC).tex
	$(TEX) $(DOC).tex
	$(TEX) $(DOC).tex
	$(TEX) $(DOC).tex
	sed -i 's/\[entrega\]{relatorioauditoria}/[rascunho]{relatorioauditoria}/' $(DOC).tex
	@echo ">> $(DOC).pdf gerado na versão de entrega."

view: all
	xdg-open $(DOC).pdf >/dev/null 2>&1 &

# Pacote pronto para subir no Overleaf.
zip: clean
	rm -f $(ZIP)
	zip -r $(ZIP) $(DOC).tex relatorioauditoria.cls marca.sty empresa.sty \
	    secoes dados figuras README.md Makefile -x '*.gitkeep'
	@echo ">> $(ZIP) pronto para upload no Overleaf."

clean:
	rm -f *.aux *.log *.out *.toc *.loq *.lof *.lot *.fls *.fdb_latexmk \
	      *.synctex.gz secoes/*.aux dados/*.aux

distclean: clean
	rm -f $(DOC).pdf $(ZIP)
