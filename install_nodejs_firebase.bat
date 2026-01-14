@echo off
cls
echo ========================================
echo Node.js va Firebase CLI o'rnatish
echo ========================================
echo.

echo Node.js yuklab olinmoqda...
echo.

REM Node.js LTS ni yuklab olish (Windows 64-bit)
powershell -Command "& {Invoke-WebRequest -Uri 'https://nodejs.org/dist/v20.11.0/node-v20.11.0-x64.msi' -OutFile '%TEMP%\nodejs.msi'}"

if exist "%TEMP%\nodejs.msi" (
    echo Node.js o'rnatilmoqda...
    echo Bu 2-3 daqiqa davom etishi mumkin...
    echo.
    
    REM Node.js o'rnatish
    msiexec /i "%TEMP%\nodejs.msi" /qn /norestart
    
    echo Node.js o'rnatildi!
    echo.
    
    REM PATH ni yangilash
    set PATH=%PATH%;%ProgramFiles%\nodejs\
    
    echo Node.js versiyasini tekshirish...
    node --version
    npm --version
    echo.
    
    echo Firebase CLI o'rnatilmoqda...
    call npm install -g firebase-tools
    echo.
    
    echo Firebase versiyasini tekshirish...
    call firebase --version
    echo.
    
    echo ========================================
    echo TAYYOR!
    echo ========================================
    echo.
    echo PowerShell'ni yopib qayta oching!
    echo.
    
    REM Temp faylni o'chirish
    del "%TEMP%\nodejs.msi"
) else (
    echo Xatolik: Node.js yuklab olinmadi!
    echo.
    echo Qo'lda o'rnating:
    echo 1. https://nodejs.org ga boring
    echo 2. LTS versiyani yuklab oling
    echo 3. O'rnating
)

pause
