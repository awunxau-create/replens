@echo off
REM update-hub.bat
REM Lan dau: tu dong clone repo. Lan sau: tu dong cap nhat (git pull) roi chay hub.au3.

set "REPO=%USERPROFILE%\replens"
set "URL=https://github.com/awunxau-create/replens.git"

if exist "%REPO%\.git" (
    echo Dang cap nhat tu GitHub...
    cd /d "%REPO%"
    git fetch origin
    git checkout -B main origin/main
) else (
    echo Dang tai repo lan dau...
    git clone -b main "%URL%" "%REPO%"
)

echo.
echo File o: %REPO%\hub.au3
echo Dang chay hub.au3...
start "" "%REPO%\hub.au3"

echo.
echo Xong. Nhan phim bat ky de dong.
pause >nul
