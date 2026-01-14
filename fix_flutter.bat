@echo off
echo Flutter'ni tiklash boshlandi...
echo.

echo 1. Cache'ni tozalash...
rmdir /s /q "C:\src\flutter\bin\cache" 2>nul
echo Cache o'chirildi!
echo.

echo 2. Flutter doctor ishga tushirilmoqda...
flutter doctor
echo.

echo 3. Flutter pub get...
cd /d "%~dp0"
flutter pub get
echo.

echo Tayyor! Endi flutter run yozing.
pause
