@echo off
:: Usage: ./script.sh "profile.me3"

:: Switch to UTF-8
chcp 65001

:: trap '' SIGINT SIGQUIT SIGTSTP

set "BIN=%USERPROFILE%\custom-bins\me3\bin"

echo BIN=%BIN%

if not exist "%BIN%\" (
    echo ERROR: BIN directory not found!
    pause
    exit /b 1
)

echo BIN directory found!

set "PATH=%BIN%;%PATH%"

dir
me3 launch -p "./%1%" -e "../../eldenring.exe"

:: pause

