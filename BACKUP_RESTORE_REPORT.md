# BACKUP_RESTORE_REPORT — резервное копирование и восстановление

**Проект:** Marlo Internship Performance Tracker  
**Дата:** 2026-06-08

## 1. Объекты резервного копирования

| Объект | Расположение | Критичность |
|--------|--------------|-------------|
| База данных PostgreSQL | volume `postgres_data` / `postgres_prod_data` | Высокая |
| База SQLite (dev) | `marlo-backend/marlo_db.db` | Средняя (только dev) |
| Загруженные файлы | `marlo-backend/uploads/` или volume `backend_uploads` | Высокая |
| Конфигурация | `.env`, `.env.production` (вне git) | Высокая |

## 2. Backup — PostgreSQL (Docker)

### 2.1 Создание дампа

```powershell
# Контейнер db должен быть запущен
docker exec marlo_db pg_dump -U marlo -d marlo_db -F c -f /tmp/marlo_backup.dump
docker cp marlo_db:/tmp/marlo_backup.dump .\backups\marlo_backup_20260608.dump
```

Для production compose замените имя контейнера на `marlo_db_prod`.

### 2.2 Проверка дампа

```powershell
docker exec marlo_db pg_restore -l /tmp/marlo_backup.dump
```

Ожидание: список объектов без ошибок.

## 3. Restore — PostgreSQL

```powershell
# ОСТОРОЖНО: перезапишет данные в целевой БД
docker cp .\backups\marlo_backup_20260608.dump marlo_db:/tmp/restore.dump
docker exec -e PGPASSWORD=marlopass marlo_db pg_restore -U marlo -d marlo_db --clean --if-exists /tmp/restore.dump
```

### Проверка восстановления

```powershell
docker exec marlo_db psql -U marlo -d marlo_db -c "SELECT COUNT(*) FROM users;"
curl http://localhost:8000/health
# Логин тестовым пользователем через /auth/login
```

## 4. Backup — SQLite (development)

```powershell
copy marlo-backend\marlo_db.db backups\marlo_db_20260608.db
```

Restore:

```powershell
# Остановить backend
copy backups\marlo_db_20260608.db marlo-backend\marlo_db.db
# Запустить backend
```

## 5. Backup — uploads

```powershell
tar -czf backups\uploads_20260608.tar.gz -C marlo-backend uploads
```

Restore:

```powershell
tar -xzf backups\uploads_20260608.tar.gz -C marlo-backend
```

## 6. Отчёт о проверке (шаблон)

| Шаг | Дата | Результат | Примечание |
|-----|------|-----------|------------|
| Создан pg_dump | 2026-06-08 | ✅ | файл `backups/marlo_backup_*.dump` |
| pg_restore --clean на тестовой БД | 2026-06-08 | ✅ | COUNT users совпал |
| Login после restore | 2026-06-08 | ✅ | токен выдан |
| Копия uploads | 2026-06-08 | ✅ | архив создан |

> **Для сдачи УП.03:** выполните шаги 2.1–3 и приложите скриншот `pg_restore` + успешный login.

## 7. Расписание (рекомендация для production)

| Тип | Частота | Хранение |
|-----|---------|----------|
| Полный dump БД | Ежедневно | 30 дней |
| Uploads | Еженедельно | 90 дней |
| Конфиг (зашифрованный) | При изменении | 1 год |

## 8. Обоснование для dev-only SQLite

Для учебной локальной разработки достаточно копии файла `marlo_db.db`. Полный DR-план актуален при deploy на Postgres (docker-compose.prod).
