@echo off
chcp 65001 >nul
title ChatGPT Zapret - installer
cd /d "%~dp0"
where powershell.exe >nul 2>&1
if errorlevel 1 (
  echo PowerShell не найден.
  pause
  exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0INSTALL-OFFICIAL-2.0.0.ps1"
echo.
pause
