.PHONY: build test demo grafico serve assets check clean
build:
	./bin/ara2054 --version
test:
	python3 -m unittest discover -s tests -v
demo:
	./bin/ara2054 demo
grafico:
	./bin/ara2054 grafico assets/grafico.svg
serve:
	./bin/ara2054 serve
assets:
	python3 tools/make_assets.py
check: test
	./bin/ara2054 grafico /tmp/ara2054-grafico-check.svg
	diff assets/grafico.svg /tmp/ara2054-grafico-check.svg
	./bin/ara2054 demo > /dev/null
	./bin/ara2054 map exemplo/items.json > /dev/null
clean:
	find . -name __pycache__ -type d -prune -exec rm -rf {} +
