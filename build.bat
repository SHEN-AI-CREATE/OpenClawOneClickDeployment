@echo off
chcp 65001 >nul
echo ========================================
echo   OpenClaw Installer Builder
echo ========================================
echo.

set "NSIS_PATH=C:\Program Files (x86)\NSIS\makensis.exe"
set "NSIS_PATH_ALT=C:\Program Files\NSIS\makensis.exe"

if exist "%NSIS_PATH%" (
    set "MAKENSIS=%NSIS_PATH%"
) else if exist "%NSIS_PATH_ALT%" (
    set "MAKENSIS=%NSIS_PATH_ALT%"
) else (
    echo [ERROR] NSIS not found. Please install NSIS first.
    echo Download: https://nsis.sourceforge.io/Download
    pause
    exit /b 1
)

echo [1/2] Checking resources...
if not exist "resources\node\*.msi" (
    echo [WARNING] Node.js installer not found (resources\node\*.msi)
)
if not exist "resources\git\*.exe" (
    echo [WARNING] Git installer not found (resources\git\*.exe)
)
if not exist "resources\python\*.exe" (
    echo [WARNING] Python installer not found (resources\python\*.exe)
)
if not exist "resources\commands.txt" (
    echo [ERROR] commands.txt not found
    pause
    exit /b 1
)
echo [1/2] Check complete
echo.

echo [2/2] Building installer...
cd installer
"%MAKENSIS%" setup.nsi
cd ..

if exist "output\OpenClaw-Setup.exe" (
    echo.
    echo ========================================
    echo   Build Success!
    echo   Output: output\OpenClaw-Setup.exe
    echo ========================================
) else (
    echo.
    echo [ERROR] Build failed. Please check error messages above.
)

pause
