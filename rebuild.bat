@echo off
echo ========================================
echo Flutter Clean Build Script
echo ========================================
echo.

echo [1/5] Flutter clean...
flutter clean

echo.
echo [2/5] Getting dependencies...
flutter pub get

echo.
echo [3/5] Cleaning Android build...
cd android
call gradlew.bat clean
cd ..

echo.
echo [4/5] Building app...
flutter build apk

echo.
echo ========================================
echo Build completed!
echo ========================================
pause
