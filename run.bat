@echo off
setlocal
cd /d "%~dp0"
call env.example.bat || exit /b 1
if not exist "build\release\PlatformDemo.exe" (
    echo Build the project first: cmake --build build\release
    exit /b 1
)
start "" "%CD%\build\release\PlatformDemo.exe"
