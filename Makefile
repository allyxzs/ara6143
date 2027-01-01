CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6143
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6143 demo
grafico:
	./bin/ara6143 grafico assets/grafico.svg
serve:
	./bin/ara6143 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6143 demo
	./bin/ara6143 grafico /tmp/ara6143-grafico.svg
	diff assets/grafico.svg /tmp/ara6143-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6143-bin
clean:
	rm -f bin/ara6143
