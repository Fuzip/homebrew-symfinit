.DEFAULT_GOAL = help

TAP := fuzip/symfinit
FORMULA := $(TAP)/symfinit
ROOT := $(shell pwd)

## —— Project 📁 ————————————————————————————————————————————————————————————————
.PHONY: help

help: ## Outputs this help screen
	@grep -E '(^[a-zA-Z0-9\./_-]+:.*?##.*$$)|(^##)' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}{printf "\033[32m%-30s\033[0m %s\n", $$1, $$2}' | sed -e 's/\[32m##/[33m/'

## —— Homebrew 🍺 ————————————————————————————————————————————————————————————————
.PHONY: tap untap audit install uninstall test clean ci

tap: ## Tap this local formula repo into Homebrew (or refresh it if already tapped)
	@brew tap $(TAP) $(ROOT) 2>/dev/null || (cd "$$(brew --repo $(TAP))" && git pull -q)

untap: ## Remove the local tap
	@brew untap $(TAP) 2>/dev/null || true

audit: tap ## Lint the formula with brew audit --strict
	@brew audit --strict --formula $(FORMULA)

install: tap ## Install symfinit from the local tap
	@brew install $(FORMULA)

uninstall: ## Uninstall symfinit
	@brew uninstall symfinit 2>/dev/null || true

test: install ## Install symfinit and run the formula's test block
	@brew test $(FORMULA)

clean: uninstall untap ## Uninstall symfinit and remove the local tap

ci: audit test clean ## Full local run: audit, install, test, then clean up