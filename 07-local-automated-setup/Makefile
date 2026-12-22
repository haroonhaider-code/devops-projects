# Daily local workflow shortcuts.
.PHONY: verify build test clean

verify:
	@git --version && java -version 2>&1 | head -1 && docker --version

build:
	mvn -q -DskipTests package

test:
	mvn -q test

clean:
	mvn -q clean
