@echo off
rem Set the Qt kit prefix before calling: set "QT_DIR=..."
rem Optional: set "MINGW_DIR=..." before calling for a MinGW developer shell.
if not defined QT_DIR (
    echo Set QT_DIR to your Qt kit directory, then call this file again.
    exit /b 1
)
if not exist "%QT_DIR%\bin\windeployqt.exe" (
    echo windeployqt.exe was not found inside QT_DIR.
    exit /b 1
)
if defined MINGW_DIR set "PATH=%MINGW_DIR%\bin;%PATH%"
set "PATH=%QT_DIR%\bin;%PATH%"
if not defined CMAKE_PREFIX_PATH (
    set "CMAKE_PREFIX_PATH=%QT_DIR%"
) else (
    set "CMAKE_PREFIX_PATH=%QT_DIR%;%CMAKE_PREFIX_PATH%"
)
exit /b 0
