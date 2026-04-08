notebook: main.py
	jupytext --to ipynb main.py

py: main.ipynb
	jupytext --to py:percent main.ipynb

main.ipynb: main.py
	jupytext --to ipynb main.py

execute: main.py
	jupytext --execute --to ipynb main.py

html: main.ipynb
	jupytext --execute --to ipynb main.py
	jupyter nbconvert --to html main.ipynb

main.md: main.ipynb
	jupyter nbconvert --to markdown  --execute main.ipynb

blog: main.md
	pandoc docs/header-includes.yaml main.md  --katex=/usr/local/lib/node_modules/katex/dist/ --output=docs/index.html --to=html5 --css=docs/github.min.css --css=docs/tufte.css --no-highlight --self-contained --metadata pagetitle="The Annotated Transformer" --resource-path=/home/srush/Projects/annotated-transformer/ --indented-code-classes=nohighlight



flake: main.ipynb
	flake8 --show-source main.py

black: main.ipynb
	black --line-length 79 main.py

clean: 
	rm -f main.ipynb

# see README.md - IWSLT needs to be downloaded manually to obtain 2016-01.tgz
move-dataset:
	mkdir -p ~/.torchtext/cache/IWSLT2016
	cp 2016-01.tgz ~/.torchtext/cache/IWSLT2016/.

setup: move-dataset
	pip install -r requirements.txt
