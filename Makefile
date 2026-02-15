up:
	docker compose up -d --build

down:
	docker compose down

migrate:
	docker compose exec backend php bin/console doctrine:schema:create

install:
	docker compose exec backend composer update --with-all-dependencies

logs:
	docker compose logs -f
