@echo off
setlocal EnableDelayedExpansion

echo ============================================
echo   WINDOWS BUILD - AUTO FIX CMAKE
echo ============================================
echo.

REM Step 1: Build qilish (CMake faylini yaratish uchun)
echo [1/4] Build jarayonini boshlash (CMake fayllarini yaratish)...
flutter build windows --debug 2>nul
timeout /t 3 /nobreak >nul

REM Step 2: CMake faylini tekshirish va tuzatish
echo [2/4] CMake faylini tuzatish...
set "CMAKE_FILE=build\windows\x64\extracted\firebase_cpp_sdk_windows\CMakeLists.txt"

if exist "%CMAKE_FILE%" (
    echo    ✓ CMake fayl topildi
    
    REM VERSION 3.1 ni 3.10 ga o'zgartirish
    powershell -Command "(Get-Content '%CMAKE_FILE%') -replace 'cmake_minimum_required\(VERSION 3\.1\)', 'cmake_minimum_required(VERSION 3.10)' | Set-Content '%CMAKE_FILE%'"
    
    echo    ✓ CMake versiyasi yangilandi (3.1 → 3.10)
) else (
    echo    ! CMake fayl topilmadi
    echo      Build davom etadi...
)

REM Step 3: To'liq build
echo.
echo [3/4] Windows uchun to'liq build...
flutter build windows --debug

if !errorlevel! neq 0 (
    echo.
    echo ============================================
    echo   BUILD XATOSI!
    echo ============================================
    pause
    exit /b 1
)

REM Step 4: Ishga tushirish
echo.
echo [4/4] Ilova ishga tushirilmoqda...
echo.
flutter run -d windows

echo.
echo ============================================
echo   TAYYOR!
echo ============================================
pause
