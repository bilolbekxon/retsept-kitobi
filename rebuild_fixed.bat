@echo off
setlocal EnableDelayedExpansion

echo ============================================
echo  WINDOWS UCHUN TO'LIQ REBUILD (FIXED)
echo ============================================
echo.

echo [1/5] MSBuild jarayonlarini to'xtatish...
taskkill /F /IM msbuild.exe 2>nul
taskkill /F /IM devenv.exe 2>nul
timeout /t 2 /nobreak >nul
echo ✓ Jarayonlar to'xtatildi

echo.
echo [2/5] Build papkasini o'chirish...
if exist build (
    rmdir /s /q build 2>nul
    if exist build (
        echo ! Build papkasini o'chirishda xato
        echo Iltimos qo'lda o'chiring va qayta urinib ko'ring
        pause
        exit /b 1
    )
    echo ✓ Build papkasi o'chirildi
) else (
    echo ✓ Build papkasi yo'q
)

echo.
echo [3/5] Flutter clean...
call flutter clean
if !errorlevel! neq 0 (
    echo ! Flutter clean xatosi
    pause
    exit /b 1
)
echo ✓ Flutter clean bajarildi

echo.
echo [4/5] Packages ni yangilash...
call flutter pub get
if !errorlevel! neq 0 (
    echo ! Pub get xatosi
    pause
    exit /b 1
)
echo ✓ Pub get bajarildi

echo.
echo [5/5] Windows uchun ishga tushirilmoqda...
echo.
call flutter run -d windows

if !errorlevel! neq 0 (
    echo.
    echo ============================================
    echo  BUILD XATOSI!
    echo ============================================
    echo.
    echo Xato to'liq ma'lumot yuqorida ko'rsatilgan.
    pause
    exit /b 1
)

echo.
echo ============================================
echo  BUILD MUVAFFAQIYATLI! ✓
echo ============================================
pause
