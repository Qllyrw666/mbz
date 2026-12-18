@echo off
setlocal
cd /d "%~dp0backend"
set PYTHONDONTWRITEBYTECODE=1

set "PYTHON=python"
if defined ADMIN_PYTHON set "PYTHON=%ADMIN_PYTHON%"

echo [admin] starting backend with %PYTHON%
"%PYTHON%" run.py
