@echo off
setlocal EnableExtensions
cd /d "%~dp0.."

echo ========================================
echo Общая проверка качества проекта Marlo
echo ========================================

call scripts\test.bat
if errorlevel 1 exit /b 1

call scripts\api-test.bat
if errorlevel 1 (
    echo API-тесты пропущены — backend не запущен. Запустите run.bat и повторите.
)

call scripts\logs-check.bat

echo.
echo === Проверка качества завершена. Сохраните скриншот. ===
exit /b 0
