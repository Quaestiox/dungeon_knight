all: 

.PHONY: all run

run: 
	moon run --target js src

build: 
	moon build

server: 
	python3 -m http.server 8000

