# تطبيق إدارة المطعم - ملف التثبيت التلقائي (PowerShell)
# ====================================================

# Set execution policy for this session
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process -Force

# إعدادات ANSI colors
$Colors = @{
    'Green'   = "`e[32m"
    'Red'     = "`e[31m"
    'Yellow'  = "`e[33m"
    'Cyan'    = "`e[36m"
    'Reset'   = "`e[0m"
}

# دوال مساعدة
function Write-Header {
    param([string]$Text)
    Write-Host
    Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "  $Text" -ForegroundColor Cyan
    Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host
}

function Write-Success {
    param([string]$Text)
    Write-Host "[✓] $Text" -ForegroundColor Green
}

function Write-Error-Custom {
    param([string]$Text)
    Write-Host "[✗] $Text" -ForegroundColor Red
}

function Write-Info {
    param([string]$Text)
    Write-Host "[*] $Text" -ForegroundColor Yellow
}

# البداية
Write-Header "تطبيق إدارة المطعم - برنامج التثبيت التلقائي"

# إعداد المسارات
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$AppDir = Join-Path $ScriptDir "win-unpacked\resources\app"

Write-Info "مسار التطبيق: $AppDir"

# التحقق من وجود Python
Write-Info "جاري التحقق من وجود Python..."
try {
    $PythonVersion = python --version 2>&1
    Write-Success "تم العثور على Python: $PythonVersion"
} catch {
    Write-Error-Custom "Python غير مثبت!"
    Write-Host
    Write-Host "يرجى تحميل وتثبيت Python من: https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "تأكد من اختيار 'Add Python to PATH' أثناء التثبيت" -ForegroundColor Yellow
    Read-Host "اضغط Enter للخروج"
    exit 1
}

# التحقق من pip
Write-Info "جاري التحقق من pip..."
try {
    python -m pip --version | Out-Null
    Write-Success "pip موجود وجاهز"
} catch {
    Write-Error-Custom "pip غير موجود. جاري التثبيت..."
    python -m ensurepip --upgrade
    if ($LASTEXITCODE -ne 0) {
        Write-Error-Custom "فشل تثبيت pip"
        exit 1
    }
}

# تحديث pip
Write-Info "جاري تحديث pip و setuptools..."
python -m pip install --upgrade pip setuptools wheel -q

# التحقق من وجود مجلد التطبيق
if (-not (Test-Path $AppDir)) {
    Write-Error-Custom "لم يتم العثور على مجلد التطبيق: $AppDir"
    Read-Host "اضغط Enter للخروج"
    exit 1
}

# الانتقال إلى مجلد التطبيق
Write-Info "جاري الانتقال إلى مجلد التطبيق..."
Set-Location $AppDir
Write-Success "تم الانتقال بنجاح"

# التحقق من requirements.txt
if (-not (Test-Path "requirements.txt")) {
    Write-Error-Custom "لم يتم العثور على ملف requirements.txt"
    Read-Host "اضغط Enter للخروج"
    exit 1
}

# تثبيت المكتبات
Write-Info "جاري تثبيت المكتبات المطلوبة..."
python -m pip install -r requirements.txt -q
if ($LASTEXITCODE -ne 0) {
    Write-Error-Custom "فشل تثبيت المكتبات"
    Read-Host "اضغط Enter للخروج"
    exit 1
}
Write-Success "تم تثبيت جميع المكتبات بنجاح"

# إنشاء قاعدة البيانات
Write-Info "جاري إعداد قاعدة البيانات..."
if (Test-Path "init_db.py") {
    python init_db.py -q 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Success "تم إعداد قاعدة البيانات بنجاح"
    } else {
        Write-Host "[!] تنبيه: قد توجد مشكلة في قاعدة البيانات" -ForegroundColor Yellow
    }
}

# التحقق النهائي
Write-Info "جاري التحقق النهائي من المكتبات..."
$InstalledPackages = python -m pip list
if ($InstalledPackages -match "Flask" -and $InstalledPackages -match "SQLAlchemy") {
    Write-Success "جميع المكتبات الأساسية مثبتة"
} else {
    Write-Host "[!] تنبيه: قد تكون بعض المكتبات الأساسية غير مثبتة" -ForegroundColor Yellow
}

# الرسالة النهائية
Write-Header "تم إكمال التثبيت بنجاح!"

Write-Host "📌 معلومات التثبيت:" -ForegroundColor Cyan
Write-Host "   - مسار التطبيق: $AppDir"
Write-Host "   - إصدار Python: $PythonVersion"
Write-Host

Write-Host "🚀 خيارات:" -ForegroundColor Green
Write-Host "   1. تشغيل التطبيق الآن"
Write-Host "   2. الخروج"
Write-Host

$Choice = Read-Host "اختر خياراً (1 أو 2)"

if ($Choice -eq "1") {
    Write-Host
    Write-Info "جاري تشغيل التطبيق..."
    Write-Host "التطبيق يعمل على: http://localhost:5000" -ForegroundColor Green
    Write-Host "اضغط Ctrl+C للإيقاف" -ForegroundColor Yellow
    Write-Host
    python run_app.py
} else {
    Write-Host "شكراً لاستخدامك تطبيق إدارة المطعم!" -ForegroundColor Green
}

exit 0
