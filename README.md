# 🛡️ حارس - النظام المحاسبي الذكي

نظام يربط الكشف البنكي (PDF/صورة) تلقائيًا مع Odoo باستخدام الذكاء الاصطناعي.

## ✅ الميزات
- OCR تلقائي بالعربية
- اتصال مباشر مع Odoo
- واجهة عربية/إنجليزية
- نظام اشتراكات
- عرض Pull Requests المفتوحة من GitHub

## 🚀 التشغيل

### للمستخدمين (Windows)
تحميل النسخة التنفيذية (.exe) مباشرة:
1. انتقل إلى صفحة [Releases](https://github.com/MoatasimFaroog/haras-ai/releases)
2. حمل ملف `haras-ai-windows.exe`
3. اتبع التعليمات في [دليل التثبيت على Windows](SETUP_WINDOWS.md)

أو استخدم البرنامج النصي للتثبيت التلقائي:
```bash
setup-windows.bat
```

### للمطورين
```bash
npm install
node backend/server.js