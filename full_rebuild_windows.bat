@echo off
echo ============================================
echo    WINDOWS UCHUN TO'LIQ REBUILD
echo ============================================
echo.

echo [1/5] Visual Studio jarayonlarini to'xtatish...
taskkill /F /IM msbuild.exe 2>nul
taskkill /F /IM devenv.exe 2>nul
timeout /t 2 /nobreak >nul

echo [2/5] Build papkasini o'chirish...
if exist build (
    rmdir /s /q build
    echo Build papkasi o'chirildi
) else (
    echo Build papkasi topilmadi
)

echo [3/5] Flutter clean...
call flutter clean
if %errorlevel% neq 0 (
    echo XATO: Flutter clean muvaffaqiyatsiz!
    pause
    exit /b 1
)

echo [4/5] Packages yangilanmoqda...
call flutter pub get
if %errorlevel% neq 0 (
    echo XATO: Pub get muvaffaqiyatsiz!
    pause
    exit /b 1
)

echo [5/5] Windows uchun build va run...
call flutter run -d windows --verbose
if %errorlevel% neq 0 (
    echo.
    echo ============================================
    echo    BUILD MUVAFFAQIYATSIZ!
    echo ============================================
    echo.
    echo Iltimos yuqoridagi xatoni tekshiring.
    pause
    exit /b 1
)

echo.
echo ============================================
echo    BUILD MUVAFFAQIYATLI!
echo ============================================
pause
