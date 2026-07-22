@echo off
title Copy Path - Installer

set "SENDTO=%APPDATA%\Microsoft\Windows\SendTo"
set "INSTALL_FILE=%SENDTO%\CopyPath.bat"

echo ========================================
echo    Add [Copy Path] to SendTo Menu
echo ========================================
echo.

set /p "confirm=Install Copy Path to SendTo menu? (Y/N): "
if /i not "%confirm%"=="Y" (
    echo Cancelled.
    pause
    exit /b
)

echo.
echo Checking if already installed...
if exist "%INSTALL_FILE%" (
    echo.
    echo [Copy Path] already installed!
    set /p "overwrite=Overwrite? (Y/N): "
    if /i not "%overwrite%"=="Y" (
        echo Cancelled.
        pause
        exit /b
    )
)

echo.
echo Installing...
copy "%~dp0copy-path.bat" "%INSTALL_FILE%" >nul
if %errorlevel% neq 0 (
    echo Install failed! Check permissions for SendTo folder.
    pause
    exit /b
)

echo.
echo ========================================
echo    Install Complete!
echo ========================================
echo.
echo Right-click a file/folder, then
echo select [Send To] -^> [Copy Path]
echo.
echo Format example: "C:\Users\test\file.txt"
echo.
pause
