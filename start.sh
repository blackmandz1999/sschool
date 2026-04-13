#!/bin/bash
# سكريبت خاص بـ macOS/Linux للتشغيل السريع

echo "🎓 نظام الهوية الذكية - نص التشغيل"
echo "=================================="

# فحص Node.js
if ! command -v node &> /dev/null
then
    echo "❌ Node.js غير مثبت"
    exit 1
fi

echo "✅ Node.js مثبت"

# إنشاء نافذة terminal للـ Backend
echo "🚀 تشغيل Backend..."
cd backend
npm install
npm start &

# انتظار قليل
sleep 3

# تشغيل Frontend
cd ../frontend
echo "🚀 تشغيل Frontend..."
npm install
npm run dev

echo "✅ التطبيق يعمل على http://localhost:5173"
