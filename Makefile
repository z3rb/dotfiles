SHELL := /bin/zsh

.PHONY: bootstrap brew link macos check

default: bootstrap

bootstrap:
	@./bootstrap.sh $(PROFILE)

brew:
	@./scripts/brew.sh $(PROFILE)

link:
	@./scripts/link.sh

macos:
	@./scripts/macos.sh

check:
	@./scripts/check.sh
