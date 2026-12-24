SHELL := /bin/zsh

.PHONY: bootstrap brew link macos check

default: bootstrap

bootstrap:
	@./bootstrap.sh

brew:
	@./scripts/brew.sh

link:
	@./scripts/link.sh

macos:
	@./scripts/macos.sh

check:
	@./scripts/check.sh
