@echo off
cd /d "%~dp0"
title Employee Record Management System (ERMS v1.0)

:menu
cls
echo ========================================================================
echo    EMPLOYEE RECORD MANAGEMENT SYSTEM - WINDOWS LAUNCHER
echo ========================================================================
echo.
echo   [1] Start Interactive CLI Application (python main.py)
echo   [2] Run Scripted Live Demo (python main.py --demo)
echo   [3] Run Automated Unit Tests (unittest)
echo   [4] Exit
echo.
set /p choice=Select an option [1-4]: 

if "%choice%"=="1" (
    cls
    python main.py
    echo.
    pause
    goto menu
)
if "%choice%"=="2" (
    cls
    python main.py --demo
    echo.
    pause
    goto menu
)
if "%choice%"=="3" (
    cls
    python -m unittest discover -s tests -v
    echo.
    pause
    goto menu
)
if "%choice%"=="4" (
    exit /b 0
)

echo.
echo Invalid choice. Please enter 1, 2, 3, or 4.
timeout /t 2 >nul
goto menu
