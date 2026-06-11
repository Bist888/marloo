# TEST_PLAN — план тестирования

**Проект:** Marlo Internship Performance Tracker  
**Версия:** 1.0.0  
**Дата:** 2026-06-08

## 1. Цели тестирования

- Подтвердить работоспособность auth (JWT, refresh, RBAC)
- Проверить CRUD задач, KPI, посещаемость, feedback, uploads
- Убедиться в корректности дашборда и отчётов
- Проверить сборку Docker и CI pipeline

## 2. Область тестирования


| Модуль                         | In scope       | Out of scope         |
| ------------------------------ | -------------- | -------------------- |
| FastAPI `/auth/`*              | ✅              | —                    |
| `/api/v1/tasks`, KPI, rankings | ✅              | —                    |
| `/api/v1/analytics`, dashboard | ✅              | —                    |
| `/api/v1/submissions`          | ✅              | —                    |
| Next.js UI (student + admin)   | Ручное + smoke | Полный e2e (backlog) |
| Нагрузочное тестирование       | —              | Backlog              |


## 3. Уровни тестирования


| Уровень          | Инструмент                  | Команда                            |
| ---------------- | --------------------------- | ---------------------------------- |
| Unit / API smoke | pytest + httpx              | `scripts\check.bat` (часть pytest) |
| Lint             | Ruff, ESLint                | `scripts\check.bat`                |
| API интеграция   | Swagger / curl / PowerShell | Ручной чеклист ниже                |
| UI               | Браузер Chrome DevTools     | Ручной                             |
| CI               | GitHub Actions              | push / PR → `ci.yml`               |
| Docker           | docker compose              | `docker compose up --build`        |


## 4. Сценарии — Authentication


| ID      | Сценарий                      | Шаги                               | Ожидание               | Приоритет |
| ------- | ----------------------------- | ---------------------------------- | ---------------------- | --------- |
| AUTH-01 | Регистрация студента          | POST `/auth/register` role=student | 200, user в ответе     | P1        |
| AUTH-02 | Логин                         | POST `/auth/login`                 | access + refresh token | P1        |
| AUTH-03 | Refresh                       | POST `/auth/refresh`               | новая пара токенов     | P1        |
| AUTH-04 | /auth/me                      | GET с Bearer                       | данные текущего user   | P1        |
| AUTH-05 | RBAC student → admin endpoint | GET `/auth/users` как student      | 403                    | P1        |


## 5. Сценарии — Tasks & KPI


| ID      | Сценарий                  | Шаги                             | Ожидание              | Приоритет |
| ------- | ------------------------- | -------------------------------- | --------------------- | --------- |
| TASK-01 | Создание задачи (manager) | POST `/api/v1/tasks`             | 200/201, task id      | P1        |
| TASK-02 | Назначение студенту       | POST `/api/v1/tasks/{id}/assign` | assignment создан     | P1        |
| TASK-03 | Мои задачи (student)      | GET `/api/v1/tasks/my-tasks`     | список назначенных    | P1        |
| KPI-01  | Шаблон KPI (admin)        | POST `/api/v1/kpi/templates`     | template id           | P2        |
| KPI-02  | Значение KPI (manager)    | POST `/api/v1/kpi/values`        | value сохранён        | P2        |
| KPI-03  | Мой KPI (student)         | GET `/api/v1/kpi/my-kpi`         | агрегированные данные | P2        |


## 6. Сценарии — Analytics & Submissions


| ID     | Сценарий               | Ожидание                             | Приоритет |
| ------ | ---------------------- | ------------------------------------ | --------- |
| AN-01  | POST attendance        | запись создана                       | P2        |
| AN-02  | POST feedback          | feedback привязан к student          | P2        |
| AN-03  | GET dashboard/stats    | метрики для admin                    | P1        |
| SUB-01 | Upload файла (student) | multipart 200, файл в uploads/       | P1        |
| SUB-02 | Timeline student       | GET `/api/v1/timeline/{id}` own only | P2        |


## 7. Сценарии — Frontend (ручные)


| ID    | Сценарий                        | Ожидание                     |
| ----- | ------------------------------- | ---------------------------- |
| UI-01 | /register → login → dashboard   | редирект, данные на дашборде |
| UI-02 | /tasks — список задач           | отображение статусов         |
| UI-03 | /uploads — загрузка             | файл появляется в списке     |
| UI-04 | /admin/login → dashboard        | доступ только admin/manager  |
| UI-05 | DevTools Network — нет 401 loop | стабильный refresh           |


## 8. Сценарии — Инфраструктура


| ID     | Сценарий     | Команда                | Ожидание                  |
| ------ | ------------ | ---------------------- | ------------------------- |
| INF-01 | Setup        | `scripts\setup.bat`    | exit 0                    |
| INF-02 | Check        | `scripts\check.bat`    | ruff + eslint + pytest OK |
| INF-03 | Health       | `curl /health`         | `{"status":"ok"}`         |
| INF-04 | Docker build | `docker compose build` | образы собраны            |
| INF-05 | CI           | push to main           | GitHub Actions green      |


## 9. Критерии качества (exit criteria)

- `scripts\check.bat` завершается с кодом 0
- Минимум 3 pytest-теста проходят
- Все сценарии P1 пройдены вручную или через API
- Нет открытых дефектов P1 в DEFECT_LOG.md
- Docker compose поднимает все 3 сервиса

## 10. Тестовые данные


| Роль    | Email (пример)                                  | Пароль      |
| ------- | ----------------------------------------------- | ----------- |
| admin   | [admin@marlo.demo](mailto:admin@marlo.demo)     | Admin123!   |
| manager | [manager@marlo.demo](mailto:manager@marlo.demo) | Manager123! |
| student | [student@marlo.demo](mailto:student@marlo.demo) | Student123! |


> Создаются через `/auth/register` при первом прогоне; не хранить реальные пароли в репозитории.

## 11. Отчёты

- [API_TEST_REPORT.md](API_TEST_REPORT.md) — результаты инструментальной проверки API
- [DEFECT_LOG.md](DEFECT_LOG.md) — журнал дефектов