# نظام الهوية الذكية - دليل المطور

## 📖 مقدمة

هذا المشروع عبارة عن تطبيق ويب متكامل (Full Stack) مبني باستخدام:
- **Frontend**: React 18 + Vite + TailwindCSS + Recharts
- **Backend**: Node.js + Express.js
- **Database**: JSON (بسيط وسهل الاستخدام)

---

## 🏗️ معمارية المشروع

### Frontend Architecture

```
Frontend/
├── src/
│   ├── components/          # مكونات قابلة لإعادة الاستخدام
│   │   ├── Navbar.jsx       # شريط التنقل العلوي
│   │   ├── StatCard.jsx     # بطاقات الإحصائيات
│   │   ├── ApprenticeCard.jsx # بطاقة المتربص
│   │   ├── LoadingSpinner.jsx # مؤشر التحميل
│   │   └── ProtectedRoute.jsx # حماية المسارات
│   │
│   ├── pages/               # صفحات التطبيق
│   │   ├── HomePage.jsx     # الصفحة الرئيسية
│   │   ├── LoginPage.jsx    # صفحة تسجيل الدخول
│   │   ├── DashboardPage.jsx # لوحة التحكم
│   │   ├── QRScannerPage.jsx # مسح QR
│   │   ├── ApprenticesPage.jsx # قائمة المتربصين
│   │   ├── ApprenticeProfilePage.jsx # ملف المتربص
│   │   └── StatisticsPage.jsx # الإحصائيات
│   │
│   ├── services/            # خدمات API
│   │   └── api.js           # استدعاءات API
│   │
│   ├── store/               # إدارة الحالة (Zustand)
│   │   ├── authStore.js     # حالة المستخدم
│   │   └── appStore.js      # حالة التطبيق
│   │
│   ├── utils/               # دوال مساعدة
│   │   └── helpers.js       # دوال عامة
│   │
│   ├── App.jsx              # المكون الرئيسي
│   ├── main.jsx             # نقطة الدخول
│   └── index.css            # أنماط عامة
│
└── vite.config.js           # إعدادات Vite
```

### Backend Architecture

```
Backend/
├── server.js                # الخادم الرئيسي
├── data/
│   └── db.json              # قاعدة البيانات
└── package.json
```

---

## 🔄 سير العمل (Workflow)

### التسجيل الخاص بالحضور:

```
1. مسح QR Code
   ↓
2. البحث عن المتربص في قاعدة البيانات
   ↓
3. عرض بيانات المتربص
   ↓
4. تسجيل الحضور/الغياب
   ↓
5. تحديث البيانات وإعادة حساب الحالة
   ↓
6. تحديث واجهة المستخدم بالنتيجة
```

### نظام الحالة الذكية:

```
قراءة البيانات:
- عدد الغيابات (absence)
- درجة الأداء (performance)

معالجة:
- حساب حالة المتربص بناءً على المعايير
- تحديد لون التنبيه

عرض:
- عرض الحالة مع الأيقونة والأسلوب المناسب
```

---

## 📡 API Documentation

### 1. تسجيل الدخول
```
POST /api/login
Content-Type: application/json

{
  "username": "admin",
  "password": "admin123"
}

Response:
{
  "success": true,
  "user": {
    "id": 1,
    "username": "admin",
    "role": "manager",
    "fullName": "محمد علي"
  },
  "token": "fake-jwt-token-1"
}
```

### 2. الحصول على قائمة المتربصين
```
GET /api/apprentices

Response:
{
  "success": true,
  "count": 6,
  "data": [
    {
      "id": "A001",
      "fullName": "أحمد محمد",
      "specialty": "كهرباء",
      ...
      "statusInfo": {
        "status": "🟢 جيد",
        "statusColor": "green",
        ...
      }
    }
  ]
}
```

