# CHANGELOG

Формат основан на [Keep a Changelog](https://keepachangelog.com/ru/1.1.0/).  
Версионирование: [SemVer](https://semver.org/lang/ru/).

## [1.0.0] — 2026-06-08

### Added
- Документация эксплуатации УП.03: PROJECT_AUDIT, CONFIGURATION, DEPLOYMENT, TEST_PLAN, API_TEST_REPORT, DEFECT_LOG, SECURITY_CHECKLIST, BACKUP_RESTORE_REPORT, RISK_REGISTER, INCIDENT_REPORT, DEMO_SCRIPT, PORTFOLIO
- Windows-скрипты: `scripts/setup.bat`, `run.bat`, `check.bat`, `format.bat`
- `Makefile` с целями setup, run, check, format, docker-up/down, logs
- `docker-compose.prod.yml` для production/demo
- `.env.example`, `.env.production.example`, `.env.demo.example` (корень + backend)
- `.dockerignore` для backend и frontend
- Ruff + pytest smoke-тесты (`marlo-backend/tests/`)
- GitHub Actions CI (`.github/workflows/ci.yml`)
- Шаблон GitHub Issue для инцидентов

### Fixed
- Next.js Docker build: `output: "standalone"` в `next.config.ts` (INC-2026-0608-001)
- `NEXT_PUBLIC_API_URL` build-arg в frontend Dockerfile

### Changed
- `.gitignore`: test DB, marlo_db.db
- `marlo-backend/uploads/.gitkeep` для пустой папки uploads

### Security
- Документирован чеклист безопасности; секреты только в локальных `.env`

## [0.1.0] — 2026-05 (УП.02)

### Added
- FastAPI backend: auth, tasks, KPI, analytics, submissions
- Next.js student portal + admin panel
- JWT auth с ролями admin / manager / student
- docker-compose.yml (Postgres + backend + frontend)
- README, RUN.md

[1.0.0]: https://github.com/your-org/Internship_Performance_Tracker/releases/tag/v1.0.0
[0.1.0]: https://github.com/your-org/Internship_Performance_Tracker/releases/tag/v0.1.0
