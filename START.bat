@echo off
chcp 65001 >nul
title ChatGPT Zapret
cd /d "%~dp0"
:menu
cls
echo =====================================
echo          CHATGPT ZAPRET
echo =====================================
echo.
echo 1. Проверить YouTube, Discord и ChatGPT
echo 2. Открыть папку с профилями
echo 3. Открыть инструкцию
echo 0. Выход
echo.
choice /c 1230 /n /m "Выбери пункт: "
if errorlevel 4 exit /b
if errorlevel 3 start "" "%~dp0README.md" & goto menu
if errorlevel 2 start "" "%~dp0profiles" & goto menu
if errorlevel 1 powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\check-services.ps1" & pause & goto menu
