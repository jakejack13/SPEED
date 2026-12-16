.PHONY: build up down check format check-leaders check-workers check-first check-optimizer format-first format-optimizer docker help gradle python ruff

### Docker commands
build: down
	docker compose build --pull

up: build
	docker compose up -d --build

down:
	docker compose down -v
	docker rm -vf $(docker ps -aq) 2> /dev/null || echo No containers to remove


### Host commands
gradle:
	./gradlew check

python:
	uv run ruff check app.py utils/ && uv run ruff format --check app.py utils/ && uv run pyright

ruff:
	uv run ruff check --fix app.py utils/ && uv run ruff format app.py utils/

# Start of real targets
check: check-leaders check-workers check-first check-optimizer

format: format-first format-optimizer

check-leaders:
	@cd leaders && $(MAKE) -f ../Makefile -s gradle

check-workers:
	@cd workers && $(MAKE) -f ../Makefile -s gradle

check-first:
	@cd microservices/first && $(MAKE) -f ../../Makefile -s python

check-optimizer:
	@cd microservices/optimizer && $(MAKE) -f ../../Makefile -s python

format-first:
	@cd microservices/first && $(MAKE) -f ../../Makefile -s ruff

format-optimizer:
	@cd microservices/optimizer && $(MAKE) -f ../../Makefile -s ruff

define HELP_BODY
	# DOCKER
	build: build all Docker images for SPEED
	up: runs SPEED with docker compose
	down: stops and removes containers 


	# HOST
	The below commands are all run on the host machine, not inside Docker. We recommend using the above commands for a more standard experience.

	check: runs all check commands
	format: runs all format commands
	check-leaders: runs all style and lint checks for leaders project
	check-workers: runs all style and lint checks for workers project
	check-first: runs all style and lint checks for first project
	check-optimizer: runs all style and lint checks for optimizer project
	format-first: formats first project
	format-optimizer: formats optimizer project
endef
export HELP_BODY

help:
	@echo "$$HELP_BODY"
