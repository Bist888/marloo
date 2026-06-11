# CONFIGURATION — переменные окружения и режимы запуска

## Обзор файлов

| Файл | Назначение |
|------|------------|
| `.env.example` | Корневые переменные для `docker-compose.prod.yml` |
| `.env.production.example` | Production VPS / demo с HTTPS-доменами |
| `.env.demo.example` | Учебный demo-стенд |
| `marlo-backend/.env.example` | Локальная разработка backend (SQLite) |
| `marlo-backend/.env.production.example` | Backend в Docker production |
| `marlo-backend/.env.demo.example` | Backend на demo-стенде |
| `marlo-student-portal/.env.local.example` | URL API для Next.js |

> **Правило:** реальные секреты только в `.env`, `.env.local`, `.env.production` — эти файлы в `.gitignore`.

## Порты по умолчанию

| Сервис | Порт | URL |
|--------|------|-----|
| Frontend (Next.js) | 3000 | http://localhost:3000 |
| Backend (FastAPI) | 8000 | http://localhost:8000 |
| Swagger | 8000 | http://localhost:8000/docs |
| PostgreSQL (Docker) | 5432 | localhost:5432 |

## Backend (`marlo-backend/.env`)

| Переменная | Обязательно | Пример | Описание |
|------------|-------------|--------|----------|
| `DATABASE_URL` | Да | `sqlite+aiosqlite:///./marlo_db.db` | Async SQLAlchemy URL |
| `SECRET_KEY` | Да | `openssl rand -hex 32` | Подпись JWT — **уникальный на каждое окружение** |
| `ALGORITHM` | Нет | `HS256` | Алгоритм JWT |
| `ACCESS_TOKEN_EXPIRE_MINUTES` | Нет | `30` | TTL access-токена |
| `REFRESH_TOKEN_EXPIRE_DAYS` | Нет | `7` | TTL refresh-токена |
| `CORS_ORIGINS` | Нет | `http://localhost:3000,http://127.0.0.1:3000` | Разрешённые origin через запятую |
| `CORS_ORIGIN_REGEX` | Нет | regex localhost | Доп. regex для dev |

### Примеры DATABASE_URL

```env
# Development (SQLite, файл в marlo-backend/)
DATABASE_URL=sqlite+aiosqlite:///./marlo_db.db

# Docker / PostgreSQL
DATABASE_URL=postgresql+asyncpg://marlo:PASSWORD@localhost:5432/marlo_db

# Docker internal (из контейнера backend)
DATABASE_URL=postgresql+asyncpg://marlo:PASSWORD@db:5432/marlo_db
```

## Frontend (`marlo-student-portal/.env.local`)

| Переменная | Обязательно | Пример | Описание |
|------------|-------------|--------|----------|
| `NEXT_PUBLIC_API_URL` | Да | `http://localhost:8000` | Базовый URL FastAPI (виден в браузере) |

> Для production URL должен совпадать с публичным адресом API, доступным из браузера пользователя.

## Корневой `.env` (docker-compose.prod)

| Переменная | Production | Demo |
|------------|------------|------|
| `POSTGRES_PASSWORD` | Сильный случайный | `demo_marlo_2026` (только demo) |
| `NEXT_PUBLIC_API_URL` | `https://api.example.com` | `http://localhost:8000` |
| `CORS_ORIGINS` | Только prod-домен | `http://localhost:3000` |
| `BACKEND_PORT` / `FRONTEND_PORT` | По политике VPS | 8000 / 3000 |

## Режимы запуска

### 1. Локальная разработка (Windows)

```powershell
scripts\setup.bat    # один раз
scripts\run.bat      # backend + frontend в отдельных окнах
```

Backend: SQLite, `--reload`, SQL echo в консоли.

### 2. Docker (dev compose)

```powershell
docker compose up --build
```

Postgres + backend + frontend. Нужен `marlo-backend/.env` с `SECRET_KEY`.

### 3. Docker production / demo

```powershell
copy .env.demo.example .env
copy marlo-backend\.env.demo.example marlo-backend\.env.production
docker compose -f docker-compose.prod.yml --env-file .env up --build -d
```

Отличия от dev: без `--reload`, Postgres не обязательно наружу, `NODE_ENV=production`, uploads в named volume.

## Первичная настройка после запуска

1. Открыть http://localhost:8000/docs
2. `POST /auth/register` — создать admin (`"role": "admin"`)
3. Создать manager (`"role": "manager"`)
4. Студент регистрируется на http://localhost:3000/register

## Генерация секретов (без реальных ключей в репозитории)

```powershell
# Windows PowerShell
-join ((48..57) + (65..90) + (97..122) | Get-Random -Count 64 | ForEach-Object {[char]$_})

# Linux / macOS / Git Bash
openssl rand -hex 32
```

## Чеклист перед первым запуском

- [ ] `marlo-backend/.env` создан из `.env.example`, `SECRET_KEY` заменён
- [ ] `marlo-student-portal/.env.local` создан, `NEXT_PUBLIC_API_URL` указывает на backend
- [ ] Python 3.12+ и Node.js 20+ установлены (для локального режима)
- [ ] Docker Desktop запущен (для compose-режима)
- [ ] Порты 3000 и 8000 свободны
