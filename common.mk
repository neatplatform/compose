## Common rules for managing a Compose stack with Podman.
##

.DEFAULT_GOAL := help
SHELL         := /bin/bash

CONTAINER_TOOL ?= podman

COMPOSE_FILE    ?= compose.yaml
COMPOSE         := $(CONTAINER_TOOL) compose -f $(COMPOSE_FILE)
COMPOSE_PROJECT ?= $(shell sed -n 's/^name:[[:space:]]*//p' $(COMPOSE_FILE))

# Silence podman's "external compose provider" warning.
export PODMAN_COMPOSE_WARNING_LOGS ?= false

# Optional list of services to run.
svc ?=


#### Containers

.PHONY: up
up: ## Start the stack (or only the services in svc=...)
	@$(COMPOSE) up -d $(svc)

.PHONY: down
down: ## Stop and remove the stack (or only the services in svc=...)
	@$(COMPOSE) down $(svc)

.PHONY: list
list: ## List the stack's containers
	@$(COMPOSE) ps --format "table {{.ID}}\t{{.Image}}\t{{.Status}}\t{{.Names}}"

.PHONY: clean
clean: ## Remove the stack's volumes
	@$(CONTAINER_TOOL) volume ls -q --filter "label=io.podman.compose.project=$(COMPOSE_PROJECT)" | xargs $(CONTAINER_TOOL) volume rm -f

.PHONY: logs
logs: ## Pick a container and follow its logs
	@containers=$$($(COMPOSE) ps --format "{{.Names}}"); \
	 printf "🐳 Containers:\n\n"; \
	 PS3=$$'\n👉 Select a container by number: '; \
	 select container in $$containers; do \
	   if [ -n "$$container" ]; then \
	     echo; \
	     $(CONTAINER_TOOL) container logs --follow $$container; \
	     break; \
	   else \
	     printf "❌ Invalid selection. Try again.\n"; \
	   fi; \
	 done


#### Help

.PHONY: help
help: ## Show this help
	@awk 'BEGIN { FS = ":.*## " } \
		/^####/ { printf "\n\033[1m%s\033[0m\n\n", substr($$0, 6) } \
		/^[a-zA-Z0-9._-]+:.*## / { printf "  \033[36m%-24s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)
	@echo
