@echo off
echo ====================================
echo APP ICON RESIZER - 512x512
echo ====================================
echo.

echo Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo Python topilmadi!
    echo.
    echo Python o'rnatilmaganmi yoki PATH'ga qo'shilmaganmi?
    echo.
    pause
    exit /b 1
)

echo Python topildi!
echo.

echo Checking Pillow library...
pip show Pillow >nul 2>&1
if errorlevel 1 (
    echo Pillow kutubxonasi topilmadi. O'rnatilmoqda...
    pip install Pillow
    if errorlevel 1 (
        echo Pillow o'rnatilmadi!
        pause
        exit /b 1
    )
)

echo Pillow tayyor!
echo.

echo Rasmni 512x512 ga o'zgartirish boshlandi...
python resize_icon.py

echo.
echo ====================================
echo TUGADI!
echo ====================================
echo.
echo Yangi icon joylashtirildi: assets\app-icon.png
echo Backup: assets\app-icon-backup.png
echo.
pause
