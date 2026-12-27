CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4953-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4953 demo
grafico:
	./bin/ara4953 grafico assets/grafico.svg
serve:
	./bin/ara4953 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4953 demo
	./bin/ara4953 grafico /tmp/ara4953-grafico.svg
	diff assets/grafico.svg /tmp/ara4953-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4953-bin
clean:
	rm -f bin/ara4953-bin
