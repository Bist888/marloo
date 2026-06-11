@echo off
setlocal EnableExtensions
cd /d "%~dp0.."

echo === Marlo: автотесты (pytest) ===
cd marlo-backend
call venv\Scripts\activate.bat 2>nul
if errorlevel 1 (
    echo venv не найден. Сначала выполните scripts\setup.bat
    exit /b 1
)
pytest tests -v
set ERR=%ERRORLEVEL%
cd ..
if %ERR%==0 (
    echo === Тесты пройдены ===
) else (
    echo === Тесты завершились с ошибками ===
)
exit /b %ERR%
