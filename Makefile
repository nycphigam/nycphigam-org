.DEFAULT_GOAL := help

VENV_PYTHON ?= .venv/bin/python

.PHONY: help setup run stop test optimize-images clean

IMAGE_OPTIMIZER := scripts/optimize-images.sh

# Local commands run with DEBUG on; production defaults it off.
export DJANGO_DEBUG = True

help: ## Show available commands.
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*##/ {printf "\033[36m%-16s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

setup: ## Create the Python environment and install dependencies.
	./scripts/setup.sh

run: ## Start PostgreSQL, migrate, and run Django.
	./scripts/postgres.sh start
	$(VENV_PYTHON) scripts/manage.py migrate
	$(VENV_PYTHON) scripts/manage.py runserver 0.0.0.0:8000

stop: ## Stop the local PostgreSQL instance.
	./scripts/postgres.sh stop

test: ## Run Django checks and tests.
	./scripts/postgres.sh start
	$(VENV_PYTHON) scripts/manage.py check
	$(VENV_PYTHON) scripts/manage.py test

optimize-images: ## Create or refresh WebP site images.
	$(IMAGE_OPTIMIZER)

clean: ## Stop PostgreSQL and remove local data.
	$(MAKE) stop
	rm -rf .venv .postgres
