DOCKER_COMPOSE := docker compose
DOCKER_COMPOSE_FILE := docker-compose.yaml

.PHONY: help dependencies up down start stop restart status ps clean

all: up ## Start all containers in foreground

up: ## Start all or c=<name> containers in foreground
	@$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) up --build $(c)

down: ## Stop and remove all or c=<name> containers, networks, and volumes
	@$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) down -v $(c)

start: ## Start all or c=<name> containers in background
	@$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) up -d $(c)

stop: ## Stop all or c=<name> containers
	@$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) stop $(c)

re: down up ## Restart all or c=<name> containers

logs: ## Show logs for all or c=<name> containers
	@$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) logs --tail=100 -f $(c)

status: ## Show status of all or c=<name> containers
	@$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) ps $(c)

ps: status ## Alias of status

clean: ## Clean all data
	@docker system prune -y
	@docker volume prune -y