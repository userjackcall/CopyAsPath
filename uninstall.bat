@echo off
title Copy Path - Uninstaller

set "INSTALL_FILE=%APPDATA%\Microsoft\Windows\SendTo\CopyPath.bat"

echo ========================================
echo    Remove [Copy Path] from SendTo Menu
echo ========================================
echo.

set /p "confirm=Remove Copy Path from SendTo menu? (Y/N): "
if /i not "%confirm%"=="Y" (
    echo Cancelled.
    pause
    exit /b
)

echo.
echo Removing...
if exist "%INSTALL_FILE%" (
    del "%INSTALL_FILE%" >nul 2>&1
) else (
    echo Not installed yet.
    pause
    exit /b
)

echo.
echo ========================================
echo    Successfully Removed!
echo ========================================
echo.
pause
