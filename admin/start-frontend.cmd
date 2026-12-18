@echo off
setlocal
cd /d "%~dp0frontend"

if not exist "node_modules\.bin\vite.cmd" (
  echo [admin] installing frontend dependencies...
  call npm ci --no-audit --no-fund
  if errorlevel 1 exit /b 1
)

echo [admin] starting frontend at http://127.0.0.1:5174
call npm run dev
