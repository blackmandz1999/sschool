# 🚀 مرجع سريع - Quick Reference Guide

## ⚡ البدء السريع في 3 خطوات

### 1️⃣ تثبيت المتطلبات:
```bash
# تحقق من Node.js
node -v

# يجب أن يكون الإصدار 14 أو أحدث
# إذا لم تجد Node.js، حمّله من https://nodejs.org
```

### 2️⃣ تشغيل Backend:
```bash
cd backend
npm install
npm start
# ✅ الخادم على: http://localhost:5000
```

### 3️⃣ تشغيل Frontend (في Terminal جديد):
```bash
cd frontend
npm install
npm run dev
# ✅ التطبيق على: http://localhost:5173
```

---

## 🔑 بيانات الاختبار الفورية

```
Username: admin       | Password: admin123
Username: trainer1    | Password: trainer123
```

---

## 📍 الصفحات الرئيسية

| الرابط | الاسم | الوصف |
|------|-------|--------|
| `/` | الرئيسية | نقطة البداية |
| `/login` | الدخول | تسجيل الدخول |
| `/dashboard` | لوحة التحكم | الإحصائيات الشاملة 📊 |
| `/qr-scanner` | مسح QR | التعرف على المتربصين 📱 |
| `/apprentices` | المتربصين | قائمة شاملة 👥 |
| `/apprentice/:id` | الملف | بيانات المتربص 📋 |
| `/statistics` | الإحصائيات | رسوم بيانية 📈 |

---

## 🎛️ المكونات (Components)

```javascript
// استخدام:
<StatCard 
  title="العنوان" 
  value={100} 
  icon="📊" 
  color="blue"
/>

<ApprenticeCard apprentice={apprenticeData} />

<LoadingSpinner />

<ProtectedRoute>
  <DashboardPage />
</ProtectedRoute>
```

---

## 📡 استدعاءات API الأساسية

```javascript
// استيراد:
import { 
  getApprentices, 
  searchByQRCode,
  recordAttendance,
  getStatistics 
} from '@/services/api';

// الاستخدام:
const data = await getApprentices();
const apprentice = await searchByQRCode('APP-2026-A001');
await recordAttendance('A001', '2026-04-13', 'حاضر');
const stats = await getStatistics();
```

---

## 🎨 الألوان والمظهر

```
🔵 أزرق (Primary):    #3b82f6
🟢 أخضر (Success):   #10b981
🟠 برتقالي (Warning): #f59e0b
🔴 أحمر (Danger):    #ef4444
⚪ رمادي (Neutral):  #6b7280
```

---

## 🔐 إدارة الحالة

```javascript
// المصادقة:
const { user, logout } = useAuthStore();

// التطبيق:
const { theme, setTheme } = useAppStore();

// التبديل:
setTheme('dark'); // أو 'light'
```

---

## 🛠️ أدوات مفيدة

```javascript
// دوال مساعدة:
import { 
  formatDateShort,
  determineApprenticeStatus,
  getAttendancePercentage,
  getSuccessRate
} from '@/utils/helpers';

// أمثلة:
const date = formatDateShort('2026-04-13'); // 13/4/2026
const status = determineApprenticeStatus(5, 85); // { status: '🔴 خطر', color: 'red' }
const percentage = getAttendancePercentage(attendanceData); // 85%
```

---

## 📊 الهياكل البيانية الرئيسية

### متربص (Apprentice):
```javascript
{
  id: "A001",
  qrCode: "APP-2026-A001",
  fullName: "أحمد محمد",
  specialty: "كهرباء",
  trainingYear: 2,
  center: "CFPA",
  performance: 85,
  absence: 3,
  status: "جيد",
  email: "email@example.com",
  phone: "+212...",
  image: "https://...",
  attendanceHistory: [
    { date: "2026-04-13", status: "حاضر" }
  ]
}
```

### مستخدم (User):
```javascript
{
  id: 1,
  username: "admin",
  password: "admin123",
  role: "manager", // أو "trainer"
  fullName: "محمد علي",
  center: "CFPA"
}
```

### إحصائيات (Statistics):
```javascript
{
  totalApprentices: 6,
  totalAbsentDays: 24,
  averagePerformance: 85,
  successRate: 83,
  specialtyStats: [{ specialty: "كهرباء", count: 2, avgPerformance: 90 }],
  statusCount: { good: 5, warning: 1, danger: 0 }
}
```

---

## 🔄 دورة الطلب (Request Cycle)

```
المستخدم
   ↓
المكون (Component)
   ↓
Service (API Call)
   ↓
Backend (Express)
   ↓
قاعدة البيانات (JSON)
   ↓
العودة (Response)
   ↓
تحديث State (Store)
   ↓
إعادة رندر المكون
   ↓
عرض البيانات للمستخدم
```

---

## 🎯 نظام التقييم الذكي

```
INPUT:
  absence = عدد الغيابات
  performance = درجة الأداء (0-100)

LOGIC:
  if (absence > 5) {
    status = "🔴 خطر"
  } else if (performance < 70 && absence > 3) {
    status = "🟠 مهدد بالفشل"
  } else if (absence > 3 || performance < 70) {
    status = "🟠 تحذير"
  } else {
    status = "🟢 جيد"
  }

OUTPUT:
  status + statusColor + riskLevel
```

---

## 🚨 رسائل الخطأ الشائعة

