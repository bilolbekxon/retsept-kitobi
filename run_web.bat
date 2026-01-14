@echo off
cls
echo ========================================
echo Flutter Web Ishga Tushirish (Barqaror)
echo ========================================
echo.

REM Chrome jarayonlarini tozalash
taskkill /F /IM chrome.exe 2>nul
timeout /t 1 /nobreak >nul

REM Eski build fayllarini o'chirish
if exist "build\web" rmdir /s /q "build\web"
if exist ".dart_tool\chrome-device" rmdir /s /q ".dart_tool\chrome-device"

echo Loyihani ishga tushirish...
echo.
echo MUHIM: Hot reload ishlamasa:
echo - Terminal'da 'R' bosing (Hot Restart)
echo - Yoki Ctrl+C bosib, qayta ishga tushiring
echo.

REM Chrome'da ishga tushirish (oddiy rejim)
C:\src\flutter\bin\flutter.bat run -d chrome --dart-define=Dart2jsOptimization=O0

pause
