@echo off
echo ============================================
echo  WINDOWS UCHUN FLUTTER APP - ADMIN MODE
echo ============================================
echo.
echo Administrator ruxsati talab qilinmoqda...
echo.

REM Check for admin rights
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo OGOHLANTIRISH: Bu script Administrator huquqida ishlamayd!
    echo.
    echo Iltimos quyidagilarni bajaring:
    echo 1. Ushbu faylni RIGHT-CLICK qiling
    echo 2. "Run as administrator" ni tanlang
    echo.
    pause
    exit /b 1
)

echo [1/4] Build papkasini tozalash...
if exist build (
    rmdir /s /q build
    echo ✓ Build papkasi o'chirildi
)

echo [2/4] Flutter clean...
call flutter clean
echo ✓ Flutter clean bajarildi

echo [3/4] Packages yangilanmoqda...
call flutter pub get
echo ✓ Pub get bajarildi

echo [4/4] Windows uchun ishga tushirilmoqda...
call flutter run -d windows --verbose

if %errorlevel% neq 0 (
    echo.
    echo ============================================
    echo  XATO YUZAGA KELDI!
    echo ============================================
    pause
    exit /b 1
)

echo.
echo ============================================
echo  MUVAFFAQIYATLI!
echo ============================================
pause
