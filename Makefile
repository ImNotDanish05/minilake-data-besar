.PHONY: up down ps logs

up: down
	docker compose build --no-cache
	docker compose up -d --force-recreate --renew-anon-volumes --remove-orphans

down:
	docker compose down --volumes --remove-orphans --rmi local
	docker run --rm -v "$(CURDIR)/data:/cleanup" alpine:latest rm -rf /cleanup/rustfs /cleanup/metastore

ps:
	docker compose ps

logs:
	docker compose logs -f
