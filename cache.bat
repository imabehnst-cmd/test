@echo off
title Network Cache Cleaner

:: Check for admin rights
NET SESSION >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
echo Requesting administrator privileges...
powershell -Command "Start-Process '%~f0' -Verb RunAs"
exit /b
)

echo ==========================================
echo Running as Administrator
echo ==========================================
echo.

echo [1/6] Flushing DNS cache...
ipconfig /flushdns

echo.
echo [2/6] Releasing IP address...
ipconfig /release

echo.
echo [3/6] Renewing IP address...
ipconfig /renew

echo.
echo [4/6] Resetting Winsock...
netsh winsock reset

echo.
echo [5/6] Resetting TCP/IP stack...
netsh int ip reset

echo.
echo [6/6] Clearing ARP cache...
arp -d *

echo.
echo ==========================================
echo Done!
echo ==========================================
echo.
echo Restart your computer for all changes to apply.
pause
