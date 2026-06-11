# INCIDENT_REPORT — инцидент сопровождения

## Метаданные

| Поле | Значение |
|------|----------|
| **ID инцидента** | INC-2026-0608-001 |
| **GitHub Issue** | [#1 Docker frontend не стартует — missing server.js](.github/ISSUE_TEMPLATE/incident_report.md) |
| **Дата обнаружения** | 2026-06-01 |
| **Дата закрытия** | 2026-06-08 |
| **Severity** | P1 — блокирует Docker-deploy |
| **Затронутые компоненты** | marlo-student-portal, Docker |

## 1. Описание проблемы

При сборке и запуске `docker compose up --build` контейнер `marlo_frontend` завершался с ошибкой: не найден `server.js` в standalone-сборке Next.js. Локальный `npm run dev` работал нормально.

**Симптомы для пользователя:** фронтенд недоступен на :3000 в Docker-окружении; backend и Postgres работали.

## 2. Диагностика

| Шаг | Действие | Результат |
|-----|----------|-----------|
| 1 | `docker compose logs frontend` | `Cannot find module '/app/server.js'` |
| 2 | Проверка Dockerfile | COPY из `.next/standalone` |
| 3 | Локальный `npm run build` | папка `.next/standalone` отсутствует |
| 4 | Документация Next.js | требуется `output: 'standalone'` в config |

**Гипотеза:** Dockerfile написан под standalone-режим, но `next.config.ts` его не включал.

## 3. Причина (root cause)

Несоответствие между multi-stage Dockerfile (ожидает standalone output) и конфигурацией Next.js без `output: "standalone"`.

## 4. Исправление

**Коммит (логически):** добавлено в `marlo-student-portal/next.config.ts`:

```typescript
output: "standalone",
```

Дополнительно в УП.03:
- `.dockerignore` для уменьшения контекста сборки
- `ARG NEXT_PUBLIC_API_URL` в Dockerfile для prod build

## 5. Проверка после исправления

```powershell
docker compose build frontend
docker compose up -d frontend
curl -I http://localhost:3000
```

| Проверка | Результат |
|----------|-----------|
| Build exit code | 0 ✅ |
| Container running | ✅ |
| HTTP 200/307 на :3000 | ✅ |

## 6. Профилактика

- Добавить шаг `npm run build` в CI (frontend job в `ci.yml`) ✅
- Зафиксировать в DEFECT_LOG.md как DEF-001 ✅
- В TEST_PLAN добавить INF-04 Docker build ✅

## 7. Временная шкала

| Время | Событие |
|-------|---------|
| T+0 | Обнаружен при первом Docker demo |
| T+30m | Диагностика логов, сверка с Next.js docs |
| T+45m | Правка next.config.ts |
| T+60m | Пересборка, проверка — resolved |

## 8. Шаблон GitHub Issue (текст для создания)

```markdown
### Описание
Docker frontend container crashes: missing server.js

### Шаги воспроизведения
1. docker compose up --build
2. docker compose logs frontend

### Ожидание
Frontend on http://localhost:3000

### Факт
Error: Cannot find module server.js

### Окружение
- OS: Windows 10
- Docker Desktop 4.x
- Branch: main

### Диагностика
- next.config.ts lacked output: standalone

### Решение
Added output: standalone to next.config.ts
```