| الخطأ | السبب | الحل |
|------|------|-----|
| Connection refused | Backend معطل | شغّل Backend |
| 404 Not Found | API غير موجود | تحقق من المسار |
| 401 Unauthorized | لم تسجل دخول | سجّل دخول أولاً |
| 422 Invalid Input | بيانات خاطئة | تحقق من البيانات |

---

## 💾 ملفات مهمة للتعديل

### عند الإضافة:
```
frontend/src/pages/     ← صفحة جديدة
frontend/src/components/ ← مكون جديد
backend/server.js        ← API جديد
backend/data/db.json     ← بيانات جديدة
```

### للتخصيص:
```
frontend/src/index.css       ← الأنماط
backend/data/db.json          ← البيانات التجريبية
tailwind.config.js            ← إعدادات التصميم
```

---

## 🔄 دورة الحياة الشائعة

### عند تحميل الصفحة:
```
1. التحقق من المصادقة
2. تحميل البيانات من API
3. عرض مؤشر التحميل
4. حفظ البيانات في State
5. إعادة رندر
6. إخفاء مؤشر التحميل
```

### عند تسجيل الحضور:
```
1. اختيار الحالة (حاضر/غائب)
2. إرسال الطلب للـ API
3. تحديث الـ UI
4. إعادة حساب الحالة
5. عرض رسالة النجاح
6. تحديث السجل
```

---

## 📱 الأجهزة المدعومة

```
✅ Desktop/Laptop (1200px+)
✅ Tablet (768px - 1200px)
✅ Mobile (< 768px)

الاختبار:
- Chrome DevTools → F12
- اختر Responsive Design
```

---

## 🌙 تفعيل الوضع الليلي

```javascript
// في أي مكان:
const { setTheme } = useAppStore();

// تبديل:
<button onClick={() => setTheme('dark')}>
  الوضع الليلي
</button>
```

---

## 📦 ملفات التكوين المهمة

| الملف | الغرض | الموقع |
|-----|-------|--------|
| package.json | المتطلبات والأوامر | root |
| vite.config.js | إعدادات Vite | frontend |
| server.js | الخادم الرئيسي | backend |
| db.json | قاعدة البيانات | backend/data |
| tailwind.config.js | إعدادات التصميم | frontend |

---

## 🎓 أمثلة كود سريعة

### إضافة مكون جديد:
```javascript
// src/components/MyComponent.jsx
export default function MyComponent() {
  return <div>محتوى</div>;
}

// استخدام:
import MyComponent from '../components/MyComponent';
<MyComponent />
```

### إضافة صفحة جديدة:
```javascript
// src/pages/MyPage.jsx
import { useEffect } from 'react';
import { getApprentices } from '../services/api';

export default function MyPage() {
  const [data, setData] = useEffect(null);
  
  useEffect(() => {
    const load = async () => {
      const result = await getApprentices();
      setData(result.data);
    };
    load();
  }, []);
  
  return <div>{/* محتوى */}</div>;
}

// في App.jsx:
<Route path="/my-page" element={<MyPage />} />
```

### إضافة API جديد:
```javascript
// backend/server.js
app.get('/api/new-endpoint', (req, res) => {
  const db = readDatabase();
  // المنطق هنا
  res.json({ success: true, data: result });
});
```

---

## 🎯 Checklist للأنشطة الشائعة

### تثبيت المشروع:
- [ ] Clone أو Download
- [ ] npm install في frontend و backend
- [ ] تشغيل Backend
- [ ] تشغيل Frontend
- [ ] فتح http://localhost:5173

### إضافة متربص جديد:
- [ ] فتح backend/data/db.json
- [ ] نسخ كائن متربص موجود
- [ ] تعديل البيانات
- [ ] حفظ الملف
- [ ] تحديث الصفحة في المتصفح

### إضافة API جديد:
- [ ] كتابة الدالة في backend/server.js
- [ ] اختبارها مع Postman
- [ ] إضافة Service في frontend/src/services/api.js
- [ ] استخدام API في المكون

---

## 🆘 أسرع طريقة للحصول على المساعدة

1. **اقرأ الخطأ بعناية** - يحتوي على معلومات مهمة
2. **ابحث في التوثيق** - في الملفات .md
3. **تحقق من Console** - F12 في المتصفح
4. **اختبر الـ API** - مع Postman
5. **أعد تشغيل** - أحياناً يحل المشكلة

---

## 📊 خريطة الأداء

الملف | الحجم | الوقت
-----|-------|-------
React Bundle | ~40KB | < 1s
API Response | ~2KB | < 100ms
Chart Render | - | < 500ms
Full Page Load | - | ~2s

---

## 🔗 الروابط السريعة

- 🏠 الرئيسية: http://localhost:5173
- 📚 التوثيق: README.md
- 🚀 البدء: QUICK_START.md
- 👨‍💻 المطورين: DEVELOPER_GUIDE.md
- 📈 الطريق: ROADMAP.md

---

## 📝 ملاحظات سريعة

- ✅ المشروع يعمل **بدون إنترنت** (بعد التثبيت)
- ✅ جميع البيانات في **db.json** (سهل التعديل)
- ✅ الكود **موثق بالكامل** (اقرأ التعليقات)
- ✅ **جاهز للإنتاج** (مع بعض التحسينات)

---

**حظاً موفقاً! 🎓**

**آخر تحديث: 13 أبريل 2026**
