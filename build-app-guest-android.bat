@echo off
REM ============================================
REM LUXE GUEST APP - Build Android
REM ============================================

echo ============================================
echo LUXE GUEST APP - Building Android App
echo ============================================

REM Check if Docker is running
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker is not running!
    echo Please start Docker Desktop and try again.
    pause
    exit /b 1
)

REM Create output directory
if not exist "luxe-guest-app\build-output\android" (
    mkdir "luxe-guest-app\build-output\android"
)

REM Build Android app
echo Building Android APK and AAB...
echo This may take several minutes...
docker-compose -f luxe-guest-app/docker-compose.guest-app-android.yml up --build

if %errorlevel% neq 0 (
    echo ERROR: Android build failed!
    pause
    exit /b 1
)

echo.
echo ============================================
echo Android Build Completed Successfully!
echo ============================================
echo.
echo Build outputs:
echo   - APK: luxe-guest-app\build-output\android\app-release.apk
echo   - AAB: luxe-guest-app\build-output\android\app-release.aab

echo.
echo Install APK on device:
echo   adb install luxe-guest-app\build-output\android\app-release.apk

echo.
echo ============================================

REM Clean up container
docker-compose -f luxe-guest-app/docker-compose.guest-app-android.yml down

REM Show output files
if exist "luxe-guest-app\build-output\android" (
    echo.
    echo Output files:
    dir /b "luxe-guest-app\build-output\android"
)

pause
