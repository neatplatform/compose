## Common rules for managing a Compose stack with Podman.
##

SHELL := /bin/bash

COMPOSE_FILE    ?= compose.yaml
COMPOSE_PROJECT ?= $(shell sed -n 's/^name:[[:space:]]*//p' $(COMPOSE_FILE))
COMPOSE         := podman compose -f $(COMPOSE_FILE)

# Optional list of services to run.
svc ?=


# -------------------------------------------------- CONTAINER --------------------------------------------------

.PHONY: up
up:
	@$(COMPOSE) up -d $(svc)

.PHONY: down
down:
	@$(COMPOSE) down $(svc)

.PHONY: list
list:
	@$(COMPOSE) ps --format "table {{.ID}}\t{{.Image}}\t{{.Status}}\t{{.Names}}"

.PHONY: clean
clean:
	@podman volume ls -q --filter "label=io.podman.compose.project=$(COMPOSE_PROJECT)" | xargs podman volume rm -f

.PHONY: logs
logs:
	@containers=$$($(COMPOSE) ps --format "{{.Names}}"); \
	 printf "🐳 Containers:\n\n"; \
	 PS3=$$'\n👉 Select a container by number: '; \
	 select container in $$containers; do \
	   if [ -n "$$container" ]; then \
	     echo; \
	     podman container logs --follow $$container; \
	     break; \
	   else \
	     printf "❌ Invalid selection. Try again.\n"; \
	   fi; \
	 done
