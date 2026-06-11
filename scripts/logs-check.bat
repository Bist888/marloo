@echo off
setlocal EnableExtensions
cd /d "%~dp0.."

echo === Marlo: проверка логов ===
if not exist reports mkdir reports

docker compose ps 2>nul | findstr /I "marlo" >nul
if %ERRORLEVEL%==0 (
    echo Docker запущен — сохраняем последние 100 строк логов...
    docker compose logs --tail=100 > reports\logs_tail.txt 2>&1
    echo Логи: reports\logs_tail.txt
) else (
    echo Docker не запущен — проверьте окно Marlo Backend вручную.
    echo Если backend локальный, критических Traceback в консоли быть не должно.
    echo [local mode] Backend logs: см. окно "Marlo Backend" > reports\logs_tail.txt
    echo [local mode] Проверьте окно uvicorn вручную. > reports\logs_tail.txt
)

echo === Проверка логов завершена ===
exit /b 0
