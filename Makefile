APP := theme
BUMP ?=

.DEFAULT_GOAL := help

.PHONY: help validate fmt fmt-check lint build deploy migrate dev preview deps version clean release changelog

help: ## Show available targets
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z0-9_.-]+:.*##/ {printf "\033[36m%-18s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

version: ## Print the project version
	@python3 scripts/release.py --version

release: ## Prepare a patch, minor, or major release (make release BUMP=minor)
	@test -n "$(BUMP)" || { printf 'Usage: make release BUMP=patch|minor|major\n' >&2; exit 2; }
	@python3 scripts/release.py "$(BUMP)"

changelog: ## Create a missing CHANGELOG.md from Git tags and commit subjects
	@python3 scripts/release.py --bootstrap

GO ?= go
PRETTIER ?= npx --yes prettier@3.9.10
PRETTIER_PATHS := ".github/workflows/**/*.yml" "assets/assets/js/**/*.js" "assets/assets/scss/**/*.scss" "assets/assets/css/**/*.css" "data/**/*.yaml" ".golangci.yml"
GOFILES := $(shell find . -type f -name '*.go' -not -path './vendor/*' -not -path './*/target/*')

.PHONY: test coverage prettier prettier-check

validate: fmt-check lint test build ## Run formatting, lint, tests, and module build

deps: ## Download Go module dependencies
	$(GO) mod download

fmt: ## Format Go and theme source files
	@if [ -n "$(GOFILES)" ]; then gofmt -w $(GOFILES); fi
	$(PRETTIER) --write --no-error-on-unmatched-pattern $(PRETTIER_PATHS)

fmt-check: ## Check Go and theme source formatting
	@test -z "$(shell gofmt -l $(GOFILES))" || { gofmt -l $(GOFILES); exit 1; }
	$(PRETTIER) --check --no-error-on-unmatched-pattern $(PRETTIER_PATHS)

prettier: ## Format workflow and theme asset files
	$(PRETTIER) --write --no-error-on-unmatched-pattern $(PRETTIER_PATHS)

prettier-check: ## Check workflow and theme asset formatting
	$(PRETTIER) --check --no-error-on-unmatched-pattern $(PRETTIER_PATHS)

lint: ## Run golangci-lint
	golangci-lint run --timeout=5m

test: ## Run Go unit tests
	$(GO) test ./...

coverage: ## Run Go tests and write a coverage profile
	$(GO) test -coverprofile=coverage.txt ./...

build: ## Build all Go packages
	$(GO) build ./...

dev: ## A theme is developed from a consuming Hugo site
	@echo 'Run hugo server from a site that imports $(APP).'

preview: ## Preview the theme through a consuming Hugo site
	@echo 'Run hugo server from a site that imports $(APP).'

deploy: ## A Hugo module is released by tagging its repository
	@echo 'No direct deployment is configured; use make release BUMP=patch, then commit and tag.'

migrate: ## Hugo themes do not own database migrations
	@echo 'No database migrations are defined for $(APP).'

clean: ## Remove generated coverage and build artifacts
	rm -rf coverage.txt dist
