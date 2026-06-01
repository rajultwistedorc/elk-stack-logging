.PHONY: up down setup logs clean

up:
	docker compose up -d

down:
	docker compose down

setup:
	bash scripts/setup.sh

logs:
	docker compose logs -f --tail=100

clean:
	docker compose down -v
