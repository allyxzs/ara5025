CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5025-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5025 demo
grafico:
	./bin/ara5025 grafico assets/grafico.svg
serve:
	./bin/ara5025 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5025 demo
	./bin/ara5025 grafico /tmp/ara5025-grafico.svg
	diff assets/grafico.svg /tmp/ara5025-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5025-bin
clean:
	rm -f bin/ara5025-bin
