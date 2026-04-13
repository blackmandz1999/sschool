# 🔧 استكشاف الأخطاء وإصلاح المشاكل

## ⚡ استكشاف سريع

### المشكلة: "Cannot GET /api/apprentices"
```
🔍 السبب المحتمل:
   ❌ Backend غير مشغل
   ❌ المنفذ 5000 مشغول
   ❌ خطأ في كود الخادم

✅ الحل:
1. تحقق من taksbar: هل Backend يعمل؟
2. افتح: http://localhost:5000
   يجب أن ترى رسالة ترحيب
3. إذا لم تظهر:
   - أغلق Backend
   - أعد تشغيله: npm start
4. إذا لا تزال المشكلة:
   - افحص console للأخطاء
   - تأكد من npm install
```

---

### المشكلة: "Cannot find module 'express'"
```
🔍 السبب:
   لم تثبت الـ dependencies

✅ الحل:
cd backend
npm install
npm start
```

---

### المشكلة: "EADDRINUSE: address already in use :::5000"
```
🔍 السبب:
   المنفذ 5000 مستخدم بالفعل

✅ الحل (Windows):
netstat -ano | findstr :5000
taskkill /PID <PID> /F

✅ الحل (Mac/Linux):
lsof -i :5000
kill -9 <PID>

أو غيّر المنفذ في server.js:
const PORT = 3000; // بدل 5000
```

---

### المشكلة: "Failed to fetch" في Frontend
```
🔍 السبب الأكثر شيوعاً:
   ❌ Backend معطل
   ❌ CORS مفعل غير صحيح
   ❌ المسار API خاطئ

✅ الحل:
1. اختبر Backend بنفسك:
   curl http://localhost:5000/api/apprentices

2. تحقق من console (F12):
   هل تظهر رسالة CORS؟

3. تأكد من المسار:
   Frontend: http://localhost:5000/api
   Backend: localhost:5000 ✅
```

---

### المشكلة: "Login buttons don't work"
```
🔍 تحقق:
1. Backend يعمل؟
   curl -X POST http://localhost:5000/api/login \
   -H "Content-Type: application/json" \
   -d '{"username":"admin","password":"admin123"}'

2. بيانات صحيحة؟
   username: admin
   password: admin123

3. Console يظهر أخطاء؟
   F12 → Console tab
```

---

### المشكلة: Styling غير صحيح / Colors مثل مشوشة
```
🔍 السبب:
   Cache قديم

✅ الحل:
1. Ctrl + Shift + Delete (مسح Cache)
2. كليك يمين → Empty Cache and Hard Refresh
3. أو: npm run build ثم preview
```

---

### المشكلة: Dark Mode لا يعمل
```
🔍 السبب:
   Browser cache أو JavaScript error

✅ الحل:
1. مسح localStorage:
   localStorage.clear()
   location.reload()

2. إعادة تشغيل التطبيق:
   npm run dev

3. اختبار يدوي:
   console.log(useAppStore.getState().theme)
```

---

## 🔍 أدوات التصحيح

### اختبار API مباشرة:

```bash
# اختبار تسجيل الدخول:
curl -X POST http://localhost:5000/api/login \
  -H "Content-Type: application/json" \
  -d "{\"username\":\"admin\",\"password\":\"admin123\"}"

# اختبار الحصول على المتربصين:
curl http://localhost:5000/api/apprentices

# اختبار تسجيل الحضور:
curl -X POST http://localhost:5000/api/attendance \
  -H "Content-Type: application/json" \
  -d "{\"apprenticeId\":\"A001\",\"date\":\"2026-04-13\",\"status\":\"حاضر\"}"

# اختبار الإحصائيات:
curl http://localhost:5000/api/statistics
```

---

### استخدام Browser DevTools:

```javascript
// في Console (F12):

// 1. اختبر API:
fetch('http://localhost:5000/api/apprentices')
  .then(r => r.json())
  .then(d => console.log(d))

// 2. ادقق في الحالة:
import useAppStore from './store/appStore'
console.log(useAppStore.getState())

// 3. فعّل اللوقنج:
localStorage.setItem('debug', 'true')
```

---

## 🆘 الأخطاء الشائعة والحلول

| الخطأ | السبب | الحل |
|------|------|------|
| `TypeError: Cannot read property 'map'` | بيانات undefined | تحقق من API response |
| `ReferenceError: X is not defined` | متغير غير معرّف | استيراد صحيح import |
| `Cannot GET /` | لا توجد صفحة | استخدم routing صحيح |
| `CORS error` | Backend CORS معطل | تحقق من server.js |
| `Module not found` | path غير صحيح | تحقق من المسار |

---

## 📝 نموذج تقرير الخطأ

إذا عجزت عن الحل، أرسل التالي:

