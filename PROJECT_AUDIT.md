# PROJECT_AUDIT — Marlo Internship Performance Tracker

**Дата аудита:** 2026-06-08  
**Этап:** УП.03 (эксплуатация и сопровождение после УП.02)

## 1. Назначение проекта

Внутренняя web-платформа для оценки эффективности студентов-практикантов: задачи, KPI, посещаемость, feedback, загрузка отчётов, дашборды и рейтинги.

## 2. Стек технологий

| Слой | Технологии | Версии (из манифестов) |
|------|------------|------------------------|
| Frontend | Next.js, React, TypeScript, TailwindCSS | Next 15.1, React 19 |
| Backend | FastAPI, SQLAlchemy 2 (async), Pydantic v2 | Python 3.12 |
| Auth | JWT (access + refresh), bcrypt | python-jose, passlib |
| БД (dev) | SQLite (`marlo_db.db`) | aiosqlite |
| БД (Docker/prod) | PostgreSQL 16 | asyncpg |
| Контейнеризация | Docker, docker-compose | compose 3.9 |
| Качество кода | Ruff (Python), ESLint (Next.js) | — |
| Тесты | pytest + httpx (ASGI) | 3 smoke-теста API |

## 3. Модули и структура

```
Internship_Performance_Tracker-main/
├── marlo-backend/           # Единый FastAPI-бэкенд
│   ├── app/core/            # JWT, bcrypt, RBAC dependencies
│   ├── app/models/          # User, Task, KPI, Attendance, Feedback, Submission
│   ├── app/routers/         # auth, tasks, analytics, submissions
│   ├── app/services/        # auth_service, task_service, analytics_service
│   └── tests/               # pytest (health, docs)
├── marlo-student-portal/    # Next.js портал (студент + admin UI)
├── scripts/                 # setup.bat, run.bat, check.bat, format.bat
├── docker-compose.yml       # dev: Postgres + backend + frontend
├── docker-compose.prod.yml  # production/demo без отладочных настроек
└── docs/                    # CONFIGURATION, DEPLOYMENT, TEST_PLAN, …
```

**Роли:** `admin`, `manager`, `student` — разграничение на уровне FastAPI dependencies.

## 4. База данных

| Режим | Подключение | Где |
|-------|-------------|-----|
| Локальная разработка | `sqlite+aiosqlite:///./marlo_db.db` | `marlo-backend/.env` |
| Docker Compose | `postgresql+asyncpg://marlo:…@db:5432/marlo_db` | `docker-compose.yml` |
| Production | Postgres + volume `postgres_prod_data` | `docker-compose.prod.yml` |

**Сущности:** User, Task, TaskAssignment, KPITemplate, KPIValue, Attendance, Feedback, Submission, ActivityTimeline.

**Миграции:** Alembic не подключён — схема создаётся через `Base.metadata.create_all` при старте (`lifespan` в `main.py`).

## 5. Зависимости

### Backend (`requirements.txt`)
fastapi, uvicorn, sqlalchemy, python-jose, passlib, bcrypt, python-dotenv, aiosqlite, asyncpg, email-validator, python-multipart

### Dev (`requirements-dev.txt`)
+ruff, pytest, pytest-asyncio, httpx

### Frontend (`package.json`)
next, react, react-dom, lucide-react; dev: eslint, typescript, tailwindcss

## 6. Что было после УП.02 (старт УП.03)

| Есть | Состояние |
|------|-----------|
| Рабочий код backend + frontend | ✅ |
| README, RUN.md | ✅ базовые инструкции |
| docker-compose.yml, Dockerfile ×2 | ✅ без .dockerignore (добавлено в УП.03) |
| .env.example (backend) | ✅ |
| Smoke-тест PowerShell | ⚠️ локальный, не в репозитории |
| CI/CD | ❌ |
| Формализованная документация эксплуатации | ❌ |
| pytest в репозитории | ❌ |
| Makefile / BAT-скрипты | ❌ |
| Production compose | ❌ |

## 7. Выявленные проблемы и пробелы

| # | Проблема | Критичность | Статус УП.03 |
|---|----------|-------------|--------------|
| 1 | Нет Alembic — смена схемы требует пересоздания БД | Средняя | Зафиксировано в RISK_REGISTER |
| 2 | `echo=True` в SQLAlchemy engine (шум в логах prod) | Низкая | Рекомендация: `ECHO_SQL=false` |
| 3 | Frontend Dockerfile требовал `output: standalone` | Высокая (Docker build) | ✅ Исправлено |
| 4 | Нет автоматических тестов в CI | Средняя | ✅ ci.yml + pytest |
| 5 | Секрет `SECRET_KEY=replace-me` в примерах | Ожидаемо | Документировано в CONFIGURATION |
| 6 | Папка `auth-service` в .gitignore (устаревший дубль) | Низкая | Удалить при очистке репо |
| 7 | Нет e2e-тестов Playwright/Cypress | Средняя | В TEST_PLAN как backlog |
| 8 | Backup только через pg_dump / копия SQLite | Средняя | BACKUP_RESTORE_REPORT.md |

## 8. Недостающие элементы (backlog после УП.03)

- Alembic-миграции для безопасного обновления схемы
- E2E-тесты UI (Playwright)
- Мониторинг (Prometheus/Grafana) и централизованные логи
- Rate limiting и audit log для admin-действий
- HTTPS-терминация (nginx/Traefik) в production compose

## 9. Связанные документы

- [CONFIGURATION.md](CONFIGURATION.md) — переменные окружения
- [DEPLOYMENT.md](DEPLOYMENT.md) — развёртывание
- [TEST_PLAN.md](TEST_PLAN.md) — план тестирования
- [SECURITY_CHECKLIST.md](SECURITY_CHECKLIST.md) — безопасность
- [RISK_REGISTER.md](RISK_REGISTER.md) — реестр рисков
