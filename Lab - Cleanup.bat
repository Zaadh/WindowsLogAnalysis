@echo off
title SOC Lab - Cleanup

echo ==========================================
echo       SOC LAB CLEANUP
echo ==========================================
echo.


net user SOC-Lab-User /delete
auditpol /set /subcategory:{0CCE9215-69AE-11D9-BED3-505054503030} /failure:disable

pause