@echo off
setlocal
cd /d "%~dp0"
echo ======================================================
echo   HJ PREET v2.0.0 - One-Click Windows Setup
echo ======================================================
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install_preet_windows.ps1"
if errorlevel 1 (
  echo.
  echo Setup encountered an issue. Please ensure Python 3.10+ is installed from https://www.python.org/downloads/
  pause
  exit /b 1
)
echo.
echo HJ PREET setup finished! Starting PREET now...
call "%~dp0Start-HJ-PREET.cmd"
