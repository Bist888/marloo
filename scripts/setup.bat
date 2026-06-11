@echo off
setlocal EnableExtensions
cd /d "%~dp0.."

echo === Marlo: установка зависимостей ===

echo [1/4] Backend venv...
cd marlo-backend
if not exist venv (
    python -m venv venv
)
call venv\Scripts\activate.bat
python -m pip install --upgrade pip
pip install -r requirements-dev.txt
if not exist .env (
    copy /Y .env.example .env
    echo Создан marlo-backend\.env — замените SECRET_KEY перед production.
)
cd ..

echo [2/4] Frontend npm...
cd marlo-student-portal
call npm install
if not exist .env.local (
    copy /Y .env.local.example .env.local
)
cd ..

echo [3/4] Root env...
if not exist .env (
    copy /Y .env.example .env
)

echo [4/4] Uploads folder...
if not exist marlo-backend\uploads mkdir marlo-backend\uploads

echo.
echo === Установка завершена. Запуск: scripts\run.bat ===
exit /b 0
