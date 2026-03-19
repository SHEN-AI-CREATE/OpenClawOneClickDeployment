@echo off
setlocal enabledelayedexpansion

set "cmdfile=%~dp0..\resources\commands.txt"

if not exist "%cmdfile%" (
    echo Error: commands.txt not found
    pause
    exit /b 1
)

set "cmd="
for /f "usebackq delims=" %%a in ("%cmdfile%") do (
    set "cmd=%%a"
)

if defined cmd (
    echo Executing: !cmd!
    call !cmd!
) else (
    echo Error: commands.txt is empty
    pause
    exit /b 1
)
