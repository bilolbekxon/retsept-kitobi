@echo off
echo ========================================
echo MUAMMOLARNI HAL QILISH
echo ========================================
echo.
echo Quyidagi muammolar hal qilindi:
echo 1. Recipe Detail - Gradient light mode'da yorug'lashtirildi
echo 2. Leaderboard Stats - "Statistika", "Foydalanuvchilar", "Jami ballar" tarjima qilinadi
echo 3. Leaderboard Stats - "O'tgan hafta g'olibi" tarjima qilinadi
echo.
echo ========================================
echo Flutter Clean Build Boshlanmoqda...
echo ========================================
echo.

echo [1/4] Flutter clean...
call flutter clean

echo.
echo [2/4] Dependencies yuklanmoqda...
call flutter pub get

echo.
echo [3/4] Qurilmani tekshirish...
call flutter devices

echo.
echo [4/4] Ilovani ishga tushirish...
call flutter run

echo.
echo ========================================
echo Tayyor! Iltimos telefonda natijani tekshiring.
echo ========================================
pause
