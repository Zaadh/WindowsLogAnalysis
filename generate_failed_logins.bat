
@echo off
title SOC Lab - Failed Login Generator

echo ==========================================
echo       SOC WINDOWS LOG ANALYSIS LAB
echo ==========================================
echo.

:: Check administrator privileges
net session >nul 2>&1
if errorlevel 1 (
    echo ERROR: Run this script as Administrator.
    pause
    exit /b 1
)

:: Check that the lab account does not already exist
net user SOC-Lab-User >nul 2>&1
if not errorlevel 1 (
    echo ERROR: SOC-Lab-User already exists.
    echo Remove the existing account or use another lab VM.
    pause
    exit /b 1
)

:: Enable failed logon auditing
echo [1] Enabling failed logon auditing...

auditpol /set /subcategory:{0CCE9215-69AE-11D9-BED3-505054503030} /failure:enable

if errorlevel 1 (
    echo ERROR: Could not configure auditing.
    pause
    exit /b 1
)

:: Create temporary lab account
echo.
echo [2] Creating temporary lab account...

net user SOC-Lab-User "LabPassword2026!" /add

if errorlevel 1 (
    echo ERROR: Could not create lab account.
    pause
    exit /b 1
)

:: Generate failed network logons
echo.
echo [3] Generating 5 failed login attempts...
echo.

for /L %%i in (1,1,5) do (
    echo Attempt %%i of 5...

    net use \\127.0.0.1\IPC$ /user:%COMPUTERNAME%\SOC-Lab-User WrongPassword123! >nul 2>&1

    timeout /t 2 /nobreak >nul
)

echo.
echo ==========================================
echo       EVENT GENERATION COMPLETED
echo ==========================================
echo.
echo Expected event: 4625
echo Target account: SOC-Lab-User
echo Expected logon type: 3 (Network)
echo.
echo Open Event Viewer:
echo Windows Logs - Security
echo Filter Event ID: 4625
echo.
echo Lab account remains available for analysis.
echo To remove it after the lab, run:
echo net user SOC-Lab-User /delete
echo.
pause
