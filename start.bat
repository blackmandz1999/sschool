@echo off
REM سكريبت خاص بـ Windows للتشغيل السريع

echo.
echo 🎓 نظام الهوية الذكية - نص التشغيل
echo ===================================
echo.

REM فحص Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.js غير مثبت
    exit /b 1
)

echo ✅ Node.js مثبت
echo.

REM تشغيل Backend
echo 🚀 تشغيل Backend على منفذ 5000...
start cmd /k "cd backend && npm install && npm start"

REM انتظار قليل
timeout /t 3 /nobreak

REM تشغيل Frontend
echo 🚀 تشغيل Frontend على منفذ 5173...
start cmd /k "cd frontend && npm install && npm run dev"

echo.
echo ✅ التطبيق سيعمل على http://localhost:5173
echo.
echo افتح نافذتين من Terminal وستجد:
echo   Backend: http://localhost:5000
echo   Frontend: http://localhost:5173
echo.
echo 💡 اضغط Ctrl+C لإيقاف الخادم
echo.
