.PHONY: all pdf check-env

all: pdf

pdf:
	./scripts/build-pdf.sh

check-env:
	./scripts/check-tex-env.sh