### 3. تسجيل الحضور
```
POST /api/attendance
Content-Type: application/json

{
  "apprenticeId": "A001",
  "date": "2026-04-13",
  "status": "حاضر",
  "notes": ""
}

Response:
{
  "success": true,
  "message": "تم تسجيل الحضور بنجاح",
  "data": {
    "apprenticeId": "A001",
    "date": "2026-04-13",
    "status": "حاضر",
    "newAbsenceCount": 3
  }
}
```

### 4. الحصول على الإحصائيات
```
GET /api/statistics

Response:
{
  "success": true,
  "data": {
    "totalApprentices": 6,
    "totalAbsentDays": 24,
    "averagePerformance": 85,
    "specialtyStats": [...],
    "successRate": 83,
    "warningRate": 17,
    "dangerRate": 0,
    "statusCount": {
      "good": 5,
      "warning": 1,
      "danger": 0
    }
  }
}
```

---

## 🎯 مبادئ التطوير

### 1. هيكلة المكونات
- كل مكون يجب أن يكون صغيراً وقابلاً لإعادة الاستخدام
- استخدام Props بشكل صحيح
- تجنب الحالات المعقدة في المكونات

### 2. إدارة الحالة
- استخدام Zustand للحالة العامة
- محاولة إبقاء الحالة المحلية في المكونات عند الإمكان

### 3. استدعاءات API
- استخدام async/await
- معالجة الأخطاء بشكل صحيح
- إظهار رسائل خطأ واضحة للمستخدم

### 4. التصميم
- استخدام TailwindCSS للأنماط
- الالتزام بلوحة الألوان
- ضمان التوافق مع Dark Mode

### 5. التعليقات والتوثيق
- إضافة تعليقات للأكواد المعقدة
- كتابة JSDoc للدوال المهمة
- توثيق الـ Props للمكونات

---

## 🧪 الاختبار

### اختبار API في Postman أو cURL:

```bash
# تسجيل الدخول
curl -X POST http://localhost:5000/api/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}'

# الحصول على المتربصين
curl http://localhost:5000/api/apprentices

# تسجيل حضور
curl -X POST http://localhost:5000/api/attendance \
  -H "Content-Type: application/json" \
  -d '{"apprenticeId":"A001","date":"2026-04-13","status":"حاضر"}'
```

---

## 🚀 نصائح التطوير

### الأداء:
- استخدام React.memo للمكونات الثقيلة
- تجنب re-renders غير الضرورية
- استخدام useMemo و useCallback عند الحاجة

### الأمان:
- التحقق من البيانات المدخلة
- عدم تخزين كلمات المرور في localStorage
- استخدام HTTPS في الإنتاج

### التوسع:
- استخدام environment variables
- فصل concerns بشكل واضح
- كتابة كود قابل لإعادة الاستخدام

---

## 📦 المكتبات المستخدمة

### Frontend:
- **react**: مكتبة واجهة المستخدم
- **react-router-dom**: التوجيه
- **zustand**: إدارة الحالة
- **recharts**: رسوم بيانية
- **axios**: طلبات HTTP
- **tailwindcss**: أنماط CSS

### Backend:
- **express**: إطار عمل ويب
- **cors**: السماح بالطلبات من مصادر مختلفة
- **dotenv**: متغيرات البيئة

---

## 🔒 الأمان

### في الإنتاج، يجب:

1. استخدام قاعدة بيانات حقيقية
2. تنفيذ JWT مناسب
3. التحقق من صحة جميع البيانات
4. استخدام HTTPS
5. إضافة حدود على الطلبات (Rate Limiting)
6. تسجيل جميع الأنشطة (Logging)

---

## 📝 ملاحظات ختامية

- هذا المشروع مصمم كنقطة انطلاق
- يمكن توسيعه بميزات إضافية
- الكود منظم ويسهل الصيانة والتطوير

**لمزيد من الدعم والتطوير، استشر فريق الدعم التقني.**

---

**آخر تحديث: 13 أبريل 2026**
