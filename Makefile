# Variables
APP_NAME = firstapp
IMAGE_NAME = myfirstapp
DOCKER_COMPOSE = docker compose

# Default target
.PHONY: help
help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  build       Build docker images"
	@echo "  up          Start containers in background"
	@echo "  down        Stop and remove containers"
	@echo "  logs        View logs from all services"
	@echo "  ps          Show running containers"
	@echo "  restart     Restart services"
	@echo "  bash        Open bash shell inside Flask app container"
	@echo "  mysql       Open MySQL CLI inside db container"
	@echo "  clean       Stop containers and remove volumes"

# Build images
.PHONY: build
build:
	$(DOCKER_COMPOSE) build

# Start containers
.PHONY: up
up:
	$(DOCKER_COMPOSE) up -d

# Stop and remove containers
.PHONY: down
down:
	$(DOCKER_COMPOSE) down

# View logs
.PHONY: logs
logs:
	$(DOCKER_COMPOSE) logs -f

# Show running containers
.PHONY: ps
ps:
	$(DOCKER_COMPOSE) ps

# Restart services
.PHONY: restart
restart: down up

# Open bash inside Flask app container
.PHONY: bash
bash:
	docker exec -it $(APP_NAME) bash

# Open MySQL CLI inside db container
.PHONY: mysql
mysql:
	docker exec -it mysql_db mysql -u root -prootpassword flaskdb

# Remove containers + volumes (fresh start)
.PHONY: clean
clean:
	$(DOCKER_COMPOSE) down -v
	docker volume prune -f

