@echo off
echo ====================================
echo DEBUG MODE - Test boshlandi
echo ====================================
echo.

echo Cleaning...
call flutter clean

echo.
echo Getting packages...
call flutter pub get

echo.
echo Running in debug mode with logs...
call flutter run -d chrome --web-port=61606 --verbose

pause
