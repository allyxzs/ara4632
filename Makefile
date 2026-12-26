CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4632-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4632 demo
grafico:
	./bin/ara4632 grafico assets/grafico.svg
serve:
	./bin/ara4632 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4632 demo
	./bin/ara4632 grafico /tmp/ara4632-grafico.svg
	diff assets/grafico.svg /tmp/ara4632-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4632-bin
clean:
	rm -f bin/ara4632-bin
