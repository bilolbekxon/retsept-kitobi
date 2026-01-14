@echo off
echo ====================================
echo CONNECTIVITY FIX - Tuzatish boshlandi
echo ====================================
echo.

echo [1/5] Flutter clean...
call flutter clean

echo.
echo [2/5] Packages yuklanmoqda...
call flutter pub get

echo.
echo [3/5] Build cache tozalanmoqda...
rmdir /s /q build 2>nul

echo.
echo [4/5] Kod generatsiya qilinmoqda...
call flutter pub run build_runner build --delete-conflicting-outputs

echo.
echo [5/5] Ilovani ishga tushirish...
call flutter run -d chrome --web-port=61606

echo.
echo ====================================
echo TAYYOR! Ilova ishga tushdi
echo ====================================
pause
