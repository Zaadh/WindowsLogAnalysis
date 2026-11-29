
@echo off
title SOC Lab - RUNAS Activity

echo ==========================================
echo       SOC RUNAS INVESTIGATION LAB
echo ==========================================
echo.

:: Check that the lab account exists
net user SOC-Lab-User >nul 2>&1

if errorlevel 1 (
    echo ERROR: SOC-Lab-User does not exist.
    echo Run the first lab script before continuing.
    pause
    exit /b 1
)

echo [1] Current logged-in account:
whoami

echo.
echo [2] Launching CMD using alternative credentials...
echo.
echo Enter the lab account password when prompted.
echo.

:: Execute CMD under the lab account
runas /user:%COMPUTERNAME%\SOC-Lab-User "cmd.exe /c whoami ^&^& hostname ^&^& pause"

echo.
echo ==========================================
echo       RUNAS LAB COMPLETED
echo ==========================================
echo.
echo Open Event Viewer:
echo Windows Logs - Security
echo.
echo Investigate Event ID 4648.
echo Also investigate Event ID 4624.
echo.
pause
