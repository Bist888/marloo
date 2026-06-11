# RELEASE_NOTES — v1.0.0

**Дата релиза:** 2026-06-08  
**Кодовое имя:** УП.03 Operations Ready  
**Тег:** `v1.0.0`

## Краткое описание

Первый релиз с полным комплектом эксплуатационной документации, скриптами запуска для Windows, CI pipeline и production Docker compose. Функциональность приложения из УП.02 сохранена без breaking changes в API.

## Что вошло в релиз

### Приложение
- Backend FastAPI 1.0.0 — все роутеры `/auth`, `/api/v1/*`
- Frontend Next.js 15 — портал студента и admin UI
- Поддержка SQLite (dev) и PostgreSQL (Docker/prod)

### Эксплуатация
- `scripts\setup.bat` / `run.bat` / `check.bat` / `format.bat`
- `Makefile` для Linux/macOS
- `docker-compose.yml` + `docker-compose.prod.yml`
- CI: Ruff, ESLint, pytest, Next.js build

### Документация
- Аудит проекта, конфигурация, деплой, тест-план, отчёты API и дефектов
- Безопасность, backup/restore, реестр рисков
- Инцидент-репорт (Docker frontend fix)
- DEMO_SCRIPT + PRESENTATION для защиты УП.03

## Исправления

| ID | Описание |
|----|----------|
| DEF-001 | Docker frontend standalone build |
| DEF-002 | CORS localhost/127.0.0.1 (ранее) |
| DEF-003 | Автотесты в репозитории |

## Известные ограничения

- Нет Alembic-миграций — backup перед обновлением схемы
- SQL `echo=True` в dev-режиме
- E2E UI-тесты не включены

## Требования

| Компонент | Версия |
|-----------|--------|
| Python | 3.12+ |
| Node.js | 20+ |
| Docker | 24+ (опционально) |

## Установка

```powershell
git clone <repo-url>
cd Internship_Performance_Tracker-main
scripts\setup.bat
scripts\run.bat
```

## Проверка релиза

```powershell
scripts\check.bat
curl http://localhost:8000/health
```

Ожидание: все проверки green, health `{"status":"ok"}`.

## Следующий релиз (v1.1.0 — план)

- Alembic migrations
- Отключение SQL echo через env
- Postman collection
- Playwright e2e smoke
