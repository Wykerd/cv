CV := Daniel_Wykerd_CV.yaml

.PHONY: install render pdf watch clean

## install: install RenderCV and dependencies
install:
	pip install -r requirements.txt

## render: build all outputs (PDF, PNG, HTML, Markdown, Typst) into rendercv_output/
render:
	rendercv render $(CV)

## pdf: build the PDF only (skips Markdown, HTML, and PNG)
pdf:
	rendercv render $(CV) -nomd -nohtml -nopng

## watch: re-render automatically whenever the YAML changes
watch:
	rendercv render $(CV) --watch

## clean: remove generated output
clean:
	rm -rf rendercv_output
