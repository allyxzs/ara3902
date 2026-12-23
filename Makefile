CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3902-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3902 demo
grafico:
	./bin/ara3902 grafico assets/grafico.svg
serve:
	./bin/ara3902 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3902 demo
	./bin/ara3902 grafico /tmp/ara3902-grafico.svg
	diff assets/grafico.svg /tmp/ara3902-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3902-bin
clean:
	rm -f bin/ara3902-bin
