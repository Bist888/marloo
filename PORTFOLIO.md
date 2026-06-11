# PORTFOLIO — итоговый комплект УП.03

**Проект:** Marlo Internship Performance Tracker  
**Версия:** 1.0.0  
**Дата комплектации:** 2026-06-08

## Репозиторий

| Ресурс | Ссылка |
|--------|--------|
| GitHub | `https://github.com/<org>/Internship_Performance_Tracker` |
| Release v1.0.0 | `https://github.com/<org>/Internship_Performance_Tracker/releases/tag/v1.0.0` |

> Замените `<org>` на фактический аккаунт/организацию.

## Демо

| Ресурс | URL |
|--------|-----|
| Frontend (local) | http://localhost:3000 |
| API / Swagger | http://localhost:8000/docs |
| Health | http://localhost:8000/health |

## Документы по блокам чеклиста

### Блок 1 — Аудит и конфигурация

| Документ | Путь |
|----------|------|
| Аудит проекта | [PROJECT_AUDIT.md](PROJECT_AUDIT.md) |
| Конфигурация | [CONFIGURATION.md](CONFIGURATION.md) |
| .env примеры | [.env.example](.env.example), [marlo-backend/.env.example](marlo-backend/.env.example) |

### Блок 2 — Запуск и инфраструктура

| Артефакт | Путь |
|----------|------|
| setup.bat | [scripts/setup.bat](scripts/setup.bat) |
| run.bat | [scripts/run.bat](scripts/run.bat) |
| check.bat | [scripts/check.bat](scripts/check.bat) |
| format.bat | [scripts/format.bat](scripts/format.bat) |
| Makefile | [Makefile](Makefile) |
| Docker dev | [docker-compose.yml](docker-compose.yml) |
| Docker prod | [docker-compose.prod.yml](docker-compose.prod.yml) |
| Dockerfile backend | [marlo-backend/Dockerfile](marlo-backend/Dockerfile) |
| Dockerfile frontend | [marlo-student-portal/Dockerfile](marlo-student-portal/Dockerfile) |
| Ruff | [marlo-backend/pyproject.toml](marlo-backend/pyproject.toml) |
| ESLint | [marlo-student-portal/.eslintrc.json](marlo-student-portal/.eslintrc.json) |

### Блок 3 — Деплой

| Документ | Путь |
|----------|------|
| Развёртывание | [DEPLOYMENT.md](DEPLOYMENT.md) |
| Production env | [.env.production.example](.env.production.example) |
| Demo env | [.env.demo.example](.env.demo.example) |

### Блок 4 — Тестирование

| Документ | Путь |
|----------|------|
| План тестов | [TEST_PLAN.md](TEST_PLAN.md) |
| Отчёт API | [API_TEST_REPORT.md](API_TEST_REPORT.md) |
| Журнал дефектов | [DEFECT_LOG.md](DEFECT_LOG.md) |
| pytest | [marlo-backend/tests/](marlo-backend/tests/) |

### Блок 5 — Безопасность и риски

| Документ | Путь |
|----------|------|
| Чеклист безопасности | [SECURITY_CHECKLIST.md](SECURITY_CHECKLIST.md) |
| Backup / Restore | [BACKUP_RESTORE_REPORT.md](BACKUP_RESTORE_REPORT.md) |
| Реестр рисков | [RISK_REGISTER.md](RISK_REGISTER.md) |

### Блок 6 — Сопровождение

| Документ | Путь |
|----------|------|
| Инцидент | [INCIDENT_REPORT.md](INCIDENT_REPORT.md) |
| Issue template | [.github/ISSUE_TEMPLATE/incident_report.md](.github/ISSUE_TEMPLATE/incident_report.md) |
| CI | [.github/workflows/ci.yml](.github/workflows/ci.yml) |
| Changelog | [CHANGELOG.md](CHANGELOG.md) |
| Release notes | [RELEASE_NOTES.md](RELEASE_NOTES.md) |

### Блок 7 — Презентация и защита

| Документ | Путь |
|----------|------|
| Слайды (текст) | [PRESENTATION.md](PRESENTATION.md) |
| Слайды (HTML, F11) | [presentation.html](presentation.html) |
| Сценарий демо | [DEMO_SCRIPT.md](DEMO_SCRIPT.md) |
| Шпаргалка к защите | [DEFENSE_GUIDE.md](DEFENSE_GUIDE.md) |
| Заливка на GitHub | [GIT_UPLOAD_GUIDE.md](GIT_UPLOAD_GUIDE.md) |

### Блок 4 (доп.) — Скрипты этапа 4

| Скрипт | Путь |
|--------|------|
| test.bat | [scripts/test.bat](scripts/test.bat) |
| api-test.bat | [scripts/api-test.bat](scripts/api-test.bat) |
| quality-check.bat | [scripts/quality-check.bat](scripts/quality-check.bat) |
| performance.bat | [scripts/performance.bat](scripts/performance.bat) |
| logs-check.bat | [scripts/logs-check.bat](scripts/logs-check.bat) |

## Скриншоты (добавить при сдаче)

Создайте папку `docs/screenshots/` и приложите:

| Файл | Содержание |
|------|------------|
| `setup-ok.png` | Успешный `scripts\setup.bat` |
| `check-ok.png` | Успешный `scripts\check.bat` |
| `pytest-ok.png` | Вывод pytest |
| `docker-ps.png` | `docker compose ps` |
| `swagger.png` | Swagger UI |
| `ui-dashboard.png` | Дашборд студента |
| `ci-green.png` | GitHub Actions |
| `health.png` | `/health` в браузере или curl |

## Быстрая проверка комплекта (для комиссии)

```powershell
cd Internship_Performance_Tracker-main
scripts\setup.bat
scripts\check.bat
scripts\run.bat
# В другом терминале:
curl http://localhost:8000/health
```

Ожидание: check.bat exit 0, health `ok`, UI на :3000.

## Контакты

- Автор: *[ФИО, email]*
- Наставник: *[ФИО]*
