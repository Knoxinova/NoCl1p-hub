@echo off
chcp 65001 >nul
title NoCl1p hub W.I.P
set "color=0D"

:start
color %color%
cls
echo.
echo ▀█████▓█▓▓▓▄    ▄██████▄   ▄█████▓▓▓▀ █▄         █▄   ▀███████▓▓▓▓▄       █▄▄     █▓▄ ▀████▄▀   ▓▄  ▀███████▓▓▓▓▄  
echo   ▀  ▄   ▀▓▓▒  ▓▓▓▒▀▀▓▓▓▒  █▓▓    ▀   ██▓▄       ▓▓▒▄   ▀  ▄    ▀▓▓▒      ▓▓▓     ▓▓▒   ▀  ▄    ▓▓▒   ▀  ▄   ▀▓▓▒▌
echo      ░    ▒▒░ ▒▒▒░    ▒▒▒░ ▓▒▒        ▓▓▒        ▒▒▒     █▓▓   ▄▒░▀       █▓▓ ▄   ▒▒░      ░    ▒▒░    █▓▓  ▄▒▒░▀  
echo    ░░▒    ░ ░ ░  ▌    ▐ ░░ ▒░░        ▒░         ▒░      ▓▒▒  █░▀         ▓▒▒▀██▓▒▒░     ░░▒    ░ ░    ▓▓▒   ▀░░ ▄ 
echo    ▒▒▒    ░░▒ ░░▒▒    ▒▒░░ ░░▒        ░░▒        ░░▒     ░ ░ ▐▀           ▒░   ▀  ░░▒    ▒▒▒    ░░▒    ▒ ░    ▄ ░░▀
echo   ▄▒▓▓    ▒▒▓  ▒▒▒▓▄▄▓▓▒▒  ▒▒▓    ▄   ▒▒▓▄      ▄▒▒▓    ▄░▒▓  ▀           ░▒▒     ▒▒▓   ▄▒▓▓▄   ▒▒▓   ▄░▒▓  ▄░▒▓▀  
echo    ▀▓▓    ▓▓█   ▀▓▓▓▓▓▓▀    ▀▓█▓▓▓▓▓▄  ▀▓▓▓▓▓▓▀  ▀▓▓     ▀▓▓              ▀▓▓     ▓▓█    ▀▓▓▓▓▓▓▓▓▀    ▀▓▓ ▀▓▓▀  
echo      ▀             ▀▀                       ▀      ▀       ▀                ▀              ▀             ▀  ▀             
echo.
echo - A: WIFI SCAN
ping localhost -n 1 >nul
echo --- B: COLOR CODES
ping localhost -n 1 >nul
echo ----- C: DOWNLOAD EAGLERCRAFT
ping localhost -n 1 >nul
Echo ------- D: DOWNLOAD LATEST VERSION
ping localhost -n 1 >nul
echo --------- E: SETTINGS
ping localhost -n 1 >nul
echo ----------- F: Exit NoCl1p hub
ping localhost -n 1 >nul
set /p choice="Enter A-F: "

if /i "%choice%"=="A" goto scan
if /i "%choice%"=="B" goto color
if /i "%choice%"=="D" goto download
if /i "%choice%"=="C" goto minecraft
if /i "%choice%"=="E" goto settings
if /i "%choice%"=="F" goto exit
echo Invalid choice. Please enter A-F.
pause >nul
goto start

:exit
exit

:scan
cls
arp -a
color 0a
set /p choice="Enter HOME to go home: "

if /i "%choice%"=="HOME" goto start
if /i "%choice%"=="home" goto start
pause >nul

:color
cls
color 
echo.
echo Code	Color	Code	Color
echo 0   Black	8	Gray
echo 1   Blue	9	Light Blue
echo 2   Green	A	Light Green
echo 3   Aqua	B	Light Aqua
echo 4   Red	        C	Light Red
echo 5   Purple	D	Light Purple
echo 6   Yellow	E	Light Yellow
echo 7   White	F	Bright White
set /p choice="Enter HOME to go home: "

if /i "%choice%"=="HOME" goto start
if /i "%choice%"=="home" goto start
pause >nul

:download
cls
curl -L -O "https://github.com/Knoxinova/NoCl1p-hub/releases/latest/download/NOCLIP.HUB.bat"
echo DOWNLOAD DONE. if error code popped up rerun the download, if not go to home page
set /p choice="Enter HOME to go home: "

if /i "%choice%"=="HOME" goto start
if /i "%choice%"=="home" goto start
pause >nul


:minecraft
cls
curl -L -O "https://raw.githubusercontent.com/JessePinkman27/eaglercraft-1.12.2/refs/heads/main/offline_download/wasm/Eaglercraft_1.12.2_WASM_Offline_Download.html"
echo DOWNLOAD DONE. if error code popped up rerun the download, if not go to home page
set /p choice="Enter HOME to go home: "

if /i "%choice%"=="HOME" goto start
if /i "%choice%"=="home" goto start
pause >nul

:settings
cls
echo LOOK AT COLOR CODE FOR COLORS
set /p choice="Enter color code(default is 0D):"

set "color=%choice%"
goto start
pause >nul

