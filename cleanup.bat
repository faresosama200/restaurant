@echo off
REM برنامج التنظيف - تطبيق إدارة المطعم
REM ====================================

chcp 65001 > nul
setlocal enabledelayedexpansion

set "APP_DIR=%~dp0win-unpacked\resources\app"

if not exist "%APP_DIR%" (
    echo [✗] خطأ: لم يتم العثور على مجلد التطبيق
    pause
    exit /b 1
)

cd /d "%APP_DIR%"
python cleanup.py
pause
exit /b %errorlevel%
