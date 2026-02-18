@echo off
chcp 65001 > nul
REM تطبيق إدارة المطعم - ملف التثبيت التلقائي
REM ===============================================

setlocal enabledelayedexpansion
set "APP_DIR=%~dp0win-unpacked\resources\app"
set "PYTHON_VERSION=3.9"

echo.
echo ═══════════════════════════════════════════════════════════
echo   تطبيق إدارة المطعم - برنامج التثبيت التلقائي
echo ═══════════════════════════════════════════════════════════
echo.

REM التحقق من وجود Python
echo [*] جاري التحقق من وجود Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Python غير مثبت على جهازك
    echo.
    echo هل تريد تحميل Python من الإنترنت؟
    echo اضغط أي زر للمتابعة...
    pause
    goto install_python
)

for /f "tokens=2" %%i in ('python --version 2^>^&1') do set PYVER=%%i
echo [✓] تم العثور على Python: %PYVER%

:skip_python_install

REM التحقق من pip
echo.
echo [*] جاري التحقق من pip...
python -m pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] pip غير موجود، جاري التثبيت...
    python -m ensurepip --upgrade
    if %errorlevel% neq 0 (
        echo [✗] فشل تثبيت pip
        goto error
    )
)
echo [✓] pip موجود وجاهز

REM تحديث pip و setuptools
echo.
echo [*] جاري تحديث pip و setuptools...
python -m pip install --upgrade pip setuptools wheel >nul 2>&1

REM التنقل إلى مجلد التطبيق
echo.
echo [*] جاري الانتقال إلى مجلد التطبيق...
if not exist "%APP_DIR%" (
    echo [✗] لم يتم العثور على مجلد التطبيق: %APP_DIR%
    goto error
)
cd /d "%APP_DIR%"
echo [✓] تم الانتقال إلى: %APP_DIR%

REM تثبيت المكتبات
echo.
echo [*] جاري تثبيت المكتبات المطلوبة...
if not exist "requirements.txt" (
    echo [✗] لم يتم العثور على ملف requirements.txt
    goto error
)

python -m pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo [✗] فشل تثبيت المكتبات
    goto error
)
echo [✓] تم تثبيت جميع المكتبات بنجاح

REM إنشاء قاعدة البيانات
echo.
echo [*] جاري إعداد قاعدة البيانات...
if exist "init_db.py" (
    python init_db.py >nul 2>&1
    if %errorlevel% equ 0 (
        echo [✓] تم إعداد قاعدة البيانات بنجاح
    ) else (
        echo [!] تنبيه: قد توجد مشكلة في قاعدة البيانات
    )
)

REM التحقق من المكتبات المثبتة
echo.
echo [*] جاري التحقق من المكتبات المثبتة:
python -m pip list | findstr "Flask SQLAlchemy"
if %errorlevel% neq 0 (
    echo [!] تنبيه: قد تكون بعض المكتبات الأساسية غير مثبتة
)

REM عرض الرسالة النهائية
echo.
echo ═══════════════════════════════════════════════════════════
echo [✓] تم إكمال التثبيت بنجاح!
echo ═══════════════════════════════════════════════════════════
echo.
echo 📌 المعلومات:
echo    - مسار التطبيق: %APP_DIR%
echo    - إصدار Python: %PYVER%
echo.
echo 🚀 لتشغيل التطبيق، اضغط أي زر...
echo.
pause

REM تشغيل التطبيق
cd /d "%APP_DIR%"
python run_app.py

goto end

:install_python
echo [!] يرجى تثبيت Python يدويً من: https://www.python.org/downloads/
echo [!] تأكد من اختيار "Add Python to PATH" أثناء التثبيت
pause
goto end

:error
echo.
echo ═══════════════════════════════════════════════════════════
echo [✗] حدث خطأ أثناء التثبيت!
echo ═══════════════════════════════════════════════════════════
echo.
pause
exit /b 1

:end
pause
exit /b 0
