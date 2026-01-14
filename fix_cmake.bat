@echo off
echo ============================================
echo   CMAKE MUAMMOSINI TUZATISH
echo ============================================
echo.

REM CMake faylini tuzatish
set "CMAKE_FILE=build\windows\x64\extracted\firebase_cpp_sdk_windows\CMakeLists.txt"

if exist "%CMAKE_FILE%" (
    echo CMake fayl topildi: %CMAKE_FILE%
    echo.
    echo VERSION 3.1 ni 3.10 ga o'zgartirish...
    
    powershell -Command "(Get-Content '%CMAKE_FILE%') -replace 'cmake_minimum_required\(VERSION 3\.1\)', 'cmake_minimum_required(VERSION 3.10)' | Set-Content '%CMAKE_FILE%'"
    
    echo.
    echo ✓ TAYYOR! CMake fayl tuzatildi.
    echo.
    echo Endi quyidagini bajaring:
    echo    flutter run -d windows
) else (
    echo.
    echo ! XATO: CMake fayl topilmadi!
    echo.
    echo Iltimos avval quyidagini bajaring:
    echo    flutter build windows --debug
    echo.
    echo Keyin yana bu scriptni ishga tushiring.
)

echo.
pause
