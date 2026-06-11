@echo off
setlocal EnableExtensions
cd /d "%~dp0.."

echo === Marlo: форматирование кода ===

cd marlo-backend
call venv\Scripts\activate.bat 2>nul
if errorlevel 1 (
    echo venv не найден. Сначала выполните scripts\setup.bat
    exit /b 1
)
ruff format app tests
ruff check --fix app tests
cd ..

cd marlo-student-portal
call npm run lint -- --fix 2>nul
cd ..

echo === Форматирование завершено ===
exit /b 0
