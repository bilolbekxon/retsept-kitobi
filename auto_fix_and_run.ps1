# Windows Flutter Build - Auto CMake Fix
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  WINDOWS BUILD - AUTO CMAKE FIX" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Initial build to generate CMake files
Write-Host "[1/3] Generating CMake files..." -ForegroundColor Yellow
flutter build windows --debug 2>&1 | Out-Null
Start-Sleep -Seconds 2

# Step 2: Fix CMake version
Write-Host "[2/3] Fixing CMake version..." -ForegroundColor Yellow
$cmakeFile = "build\windows\x64\extracted\firebase_cpp_sdk_windows\CMakeLists.txt"

if (Test-Path $cmakeFile) {
    Write-Host "   ✓ CMake file found" -ForegroundColor Green
    
    # Replace VERSION 3.1 with VERSION 3.10
    (Get-Content $cmakeFile) -replace 'cmake_minimum_required\(VERSION 3\.1\)', 'cmake_minimum_required(VERSION 3.10)' | Set-Content $cmakeFile
    
    Write-Host "   ✓ CMake version updated (3.1 → 3.10)" -ForegroundColor Green
} else {
    Write-Host "   ! CMake file not found, continuing..." -ForegroundColor Yellow
}

# Step 3: Run the app
Write-Host ""
Write-Host "[3/3] Starting Windows app..." -ForegroundColor Yellow
Write-Host ""

flutter run -d windows

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "============================================" -ForegroundColor Red
    Write-Host "  BUILD ERROR!" -ForegroundColor Red
    Write-Host "============================================" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  SUCCESS!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
