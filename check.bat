@echo off
chcp 65001 > nul
REM برنامج فحص التكامل - تطبيق إدارة المطعم
REM ==========================================

echo.
echo ═══════════════════════════════════════════════════════════
echo   فحص تكامل التطبيق
echo ═══════════════════════════════════════════════════════════
echo.

setlocal enabledelayedexpansion

REM فحص Python
echo [1/8] فحص Python...
python --version >nul 2>&1
if %errorlevel% equ 0 (
    for /f "tokens=2" %%i in ('python --version 2^>^&1') do set PYVER=%%i
    echo     [✓] Python %PYVER% موجود
) else (
    echo     [✗] Python غير موجود
    goto error
)

REM فحص pip
echo [2/8] فحص pip...
python -m pip --version >nul 2>&1
if %errorlevel% equ 0 (
    echo     [✓] pip موجود
) else (
    echo     [✗] pip غير موجود
    goto error
)

REM الانتقال إلى مجلد التطبيق
set "APP_DIR=%~dp0win-unpacked\resources\app"
echo [3/8] فحص مجلد التطبيق...
if exist "%APP_DIR%" (
    echo     [✓] مجلد التطبيق موجود
    cd /d "%APP_DIR%"
) else (
    echo     [✗] مجلد التطبيق غير موجود
    goto error
)

REM فحص requirements.txt
echo [4/8] فحص ملف requirements.txt...
if exist "requirements.txt" (
    echo     [✓] ملف requirements.txt موجود
) else (
    echo     [✗] ملف requirements.txt غير موجود
    goto error
)

REM فحص المكتبات
echo [5/8] فحص المكتبات المطلوبة...
python -c "import flask" 2>nul
if %errorlevel% equ 0 (
    echo     [✓] Flask موجود
) else (
    echo     [!] تحذير: Flask غير موجود، يرجى تشغيل setup.bat
)

python -c "import flask_sqlalchemy" 2>nul
if %errorlevel% equ 0 (
    echo     [✓] Flask-SQLAlchemy موجود
) else (
    echo     [!] تحذير: Flask-SQLAlchemy غير موجود
)

python -c "import flask_cors" 2>nul
if %errorlevel% equ 0 (
    echo     [✓] Flask-CORS موجود
) else (
    echo     [!] تحذير: Flask-CORS غير موجود
)

REM فحص ملفات Python الأساسية
echo [6/8] فحص ملفات التطبيق...
if exist "app.py" (
    echo     [✓] app.py موجود
) else (
    echo     [✗] app.py غير موجود
)

if exist "run_app.py" (
    echo     [✓] run_app.py موجود
) else (
    echo     [✗] run_app.py غير موجود
)

REM فحص مجلدات البيانات
echo [7/8] فحص مجلدات التطبيق...
if exist "static" (
    echo     [✓] مجلد static موجود
) else (
    echo     [!] تحذير: مجلد static غير موجود
)

if exist "templates" (
    echo     [✓] مجلد templates موجود
) else (
    echo     [!] تحذير: مجلد templates غير موجود
)

REM فحص الميناء
echo [8/8] فحص الميناء 5000...
netstat -ano | findstr ":5000" >nul 2>&1
if %errorlevel% equ 0 (
    echo     [✓] الميناء 5000 متاح (قد يكون التطبيق يعمل بالفعل)
) else (
    echo     [✓] الميناء 5000 غير مستخدم
)

echo.
echo ═══════════════════════════════════════════════════════════
echo [✓] انتهى الفحص بنجاح!
echo ═══════════════════════════════════════════════════════════
echo.
echo 💡 الخطوة التالية:
echo    - اضغط على run.bat لتشغيل التطبيق
echo    - أو اضغط على setup.bat إذا لم تكن قد ثبّتت المكتبات
echo.
pause
exit /b 0

:error
echo.
echo ═══════════════════════════════════════════════════════════
echo [✗] الفحص فشل
echo ═══════════════════════════════════════════════════════════
echo.
echo يرجى تشغيل setup.bat لتثبيت جميع المتطلبات
echo.
pause
exit /b 1
