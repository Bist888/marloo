.PHONY: setup run check format docker-up docker-down docker-prod logs test lint api-test quality-check performance logs-check

setup:
	cd marlo-backend && python -m venv venv && . venv/bin/activate && pip install -r requirements-dev.txt
	test -f marlo-backend/.env || cp marlo-backend/.env.example marlo-backend/.env
	cd marlo-student-portal && npm install
	test -f marlo-student-portal/.env.local || cp marlo-student-portal/.env.local.example marlo-student-portal/.env.local
	test -f .env || cp .env.example .env
	mkdir -p marlo-backend/uploads

run:
	@echo "Запустите в двух терминалах:"
	@echo "  make run-backend"
	@echo "  make run-frontend"

run-backend:
	cd marlo-backend && . venv/bin/activate && uvicorn app.main:app --reload --host 127.0.0.1 --port 8000

run-frontend:
	cd marlo-student-portal && npm run dev

check: lint test

lint:
	cd marlo-backend && . venv/bin/activate && ruff check app tests && ruff format --check app tests
	cd marlo-student-portal && npm run lint

format:
	cd marlo-backend && . venv/bin/activate && ruff format app tests && ruff check --fix app tests
	cd marlo-student-portal && npm run lint -- --fix || true

test:
	cd marlo-backend && . venv/bin/activate && pytest tests -q

docker-up:
	docker compose up --build -d

docker-down:
	docker compose down

docker-prod:
	docker compose -f docker-compose.prod.yml up --build -d

logs:
	docker compose logs -f --tail=100

api-test:
	@echo "GET /health"
	@curl -s -o /dev/null -w "HTTP %{http_code}\n" http://localhost:8000/health || true
	@curl -s http://localhost:8000/health || true

quality-check: test api-test logs-check
	@echo "Quality check completed"

performance:
	@for i in 1 2 3 4 5; do curl -s -o /dev/null -w "%{time_total}\n" http://localhost:8000/health; done

logs-check:
	@mkdir -p reports
	docker compose logs --tail=100 > reports/logs_tail.txt 2>&1 || echo "Docker not running" > reports/logs_tail.txt
