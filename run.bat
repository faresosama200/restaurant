@echo off
REM تطبيق إدارة المطعم - ملف التشغيل السريع
REM ==========================================

chcp 65001 > nul
setlocal enabledelayedexpansion

echo.
echo ═══════════════════════════════════════════════════════════
echo   تطبيق إدارة المطعم - برنامج التشغيل
echo ═══════════════════════════════════════════════════════════
echo.

set "APP_DIR=%~dp0win-unpacked\resources\app"

REM التحقق من وجود مجلد التطبيق
if not exist "%APP_DIR%" (
    echo [✗] خطأ: لم يتم العثور على مجلد التطبيق
    echo مسار البحث: %APP_DIR%
    pause
    exit /b 1
)

REM الانتقال إلى مجلد التطبيق
cd /d "%APP_DIR%"

REM التحقق من وجود Python
echo [*] جاري التحقق من البيئة...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [✗] خطأ: Python غير مثبت
    echo يرجى تشغيل ملف setup.bat أولاً لتثبيت جميع المتطلبات
    echo.
    pause
    exit /b 1
)

REM التحقق من المكتبات
python -c "import flask; import flask_sqlalchemy" >nul 2>&1
if %errorlevel% neq 0 (
    echo [✗] خطأ: المكتبات المطلوبة غير مثبتة
    echo يرجى تشغيل ملف setup.bat لتثبيتها
    echo.
    pause
    exit /b 1
)

echo [✓] جميع المتطلبات موجودة

REM تشغيل التطبيق
echo.
echo [*] جاري تشغيل التطبيق...
echo.
echo ═══════════════════════════════════════════════════════════
echo   التطبيق يعمل بنجاح!
echo ═══════════════════════════════════════════════════════════
echo.
echo   🌐 افتح متصفحك وادخل: http://localhost:5000
echo.
echo   📝 اضغط Ctrl+C للإيقاف
echo.
echo ═══════════════════════════════════════════════════════════
echo.

python run_app.py
exit /b %errorlevel%
