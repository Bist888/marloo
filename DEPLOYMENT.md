# DEPLOYMENT — развёртывание Marlo Internship Performance Tracker

## Варианты развёртывания

| Вариант | Когда использовать | Документ / команда |
|---------|-------------------|-------------------|
| Локально (BAT) | Разработка, демо на ПК | `scripts\setup.bat` → `scripts\run.bat` |
| Docker Compose (dev) | Единая среда с Postgres | `docker compose up --build` |
| Docker Compose (prod/demo) | VPS, учебный стенд | `docker-compose.prod.yml` |
| CI build | Проверка сборки | `.github/workflows/ci.yml` |

## Быстрый старт на Windows (демонстрация)

```powershell
cd f:\Internship_Performance_Tracker-main
scripts\setup.bat
scripts\run.bat
```

Проверка:
- http://localhost:8000/health → `{"status":"ok"}`
- http://localhost:8000/docs → Swagger UI
- http://localhost:3000 → портал студента

## Docker — development

```powershell
# Подготовка
copy marlo-backend\.env.example marlo-backend\.env
# Отредактируйте SECRET_KEY в marlo-backend\.env

docker compose up --build -d
docker compose ps
docker compose logs -f backend
```

Остановка: `docker compose down`

## Docker — production / demo

```powershell
copy .env.demo.example .env
copy marlo-backend\.env.demo.example marlo-backend\.env.production

# Задайте POSTGRES_PASSWORD в .env
docker compose -f docker-compose.prod.yml --env-file .env up --build -d
```

Проверка после deploy:

```powershell
curl http://localhost:8000/health
curl -I http://localhost:3000
```

## Развёртывание на VPS (типовой сценарий)

1. Установить Docker + Docker Compose на Ubuntu 22.04+
2. Клонировать репозиторий на сервер
3. Скопировать `.env.production.example` → `.env` и `marlo-backend/.env.production.example` → `marlo-backend/.env.production`
4. Задать:
   - `POSTGRES_PASSWORD` — случайная строка
   - `SECRET_KEY` — `openssl rand -hex 32`
   - `NEXT_PUBLIC_API_URL` — публичный URL API
   - `CORS_ORIGINS` — URL фронтенда
5. Запуск:

```bash
docker compose -f docker-compose.prod.yml --env-file .env up --build -d
```

6. (Рекомендуется) Поставить reverse proxy (nginx/Caddy) с TLS перед портами 3000/8000.

### Пример проверки на VPS

```bash
curl -s https://api.your-domain.example.com/health
# Ожидание: {"status":"ok"}
```

## Release build (архив)

Сборка production-образов без запуска:

```powershell
docker compose -f docker-compose.prod.yml build
```

Экспорт для передачи (опционально):

```powershell
docker save marlo_backend_prod marlo_frontend_prod -o marlo-release-images.tar
```

## Адреса и endpoints

| Endpoint | Метод | Назначение |
|----------|-------|------------|
| `/health` | GET | Healthcheck для мониторинга |
| `/docs` | GET | Swagger (отключить в prod при необходимости) |
| `/auth/login` | POST | Вход |
| `/api/v1/dashboard/stats` | GET | Дашборд (admin/manager) |

## Откат (rollback)

```powershell
docker compose -f docker-compose.prod.yml down
# Восстановить БД из backup — см. BACKUP_RESTORE_REPORT.md
docker compose -f docker-compose.prod.yml up -d
```

## Troubleshooting

| Симптом | Причина | Решение |
|---------|---------|---------|
| CORS error в браузере | Неверный `CORS_ORIGINS` | Добавить origin фронта в backend `.env` |
| Frontend не видит API | Неверный `NEXT_PUBLIC_API_URL` | Пересобрать frontend с правильным build-arg |
| `connection refused` к db | Postgres ещё не healthy | `docker compose logs db`, подождать healthcheck |
| Пустая БД после deploy | Нет seed-данных | Создать admin через `/auth/register` |

## Связанные документы

- [CONFIGURATION.md](CONFIGURATION.md)
- [BACKUP_RESTORE_REPORT.md](BACKUP_RESTORE_REPORT.md)
- [TEST_PLAN.md](TEST_PLAN.md)
