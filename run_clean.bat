@echo off
echo ========================================
echo Flutter Run Script
echo ========================================
echo.

echo [1/3] Flutter clean...
flutter clean

echo.
echo [2/3] Getting dependencies...
flutter pub get

echo.
echo [3/3] Running app...
flutter run

pause
