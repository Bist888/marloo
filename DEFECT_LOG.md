# DEFECT_LOG — журнал дефектов

**Проект:** Marlo Internship Performance Tracker  
**Формат:** ID | Дата | Модуль | Приоритет | Статус

---

## DEF-001 — Docker frontend build без standalone

| Поле | Значение |
|------|----------|
| **Дата** | 2026-06-01 |
| **Модуль** | marlo-student-portal / Docker |
| **Приоритет** | P1 |
| **Статус** | ✅ Исправлен |

**Описание:** `docker compose build frontend` падал — в `.next/standalone` не было `server.js`.

**Шаги воспроизведения:**
1. `docker compose up --build`
2. Образ frontend собирается, контейнер падает при старте

**Ожидание:** контейнер frontend стартует на :3000.

**Факт:** `Error: Cannot find module ... server.js`.

**Причина:** в `next.config.ts` отсутствовал `output: "standalone"`.

**Исправление:** добавлен `output: "standalone"` в `next.config.ts`.  
**Проверка:** `docker compose build frontend` — success.

---

## DEF-002 — CORS при запросе localhost → 127.0.0.1

| Поле | Значение |
|------|----------|
| **Дата** | 2026-05-28 |
| **Модуль** | marlo-backend / CORS |
| **Приоритет** | P2 |
| **Статус** | ✅ Исправлен |

**Описание:** браузер блокировал login с фронта из-за разных origin (localhost vs 127.0.0.1).

**Шаги:**
1. Frontend на http://localhost:3000
2. API на http://127.0.0.1:8000
3. POST /auth/login из браузера

**Ожидание:** 200, токены в ответе.

**Факт:** CORS policy blocked.

**Причина:** `allow_origins` не включал все варианты localhost.

**Исправление:** расширены `CORS_ORIGINS` и `allow_origin_regex` в `main.py`.  
**Проверка:** login из UI — success.

---

## DEF-003 — Отсутствие автотестов в репозитории

| Поле | Значение |
|------|----------|
| **Дата** | 2026-06-08 |
| **Модуль** | CI / quality |
| **Приоритет** | P2 |
| **Статус** | ✅ Исправлен |

**Описание:** smoke-тест существовал только как локальный `_smoketest.ps1` (в .gitignore).

**Ожидание:** воспроизводимые тесты в CI.

**Факт:** при клонировании репо тесты не запускались.

**Исправление:** добавлены `tests/`, `requirements-dev.txt`, `ci.yml`, `scripts\check.bat`.  
**Проверка:** `pytest tests -q` → 3 passed.

---

## DEF-004 — SQL echo в production-логах

| Поле | Значение |
|------|----------|
| **Дата** | 2026-06-08 |
| **Модуль** | marlo-backend / database.py |
| **Приоритет** | P3 |
| **Статус** | 🟡 Открыт (backlog) |

**Описание:** `create_async_engine(..., echo=True)` пишет все SQL-запросы в stdout.

**Шаги:** запуск backend в Docker prod, `docker compose logs backend`

**Ожидание:** только application-логи.

**Факт:** полный SQL-трейс в логах.

**План:** вынести `echo` в переменную `SQL_ECHO=false` для production.

---

## DEF-005 — Нет Alembic-миграций

| Поле | Значение |
|------|----------|
| **Дата** | 2026-06-08 |
| **Модуль** | database |
| **Приоритет** | P2 |
| **Статус** | 🟡 Открыт (backlog) |

**Описание:** изменение моделей требует удаления SQLite-файла или ручного DDL.

**Ожидание:** версионированные миграции.

**Факт:** `create_all` при каждом старте, без upgrade path.

**Риск:** потеря данных при обновлении схемы — см. RISK_REGISTER R-003.

---

## Сводка

| Статус | Количество |
|--------|------------|
| Исправлен | 3 |
| Открыт (backlog) | 2 |
| **Всего** | **5** |
