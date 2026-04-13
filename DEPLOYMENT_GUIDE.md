# دليل النشر والإنتاج

## 🚀 خطوات الإنتاج (Production Deployment)

### المرحلة 1: الاختبار الشامل

```bash
# اختبار Frontend
cd frontend
npm run build
npm run preview

# اختبار API
curl http://localhost:5000/api/apprentices
```

### المرحلة 2: البناء

#### Frontend Build:
```bash
cd frontend
npm run build
# سيُنشئ مجلد dist/ جاهز للنشر
```

#### Backend Preparation:
```bash
cd backend
npm install --production
# تثبيت المكتبات الضرورية فقط
```

### المرحلة 3: النشر

#### variant 1: Vercel (للـ Frontend)

```bash
# تثبيت Vercel CLI
npm install -g vercel

# النشر
cd frontend
vercel
```

#### Variant 2: Heroku (للـ Backend)

```bash
# تثبيت Heroku CLI
npm install -g heroku

# تسجيل الدخول
heroku login

# إنشاء تطبيق
heroku create smart-identity-system

# النشر
git push heroku main
```

#### Variant 3: DigitalOcean/AWS/Azure

راجع التوثيق الخاص بكل منصة

---

## 🔐 إعدادات الأمان للإنتاج

### 1. Environment Variables

**Backend `.env`:**
```env
NODE_ENV=production
PORT=5000
DB_URL=mongodb://...
JWT_SECRET=your-secret-key
CORS_ORIGIN=https://your-domain.com
```

**Frontend `.env.production`:**
```env
VITE_API_URL=https://api.your-domain.com
```

### 2. CORS Configuration

```javascript
// backend/server.js
const cors = require('cors');

app.use(cors({
  origin: process.env.CORS_ORIGIN,
  credentials: true,
  optionsSuccessStatus: 200
}));
```

### 3. Security Headers

```javascript
const helmet = require('helmet');
app.use(helmet());
```

### 4. Rate Limiting

```javascript
const rateLimit = require('express-rate-limit');

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 100
});

app.use('/api/', limiter);
```

---

## 📊 خطوات الهجرة من JSON إلى MongoDB

### المرحلة 1: إنشاء Database

```javascript
// db.js
const mongoose = require('mongoose');

mongoose.connect(process.env.MONGODB_URI);

const apprenticeSchema = new mongoose.Schema({
  id: String,
  fullName: String,
  specialty: String,
  trainingYear: Number,
  // ... باقي الحقول
});

module.exports = mongoose.model('Apprentice', apprenticeSchema);
```

### المرحلة 2: تحديث APIs

```javascript
// قبل (JSON):
const apprentice = db.apprentices.find(a => a.id === id);

// بعد (MongoDB):
const apprentice = await Apprentice.findOne({ id });
```

---

## 📈 المراقبة والصيانة

### أدوات المراقبة:

1. **Application Performance**: New Relic, DataDog
2. **Error Tracking**: Sentry
3. **Logs**: ELK Stack, Splunk
4. **Database**: MongoDB Atlas, DB Monitoring

### Deployment Checklist:

```
□ جميع التغييرات في Git
□ الإصدار الجديد مرقم
□ التوثيق محدثة
□ Backups مأخوذة
□ Tests نجحت
□ Performance checked
□ Security reviewed
□ Team notified
□ Rollback plan ready
```

---

## 🔄 CI/CD Pipeline

### GitHub Actions Example:

```yaml
# .github/workflows/deploy.yml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    
    steps:
      - uses: actions/checkout@v2
      
      - name: Install dependencies
        run: |
          cd frontend && npm install
          cd ../backend && npm install
      
      - name: Build Frontend
        run: cd frontend && npm run build
      
      - name: Run Tests
        run: npm test
      
      - name: Deploy to Vercel
        run: cd frontend && vercel --prod
      
      - name: Deploy to Heroku
        run: git push heroku main
```

---

## 📝 نموذج Domain Names و SSL

### اختيار Domain:
```
smart-identity.com
smart-id.ma
نظام-الهوية-الذكية.com
```

### SSL Certificate:
```bash
# Let's Encrypt
certbot certonly --standalone -d your-domain.com

# أو عبر خادم الويب:
certbot certonly --webroot -w /var/www/html -d your-domain.com
```

---

## 📧 إعدادات البريد الإلكتروني

### Nodemailer Integration:

```javascript
const nodemailer = require('nodemailer');

const transporter = nodemailer.createTransport({
  service: 'gmail',
  auth: {
    user: process.env.EMAIL_USER,
    pass: process.env.EMAIL_PASS
  }
});

// إرسال تنبيهات
await transporter.sendMail({
  to: apprentice.email,
  subject: 'تحذير: غيابات متكررة',
  html: `
    <h1>تحذير من النظام</h1>
    <p>لديك ${apprentice.absence} غيابات</p>
  `
});
```

---

## 🔔 نظام الإشعارات

### Firebase Cloud Messaging:

```javascript
const admin = require('firebase-admin');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

await admin.messaging().send({
  notification: {
    title: 'تحذير',
    body: 'لديك غيابات متكررة'
  },
  token: userToken
});
```

---

## 📱 تطبيق الموبايل

### React Native Setup:

```bash
npx react-native init SmartIdentity

# أو مع Expo:
npx create-expo-app SmartIdentity
```

### Sharing Code:

```
smart-identity/
├── web/          # React Web
├── mobile/       # React Native
├── backend/      # Node.js API
└── shared/       # Shared Logic
```

---

## 🎯 Performance Optimization

### Frontend:
- Code Splitting
- Image Optimization
- Bundle Analysis
- Caching Strategy

### Backend:
- Database Indexing
- Query Optimization
- Caching (Redis)
- Load Balancing

---

## 📊 Analytics & Metrics

### Google Analytics Integration:

```javascript
// frontend/App.jsx
import { useEffect } from 'react';

useEffect(() => {
  // Initialize GA4
  window.gtag('event', 'page_view', {
    page_path: window.location.pathname,
  });
}, []);
```

---

## 🆘 الكوارث والاسترجاع

### Backup Strategy:

```bash
# يومي:
0 1 * * * /scripts/backup-db.sh

# أسبوعي:
0 2 * * 0 /scripts/backup-full.sh

# الاحتفاظ بـ 30 نسخة
```

### Disaster Recovery Plan:

1. **الكشف**: مراقب البيانات
2. **التقييم**: فريق الأزمات
3. **الكبح**: إيقاف الخدمة
4. **الاسترجاع**: استعادة من Backup
5. **التحليل**: ما الذي حدث؟

---

## 📞 Support & Maintenance

### Service Level Agreement (SLA):

```
Uptime Target:    99.5%
Response Time:    < 2 seconds
Support Hours:    24/7
Critical Bugs:    1 hour
```

### Maintenance Windows:

```
الصيانة المخطط لها:
يوم الأحد: 2:00 AM - 4:00 AM (UTC+1)
المدة: ~2 ساعة
التكرار: شهري
```

---

## 🎓 Training & Documentation

### للمستخدمين:
- User Manual
- Video Tutorials
- FAQ
- Support Tickets

### للفريق:
- Developer Documentation
- Architecture Diagrams
- API Documentation
- Deployment Guide

---

## 📈 Future Roadmap

- Q1: Multi-language Support
- Q2: Mobile App Release
- Q3: AI-powered Analytics
- Q4: Enterprise Features

---

**آخر تحديث: 13 أبريل 2026**

للمزيد من المساعدة، تواصل مع فريق الدعم التقني.
