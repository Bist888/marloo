# SECURITY_CHECKLIST — проверка безопасности

**Дата проверки:** 2026-06-08  
**Версия:** 1.0.0

## 1. Секреты и конфигурация

| # | Проверка | Результат | Действие |
|---|----------|-----------|----------|
| 1.1 | `.env`, `.env.local` в `.gitignore` | ✅ | Строки 17–19 `.gitignore` |
| 1.2 | В репозитории только `.env.example` без реальных ключей | ✅ | `SECRET_KEY=replace-me…` |
| 1.3 | Production: уникальный `SECRET_KEY` | ⚠️ | Обязательно при deploy — CONFIGURATION.md |
| 1.4 | Postgres password не дефолтный в prod | ⚠️ | Задать в `.env.production` |
| 1.5 | `uploads/` не содержит реальных файлов в git | ✅ | `uploads/*` в .gitignore |

## 2. Аутентификация и авторизация

| # | Проверка | Результат |
|---|----------|-----------|
| 2.1 | Пароли хешируются (bcrypt) | ✅ `security.py` |
| 2.2 | JWT access + refresh с TTL | ✅ env: 30 min / 7 days |
| 2.3 | RBAC: admin / manager / student | ✅ `dependencies.py` |
| 2.4 | Student не может GET /auth/users | ✅ 403 (API_TEST_REPORT) |
| 2.5 | Student timeline — только свой id | ✅ router logic |

## 3. CORS и сеть

| # | Проверка | Результат | Рекомендация |
|---|----------|-----------|--------------|
| 3.1 | CORS не `*` с credentials | ✅ явный список origins | — |
| 3.2 | Production CORS только prod-домен | ⚠️ | Убрать localhost из prod `.env` |
| 3.3 | Postgres порт 5432 в dev compose | ⚠️ | В prod compose порт не проброшен наружу ✅ |
| 3.4 | HTTPS на публичном стенде | ⚠️ | nginx/Caddy + TLS |

## 4. Debug и информационная утечка

| # | Проверка | Результат |
|---|----------|-----------|
| 4.1 | SQL echo в prod | ❌ echo=True — DEF-004 |
| 4.2 | Swagger `/docs` в prod | ⚠️ | Отключить или защитить basic auth |
| 4.3 | Stack traces клиенту | ✅ FastAPI default — без лишних деталей в prod |
| 4.4 | `NODE_ENV=production` в prod compose | ✅ |

## 5. Зависимости

| # | Проверка | Результат | Команда |
|---|----------|-----------|---------|
| 5.1 | Python deps зафиксированы | ⚠️ | ranges в requirements.txt |
| 5.2 | npm audit | ⚠️ | `npm audit` после `npm install` |
| 5.3 | bcrypt pin `<4.1` | ✅ | совместимость passlib |

**Рекомендация:** периодически `pip audit` / Dependabot.

## 6. Загрузка файлов

| # | Проверка | Результат |
|---|----------|-----------|
| 6.1 | Upload только для student | ✅ submissions router |
| 6.2 | Валидация типа/размера файла | ⚠️ | Ограничить MIME и max size (backlog) |
| 6.3 | Путь traversal | ⚠️ | Проверить sanitization имени файла |

## 7. Резервное копирование

| # | Проверка | Документ |
|---|----------|----------|
| 7.1 | Процедура backup Postgres | BACKUP_RESTORE_REPORT.md |
| 7.2 | Backup uploads | BACKUP_RESTORE_REPORT.md |

## 8. Итог

| Категория | Оценка |
|-----------|--------|
| Секреты в репо | ✅ Пройдено |
| Auth/RBAC | ✅ Пройдено |
| CORS/сеть | ⚠️ Требует настройки на prod |
| Debug/утечки | ⚠️ SQL echo, открытый Swagger |
| Зависимости | ⚠️ Мониторинг обновлений |

**Критичных уязвимостей не обнаружено** при условии смены дефолтных секретов перед публичным deploy.
