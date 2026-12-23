SHELL := /bin/zsh

.PHONY: bootstrap check

default: bootstrap

bootstrap:
	@./macos.sh
	@./brew.sh

check:
	@./scripts/check.sh
