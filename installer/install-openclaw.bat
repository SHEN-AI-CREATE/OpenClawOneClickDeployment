@echo off

set "cmdfile=%~dp0resources\commands.txt"
set "nodepath=C:\Program Files\nodejs"
set "gitpath=C:\Program Files\Git\bin;C:\Program Files (x86)\Git\bin"

if not exist "%cmdfile%" (
    echo Error: commands.txt not found
    pause
    exit /b 1
)

echo ========================================
echo Executing all commands from commands.txt...
echo ========================================
echo.

set "PATH=%gitpath%;%nodepath%;%PATH%"

start powershell -ExecutionPolicy Bypass -NoExit -Command "$env:PATH='%gitpath%;%nodepath%;' + $env:PATH; Get-Content -Raw '%cmdfile%' -Encoding UTF8 | Invoke-Expression"

echo.
echo PowerShell window opened for installation.
echo Please wait for the installation to complete.
echo When done, you can close the window.
echo ========================================

pause
