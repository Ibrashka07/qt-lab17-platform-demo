@echo off
setlocal
cd /d "%~dp0"
call env.example.bat || exit /b 1
cmake -S . -B build\release -G Ninja -DCMAKE_BUILD_TYPE=Release || exit /b 1
cmake --build build\release || exit /b 1
if not exist "dist\windows" mkdir "dist\windows"
copy /y "build\release\PlatformDemo.exe" "dist\windows\PlatformDemo.exe" >nul || exit /b 1
windeployqt --release --compiler-runtime --dir "dist\windows" "dist\windows\PlatformDemo.exe" || exit /b 1
if not exist "dist\windows\platforms\qwindows.dll" exit /b 1
echo Run dist\windows\PlatformDemo.exe without the developer shell to verify the package.
