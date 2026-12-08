@echo off
REM Auto-commit service launcher
REM This script starts the PowerShell auto-commit monitor

cd /d "%~dp0"

REM Allow script execution and start the auto-commit monitor
powershell -NoProfile -ExecutionPolicy Bypass -File "auto-commit.ps1"

pause
