@echo off
setlocal EnableExtensions
cd /d "%~dp0.."

echo === Marlo: проверка производительности (замер API) ===
echo Убедитесь, что backend запущен на :8000
echo.

if not exist reports mkdir reports

echo Замер 5 запросов GET /health...
powershell -NoProfile -Command ^
  "$times = 1..5 | ForEach-Object { $sw = [Diagnostics.Stopwatch]::StartNew(); Invoke-RestMethod -Uri 'http://localhost:8000/health' -TimeoutSec 5 | Out-Null; $sw.Stop(); $sw.ElapsedMilliseconds }; $avg = [math]::Round(($times | Measure-Object -Average).Average, 1); Write-Host ('Среднее время ответа /health: ' + $avg + ' ms'); $times | ForEach-Object { Write-Host ('  запрос: ' + $_ + ' ms') }; 'Среднее: ' + $avg + ' ms' | Out-File -Encoding utf8 reports\performance_summary.txt"

if errorlevel 1 (
    echo Backend недоступен. Запустите scripts\run.bat
    exit /b 1
)

echo.
echo Результат сохранён в reports\performance_summary.txt
echo Для web: откройте Chrome DevTools -^> Lighthouse на http://localhost:3000
echo === Готово ===
exit /b 0
