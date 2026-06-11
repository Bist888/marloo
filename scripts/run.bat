@echo off
setlocal EnableExtensions
cd /d "%~dp0.."

echo === Marlo: локальный запуск (backend + frontend) ===
echo Backend:  http://localhost:8000/docs
echo Frontend: http://localhost:3000
echo Остановка: закройте оба окна или Ctrl+C в каждом.
echo.

start "Marlo Backend" cmd /k "cd /d %CD%\marlo-backend && call venv\Scripts\activate.bat && uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"
timeout /t 3 /nobreak >nul
start "Marlo Frontend" cmd /k "cd /d %CD%\marlo-student-portal && npm run dev"

exit /b 0
