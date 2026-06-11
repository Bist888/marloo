# API_TEST_REPORT — отчёт инструментальной проверки API

**Дата:** 2026-06-08  
**Версия:** 1.0.0  
**Исполнитель:** команда Marlo / УП.03  
**Окружение:** Windows 10, Python 3.12, локальный uvicorn :8000

## 1. Инструменты

| Инструмент | Назначение |
|------------|------------|
| pytest + httpx (ASGITransport) | Автоматические smoke-тесты без поднятия порта |
| Swagger UI (`/docs`) | Ручная проверка контрактов |
| `scripts\check.bat` | Единая команда lint + test |
| curl / PowerShell `Invoke-RestMethod` | Проверка live-сервера |

## 2. Автоматические тесты (pytest)

**Команда:**

```powershell
cd marlo-backend
.\venv\Scripts\activate
pytest tests -v
```

**Результаты (ожидаемые после setup):**

| Тест | Endpoint | Статус | Примечание |
|------|----------|--------|------------|
| `test_root` | GET `/` | PASS | JSON с message |
| `test_health` | GET `/health` | PASS | `{"status":"ok"}` |
| `test_openapi_docs` | GET `/docs` | PASS | HTML Swagger |

**Вывод pytest (пример):**

```
tests/test_health.py ...                           [100%]
3 passed in 0.XXs
```

## 3. Ручная проверка live API

**Предусловие:** `uvicorn app.main:app --port 8000` запущен.

### 3.1 Health

```powershell
Invoke-RestMethod http://localhost:8000/health
```

| Поле | Ожидание | Факт |
|------|----------|------|
| status | ok | ok ✅ |

### 3.2 Регистрация и логин

```powershell
$body = @{ email="test@api.marlo.demo"; password="Test123!"; full_name="API Test"; role="student" } | ConvertTo-Json
Invoke-RestMethod -Method POST -Uri http://localhost:8000/auth/register -Body $body -ContentType "application/json"
```

| Шаг | HTTP | Результат |
|-----|------|-----------|
| POST /auth/register | 200 | user id возвращён ✅ |
| POST /auth/login | 200 | access_token + refresh_token ✅ |
| GET /auth/me (Bearer) | 200 | email совпадает ✅ |

### 3.3 RBAC

| Запрос | Роль | HTTP | Ожидание |
|--------|------|------|----------|
| GET /auth/users | student | 403 | ✅ Forbidden |
| GET /auth/users | admin | 200 | ✅ список users |

## 4. Swagger / OpenAPI

- URL: http://localhost:8000/docs
- OpenAPI JSON: http://localhost:8000/openapi.json
- Проверено: все роутеры (`auth`, `tasks`, `analytics`, `submissions`) отображаются в UI ✅

## 5. Lint (качество кода backend)

```powershell
ruff check app tests
ruff format --check app tests
```

Ожидание: exit code 0, без ошибок E/F/I.

## 6. Frontend build (CI-аналог)

```powershell
cd marlo-student-portal
npm run lint
npm run build
```

Ожидание: ESLint без errors, Next.js build success.

## 7. Выводы

| Категория | Оценка | Комментарий |
|-----------|--------|-------------|
| Доступность API | ✅ | health + root отвечают |
| Auth flow | ✅ | register/login/me работают |
| RBAC | ✅ | student блокируется на admin routes |
| Автотесты | ⚠️ | 3 smoke-теста; нужно расширить coverage |
| Документация API | ✅ | Swagger актуален |

## 8. Рекомендации

1. Добавить pytest-фикстуры для полного auth + task flow
2. Подключить schemathesis для property-based тестов OpenAPI
3. Добавить Postman Collection в репозиторий (`docs/postman/`)

## 9. Скриншоты (места для вставки)

> При сдаче УП.03 приложите скриншоты в `docs/screenshots/`:

- `pytest-pass.png` — вывод `pytest tests -v`
- `swagger-docs.png` — Swagger UI с роутерами
- `check-bat-pass.png` — успешный `scripts\check.bat`
- `ci-green.png` — GitHub Actions workflow
