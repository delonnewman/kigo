SHELL := bash

all: examples/basic examples/funcall examples/echo examples/echo2

examples/basic:
	./bin/kigoc examples/basic.rb examples/basic

examples/funcall:
	./bin/kigoc examples/funcall.rb examples/funcall

examples/echo:
	./bin/kigoc examples/echo.rb examples/echo

examples/echo2:
	./bin/kigoc examples/echo2.rb examples/echo2

clean:
	rm examples/basic examples/funcall examples/echo examples/echo2

PHONY: clean all
