@echo off
echo ====================================
echo QUICK TEST - Tezkor test
echo ====================================
echo.

echo [1/2] Packages yangilanmoqda...
call flutter pub get

echo.
echo [2/2] Chrome'da ishga tushirish...
call flutter run -d chrome --web-port=61606

pause
