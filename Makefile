GO ?= go
GOFILES := $(shell find . -type f -name '*.go' -not -path './vendor/*')
PRETTIER ?= npx --yes prettier@3.9.10
PRETTIER_PATHS := ".github/workflows/**/*.yml" "assets/assets/js/**/*.js" "assets/assets/scss/**/*.scss" "assets/assets/css/**/*.css" "data/**/*.yaml" ".golangci.yml"

.DEFAULT_GOAL := help

.PHONY: help deps fmt fmt-check prettier prettier-check lint test coverage build version

help: ## Show available targets
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z0-9_-]+:.*##/ {printf "\033[36m%-18s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

deps: ## Download Go module dependencies
	$(GO) mod download

fmt: ## Format Go source files
	gofmt -w $(GOFILES)

fmt-check: ## Check Go formatting without changing files
	@test -z "$$(gofmt -l $(GOFILES))" || { gofmt -l $(GOFILES); exit 1; }

prettier: ## Format workflow, asset, data, and lint configuration files
	$(PRETTIER) --write $(PRETTIER_PATHS)

prettier-check: ## Check formatting for workflow, asset, data, and lint configuration files
	$(PRETTIER) --check $(PRETTIER_PATHS)

lint: ## Run golangci-lint
	golangci-lint run --timeout=5m

test: ## Run Go unit tests
	$(GO) test ./...

coverage: ## Run Go tests and write a coverage profile
	$(GO) test -coverprofile=coverage.txt ./...

build: ## Build all Go packages
	$(GO) build ./...

version: ## Print the theme version
	@sed -nE 's/^version = "([^"]+)".*/\1/p' theme.toml | head -1
