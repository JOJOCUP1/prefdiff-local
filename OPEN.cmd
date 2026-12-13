@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" python -m venv .venv
.venv\Scripts\python.exe -m pip install .
if errorlevel 1 (
 pause
 exit /b 1
)
.venv\Scripts\prefdiff.exe --help
pause
if errorlevel 1 pause