```
1. ما هو الخطأ؟
   [اكتب رسالة الخطأ بالكامل]

2. متى يحدث؟
   [عند الضغط على زر X / عند فتح الصفحة / إلخ]

3. ماذا فعلت؟
   [الخطوات التي أدت للمشكلة]

4. ماذا حاولت؟
   [الحلول التي جربتها]

5. الإخراج:
   [نسخ/لصق الخطأ من F12]
```

---

## 🧪 Debugging Checklist

- [ ] Backend يعمل على 5000؟
- [ ] Frontend يعمل على 5173؟
- [ ] npm packages مثبتة؟
- [ ] Browser console خالي من أخطاء؟
- [ ] Network tab يظهر طلبات API؟
- [ ] Response status 200/201؟
- [ ] Data موجودة في Response?

---

## 🔐 المشاكل الأمنية

### خطأ: "Not authorized"
```
سبب: Token غير صحيح أو منتهي

الحل:
1. محو localStorage:
   localStorage.clear()
   
2. سجّل دخول مجدداً

3. تأكد من Token في API call:
   Authorization: Bearer <token>
```

---

## 💾 مشاكل البيانات

### البيانات لا تُحفظ:
```
تحقق:
1. هل db.json موجود؟
   backend/data/db.json ✅

2. هل لديك صلاحيات كتابة؟
   chmod 644 db.json

3. هل JSON صحيح الصيغة؟
   استخدم JSON validator online
```

---

## 📊 مشاكل الأداء

### التطبيق بطيء:

```javascript
// قيس الأداء:
console.time('fetch');
const data = await getApprentices();
console.timeEnd('fetch');

// النتيجة يجب أن تكون < 1000ms
```

### الحل:
1. تقليل البيانات
2. إضافة Caching
3. تجميع الطلبات
4. استخدام Pagination

---

## 🔄 اختبار الـ Components

```javascript
// في المتصفح console:
import { render } from '@testing-library/react';
import MyComponent from './MyComponent';

const { container } = render(<MyComponent />);
console.log(container.innerHTML);
```

---

## 🎯 خطوات تصحيح منهجية

### المستوى 1 - تحقق الأساسيات:
1. هل التطبيق بدأ التشغيل؟
2. هل الأخطاء في console واضحة؟
3. هل يمكنك رؤية الصفحة؟

### المستوى 2 - اختبر المكونات:
1. اختبر API مباشرة (curl)
2. اختبر الاتصال بالـ Backend
3. اختبر المكون بعزل

### المستوى 3 - تتبع المشكلة:
1. أضف console.log في كل خطوة
2. استخدم Debugger (F12)
3. قارن مع الكود الصحيح

### المستوى 4 - إعادة بناء:
1. احذف node_modules
2. npm install
3. إعادة تشغيل

---

## 📱 اختبار على الموبايل

```bash
# الحصول على IP محلي:
ipconfig getifaddr en0  # Mac
hostname -I             # Linux
ipconfig                # Windows

# ثم افتح في الموبايل:
http://YOUR_IP:5173
```

---

## 🚀 Performance Profiling

```javascript
// في DevTools:
1. اضغط F12
2. انتقل إلى Performance tab
3. اضغط Record
4. قم بالعملية
5. اضغط Stop
6. ادرس النتائج
```

---

## 📞 خطوات الاتصال بالدعم

إذا عجزت عن الحل:

1. **اقرأ هذا الملف مجدداً** 🔍
2. **ابحث عن المشكلة على Stack Overflow** 🌐
3. **تحقق من GitHub Issues في مشاريع مشابهة** 📚
4. **اسأل في مجتمعات البرمجة** 👥
5. **استشر مطوراً آخر** 👨‍💻

---

## 🎓 نصائح احترافية للتصحيح

### 1. Rubber Duck Debugging:
اشرح الكود بصوت عالي لدمية!
غالباً عند الشرح ستجد الخطأ.

### 2. Git Diff:
```bash
git diff
```
قارن التغييرات الأخيرة

### 3. Version Control:
```bash
git log
git checkout <previous-hash>
```
عود لنسخة سابقة تعمل

### 4. Logging Everywhere:
```javascript
console.log('Step 1:', data);
console.log('Step 2:', data);
```

---

## 🎯 الخلاصة

**اتبع هذا الترتيب:**

1. ✅ اقرأ الخطأ بعناية
2. ✅ ابحث في هذا الملف
3. ✅ اختبر المشكلة في عزال
4. ✅ راجع الكود ذو الصلة
5. ✅ أعد التشغيل
6. ✅ اطلب المساعدة

---

**تذكر: غالبية الأخطاء بسيطة ويمكن حلها بسهولة! 💪**

---

**آخر تحديث: 13 أبريل 2026**
