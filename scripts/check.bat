@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
set ERR=0

echo === Marlo: проверка качества ===

echo.
echo --- Ruff (backend) ---
cd marlo-backend
call venv\Scripts\activate.bat 2>nul
if errorlevel 1 (
    echo venv не найден. Сначала выполните scripts\setup.bat
    exit /b 1
)
ruff check app tests
if errorlevel 1 set ERR=1
ruff format --check app tests
if errorlevel 1 set ERR=1
cd ..

echo.
echo --- ESLint (frontend) ---
cd marlo-student-portal
call npm run lint
if errorlevel 1 set ERR=1
cd ..

echo.
echo --- Pytest (backend) ---
cd marlo-backend
call venv\Scripts\activate.bat
pytest tests -q
if errorlevel 1 set ERR=1
cd ..

echo.
if %ERR%==0 (
    echo === Все проверки пройдены ===
    exit /b 0
) else (
    echo === Есть ошибки проверки ===
    exit /b 1
)
