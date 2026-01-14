@echo off
cls
echo ========================================
echo Flutter Edge'da Ishga Tushirish
echo ========================================
echo.

REM Edge jarayonlarini tozalash
taskkill /F /IM msedge.exe 2>nul
timeout /t 1 /nobreak >nul

REM Eski build fayllarini o'chirish
if exist "build\web" rmdir /s /q "build\web"

echo Loyihani Edge'da ishga tushirish...
echo.

C:\src\flutter\bin\flutter.bat run -d edge

pause
