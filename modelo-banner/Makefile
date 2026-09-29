MAIN = main
PDF = $(MAIN).pdf

.PHONY: all clean distclean watch

all: $(PDF)

$(PDF): $(MAIN).tex
	latexmk -pdf -interaction=nonstopmode -synctex=1 $(MAIN).tex

watch:
	latexmk -pvc -pdf -interaction=nonstopmode -synctex=1 $(MAIN).tex

clean:
	latexmk -c
	rm -f *.aux *.log *.out *.toc *.nav *.snm *.vrb *.synctex.gz

distclean: clean
	rm -f $(PDF)
