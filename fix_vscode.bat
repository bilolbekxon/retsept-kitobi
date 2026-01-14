@echo off
echo ========================================
echo VS Code Flutter sozlamalari yangilanmoqda
echo ========================================
echo.

echo [1/4] VS Code'ni yoping (agar ochiq bo'lsa)...
timeout /t 3

echo.
echo [2/4] Flutter clean...
flutter clean

echo.
echo [3/4] Dependencies yangilanmoqda...
flutter pub get

echo.
echo [4/4] VS Code'ni qayta oching va F5 bosing!
echo.
echo ========================================
echo Sozlamalar yangilandi!
echo ========================================
echo.
echo ESLATMA:
echo 1. VS Code'ni qayta oching
echo 2. Debug Console'ni tanlang (pastda)
echo 3. F5 bosib debugging boshlang
echo 4. Test Results endi ko'rinmasligi kerak!
echo.
pause
