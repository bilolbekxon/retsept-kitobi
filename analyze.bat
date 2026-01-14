@echo off
cls
echo ========================================
echo Flutter Analyze va Pub Get
echo ========================================
echo.

cd C:\Users\bilol\OneDrive\Desktop\apk

echo 1. Flutter pub get...
call C:\src\flutter\bin\flutter.bat pub get
echo.

echo 2. Flutter analyze...
call C:\src\flutter\bin\flutter.bat analyze
echo.

echo Tayyor!
pause
