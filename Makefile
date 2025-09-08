up:
	docker-compose up -d

down:
	docker-compose down

restart:
	docker-compose down
	docker-compose build
	docker-compose up -d

reset:
	docker-compose down
	docker system prune -f

reset-hard:
	docker-compose down -v --rmi all
	docker system prune -a --volumes -f

rebuild:
	docker-compose down
	docker-compose build --no-cache
	docker-compose up -d