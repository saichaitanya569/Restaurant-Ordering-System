@echo off
title Smart Restaurant Ordering & Management System (SROMS)
color 0b
echo ======================================================================
echo    SMART RESTAURANT ORDERING & MANAGEMENT SYSTEM (SROMS)
echo ======================================================================
echo.
echo Setting up environment paths...
set PATH=C:\Users\vignan\nodejs;%PATH%

echo Checking Node.js installation...
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not found in PATH!
    pause
    exit /b
)

echo.
echo Starting SROMS Unified Full-Stack Application...
cd backend
start "SROMS Backend & App Server" node server.js

echo.
echo ======================================================================
echo    SROMS Application is now LIVE!
echo    URL: http://localhost:5000
echo.
echo    DEMO CREDENTIALS:
echo    - Admin:    admin@sroms.com    / admin123
echo    - Waiter:   waiter@sroms.com   / waiter123
echo    - Kitchen:  kitchen@sroms.com  / kitchen123
echo    - Cashier:  cashier@sroms.com  / cashier123
echo    - Customer: customer@sroms.com / customer123
echo.
echo    Or use the 1-Click Multi-Role Switcher at the top of the webpage!
echo ======================================================================
echo.
pause
