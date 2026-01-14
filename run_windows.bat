@echo off
setlocal EnableDelayedExpansion

echo.
echo ================================================
echo   WINDOWS BUILD - AVTOMATIK TUZATISH
echo ================================================
echo.

REM Agar build papkasi bo'lmasa, yaratamiz
if not exist "build\windows\x64\extracted\firebase_cpp_sdk_windows" (
    echo [Qadam 1/3] Build papkasini yaratish...
    flutter build windows --debug >nul 2>&1
    timeout /t 3 /nobreak >nul
)

REM CMake faylini tuzatamiz
echo [Qadam 2/3] CMake faylini tuzatish...
set "CMAKE_FILE=build\windows\x64\extracted\firebase_cpp_sdk_windows\CMakeLists.txt"

if exist "!CMAKE_FILE!" (
    powershell -Command "(Get-Content '!CMAKE_FILE!') -replace 'cmake_minimum_required\(VERSION 3\.1\)', 'cmake_minimum_required(VERSION 3.10)' | Set-Content '!CMAKE_FILE!'"
    echo    ^> CMake versiyasi yangilandi ✓
) else (
    echo    ^> CMake fayl topilmadi, yangi build...
    flutter build windows --debug >nul 2>&1
    timeout /t 3 /nobreak >nul
    if exist "!CMAKE_FILE!" (
        powershell -Command "(Get-Content '!CMAKE_FILE!') -replace 'cmake_minimum_required\(VERSION 3\.1\)', 'cmake_minimum_required(VERSION 3.10)' | Set-Content '!CMAKE_FILE!'"
        echo    ^> CMake versiyasi yangilandi ✓
    )
)

REM Ishga tushirish
echo.
echo [Qadam 3/3] Ishga tushirish...
echo.
flutter run -d windows

if !errorlevel! neq 0 (
    echo.
    echo ================================================
    echo   XATO YUZAGA KELDI!
    echo ================================================
    echo.
    pause
    exit /b 1
)

echo.
echo ================================================
echo   MUVAFFAQIYATLI! ✓
echo ================================================
pause
