.PHONY: up down logs test seed clean help

help:
	@echo "BioShield-AI Make Targets"
	@echo "  make up     - Start all services"
	@echo "  make down   - Stop all services"
	@echo "  make logs   - Tail service logs"
	@echo "  make test   - Run backend tests"
	@echo "  make seed   - Seed demo data"
	@echo "  make clean  - Remove containers and volumes"

up:
	./scripts/start_dev.sh

down:
	./scripts/stop_dev.sh

logs:
	docker-compose logs -f

test:
	./scripts/test_backend.sh

seed:
	./scripts/seed_demo_data.py

clean:
	docker-compose down -v
	docker system prune -f
