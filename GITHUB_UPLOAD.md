# 📤 رفع المشروع على GitHub

هذا الملف يحتوي على تعليمات رفع المشروع على GitHub وجعله متاحاً أون لاين.

---

## ✅ ما تم إنجازه:

✓ تم تهيئة مستودع Git محلي
✓ تم إنشاء أول commit
✓ تم تكوين .gitignore

---

## 🚀 الخطوات التالية:

### 1️⃣ إنشاء مستودع على GitHub:

1. اذهب إلى: https://github.com/new
2. أدخل اسم المستودع: `tailam-restaurant`
3. أضف وصف: "Restaurant Management System with Auto-Print Invoice Feature"
4. اختر: Public (اختياري حسب الرغبة)
5. اضغط: Create repository

### 2️⃣ إضافة Remote GitHub:

بعد إنشاء المستودع على GitHub، قم بتشغيل الأوامر التالية:

```bash
cd "c:\Users\Alh16\Desktop\تمام المغربي"

# استبدل USERNAME و REPO_NAME بالقيم الصحيحة
git remote add origin https://github.com/USERNAME/REPO_NAME.git

# تغيير اسم الفرع (إذا لزم الأمر)
git branch -M main

# رفع المشروع
git push -u origin main
```

### 3️⃣ مثال عملي:

```bash
# إذا كان اسم حسابك "alh16" واسم المستودع "tailam-restaurant"
git remote add origin https://github.com/alh16/tailam-restaurant.git
git branch -M main
git push -u origin main
```

---

## 🔐 استخدام Personal Access Token (الموصى به):

بدلاً من كلمة المرور، استخدم Personal Access Token:

### الخطوة 1: إنشاء Token

1. اذهب إلى: https://github.com/settings/tokens
2. اضغط: Generate new token
3. اختر: `repo` (full control)
4. انسخ الـ Token

### الخطوة 2: استخدام الـ Token

```bash
git remote set-url origin https://YOUR_USERNAME:YOUR_TOKEN@github.com/YOUR_USERNAME/REPO_NAME.git
git push -u origin main
```

---

## 📝 ملفات مهمة في المشروع:

```
تمام المغربي/
├── README.md                    # دليل المشروع الرئيسي
├── INSTALL_GUIDE.md            # دليل التثبيت
├── AUTO_PRINT_FEATURE.md       # ميزة الطباعة التلقائية
├── .gitignore                  # ملف الاستثناءات
├── setup.bat                   # ملف التثبيت
├── run.bat                     # ملف التشغيل
└── win-unpacked/resources/app/ # ملفات التطبيق
    ├── app.py
    ├── routes.py
    ├── models.py
    ├── invoice_printer.py
    └── requirements.txt
```

---

## 🔄 تحديثات المستقبل:

بعد الرفع الأول، لتحديث المشروع:

```bash
# إضافة التعديلات الجديدة
git add .

# إنشاء commit جديد
git commit -m "وصف التعديلات"

# رفع التعديلات
git push origin main
```

---

## 📊 معلومات المستودع الحالي:

```
Repository Type: Git
Branch: main (أو master)
Remote Status: Not yet connected
Files Tracked: 91 files
Initial Commit: ✓ Completed
```

---

## ✨ نصائح:

1. **استخدم .gitignore:** يمنع رفع الملفات غير الضرورية
2. **Commits واضحة:** استخدم رسائل commit وصفية
3. **README مفصل:** أضف تعليمات الاستخدام
4. **LICENSE:** أضف ملف LICENSE للمشروع
5. **Issues و PRs:** استخدم Features من GitHub للتتبع

---

## 🔗 روابط مفيدة:

- GitHub: https://github.com
- GitHub Docs: https://docs.github.com
- Personal Access Token: https://github.com/settings/tokens
- Create New Repo: https://github.com/new

---

## ❓ الأسئلة الشائعة:

**س: ما الفرق بين Public و Private؟**
ج: Public يسمح لأي شخص برؤية الكود، Private خاص بك فقط.

**س: هل يمكن تغيير Privacy لاحقاً؟**
ج: نعم، من إعدادات المستودع.

**س: كم عدد Repositories المجاني؟**
ج: غير محدود في GitHub.

---

**الحالة:** المستودع محلي جاهز للرفع ✅

