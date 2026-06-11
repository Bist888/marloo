@echo off
setlocal EnableExtensions
cd /d "%~dp0.."

echo === Marlo: проверка API (curl) ===
echo Убедитесь, что backend запущен на :8000 (scripts\run.bat)
echo.

set ERR=0

echo [1/5] GET /health
curl -s -o nul -w "HTTP %%{http_code}\n" http://localhost:8000/health
if errorlevel 1 set ERR=1

echo [2/5] GET /
curl -s http://localhost:8000/
if errorlevel 1 set ERR=1

echo.
echo [3/5] GET /docs (Swagger)
curl -s -o nul -w "HTTP %%{http_code}\n" http://localhost:8000/docs
if errorlevel 1 set ERR=1

echo [4/5] POST /auth/login (ошибочный — ожидаем 401/422)
curl -s -o nul -w "HTTP %%{http_code}\n" -X POST http://localhost:8000/auth/login -H "Content-Type: application/json" -d "{\"email\":\"bad@test.com\",\"password\":\"wrong\"}"
if errorlevel 1 set ERR=1

echo [5/5] GET /api/v1/tasks (без токена — ожидаем 401)
curl -s -o nul -w "HTTP %%{http_code}\n" http://localhost:8000/api/v1/tasks
if errorlevel 1 set ERR=1

echo.
if %ERR%==0 (
    echo === API-проверка завершена. Сохраните скриншот вывода. ===
) else (
    echo === Backend недоступен или curl не установлен. Запустите run.bat ===
)
exit /b %ERR%
