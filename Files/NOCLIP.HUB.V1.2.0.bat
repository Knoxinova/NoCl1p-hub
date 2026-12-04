
@echo off
setlocal EnableExtensions
chcp 65001 >nul
title NoCl1p hub W.I.P

:: ==========================================
::              INITIALIZATION
:: ==========================================

set "SETTINGS=%~dp0settings.txt"
set "color=0D"

:: Load saved settings
if exist "%SETTINGS%" (
    for /f "usebackq tokens=1,* delims==" %%A in ("%SETTINGS%") do (
        if /i "%%A"=="color" set "color=%%B"
    )
)

goto start


:: ==========================================
::                MAIN MENU
:: ==========================================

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
echo --- B: COLOR CODES
echo ----- C: DOWNLOAD EAGLERCRAFT
echo ------- D: SPEC-CHECK
echo --------- E: NETWORK TOOLKIT
echo ----------- F: DOWNLOAD LATEST VERSION
echo ------------- G: SETTINGS
echo --------------- H: EXIT NoCl1p HUB
echo.

set "choice="
set /p "choice=Enter A-H: "

if /i "%choice%"=="A" goto scan
if /i "%choice%"=="B" goto colors
if /i "%choice%"=="C" goto minecraft
if /i "%choice%"=="D" goto speccheck
if /i "%choice%"=="E" goto network
if /i "%choice%"=="F" goto download
if /i "%choice%"=="G" goto settings
if /i "%choice%"=="H" exit /b

echo.
echo Invalid choice.
timeout /t 2 >nul
goto start


:: ==========================================
::                 WIFI SCAN
:: ==========================================

:scan
cls
color 0a
arp -a
echo.
echo.
echo WIFI PASSWORDS:
for /f "skip=9 tokens=1,2 delims=:" %%i in ('netsh wlan show profiles') do (
    for /f "tokens=*" %%k in ("%%j") do (
        netsh wlan show profile name="%%k" key=clear | findstr /C:"SSID name" /C:"Key Content"
        echo ----------------------------------------
    )
)

pause
goto start


:: ==========================================
::                COLOR CODES
:: ==========================================

:colors
cls
echo ========================================
echo                COLOR CODES
echo ========================================
echo.
echo Code    Color       Code    Color
echo ----------------------------------------
echo 0       Black       8       Gray
echo 1       Blue        9       Light Blue
echo 2       Green       A       Light Green
echo 3       Aqua        B       Light Aqua
echo 4       Red         C       Light Red
echo 5       Purple      D       Light Purple
echo 6       Yellow      E       Light Yellow
echo 7       White       F       Bright White
echo.
echo Current color: %color%
echo.
pause
goto start


:: ==========================================
::             DOWNLOAD LATEST VERSION
:: ==========================================

:download
cls
echo ========================================
echo             NOCL1P UPDATER
echo ========================================
echo.

curl -fL -o "NOCLIP.HUB.bat" "https://github.com/Knoxinova/NoCl1p-hub/releases/latest/download/NOCLIP.HUB.bat"

if errorlevel 1 (
    echo.
    echo Download failed.
) else (
    echo.
    echo Download completed!
)

echo.
pause
goto start


:: ==========================================
::              EAGLERCRAFT
:: ==========================================

:minecraft
cls
echo ========================================
echo             EAGLERCRAFT
echo ========================================
echo.

curl -fL -o "Eaglercraft.html" "https://raw.githubusercontent.com/JessePinkman27/eaglercraft-1.12.2/refs/heads/main/offline_download/wasm/Eaglercraft_1.12.2_WASM_Offline_Download.html"

if errorlevel 1 (
    echo.
    echo Download failed.
) else (
    echo.
    echo Download completed!
)

echo.
pause
goto start


:: ==========================================
::                 SETTINGS
:: ==========================================

:settings
cls
echo ================================
echo           SETTINGS
echo ================================
echo.
echo Current color: %color%
echo.
echo LOOK AT COLOR CODE FOR COLORS
echo.
set /p "choice=Enter color code (default is 0D): "

:: Keep current color if input is empty
if not defined choice set "choice=%color%"

:: Save setting
set "color=%choice%"
(
    echo color=%color%
) > "%~dp0settings.txt"

:: Apply new color
color %color%

echo.
echo Settings saved successfully!
timeout /t 2 >nul
goto start
pause >nul


:: ==========================================
::             SYSTEM INFORMATION
:: ==========================================

:speccheck
cls
echo ========================================
echo             SYSTEM INFORMATION
echo ========================================
echo.

echo OPERATING SYSTEM:
systeminfo | findstr /B /C:"OS Name" /C:"OS Version"

echo.
echo PROCESSOR:
wmic cpu get Name 2>nul

echo.
echo GRAPHICS:
wmic path win32_VideoController get Name 2>nul

echo.
echo MEMORY:
wmic computersystem get TotalPhysicalMemory 2>nul

echo.
echo MOTHERBOARD:
wmic baseboard get Product 2>nul

echo.
echo SYSTEM MODEL:
wmic computersystem get Model 2>nul

echo.
echo UPTIME:
net stats workstation | find "since"

echo.
pause
goto start


:: ==========================================
::              NETWORK TOOLKIT
:: ==========================================

:network
cls
color 0B

echo ========================================
echo            NoCl1p NETWORK TOOLKIT
echo ========================================
echo.
echo [1] Ping Tester
echo [2] Internet Connection Checker
echo [3] Public IP Lookup
echo [4] DNS Lookup
echo [5] Network Adapter Information
echo [6] Back to Main Menu
echo.

set "netchoice="
set /p "netchoice=Select an option: "

if "%netchoice%"=="1" goto netping
if "%netchoice%"=="2" goto netcheck
if "%netchoice%"=="3" goto netip
if "%netchoice%"=="4" goto netdns
if "%netchoice%"=="5" goto netadapter
if "%netchoice%"=="6" goto start

echo.
echo Invalid choice.
timeout /t 2 >nul
goto network


:: ==========================================
::                PING TESTER
:: ==========================================

:netping
cls
echo ========================================
echo                PING TESTER
echo ========================================
echo.

set "target="
set /p "target=Enter hostname or IP: "

if not defined target goto network

echo.
echo Testing %target%...
echo.

ping -n 4 "%target%"

echo.
pause
goto network


:: ==========================================
::          INTERNET CONNECTION CHECK
:: ==========================================

:netcheck
cls
echo ========================================
echo           INTERNET CONNECTION
echo ========================================
echo.
echo Checking connection...
echo.

ping -n 1 -w 3000 1.1.1.1 >nul

if errorlevel 1 (
    echo [OFFLINE] No response from test server.
) else (
    echo [ONLINE] Internet responding!
)

echo.
pause
goto network


:: ==========================================
::               PUBLIC IP LOOKUP
:: ==========================================

:netip
cls
echo ========================================
echo               PUBLIC IP LOOKUP
echo ========================================
echo.

curl -4 -s --max-time 5 https://api.ipify.org

echo.
echo.
pause
goto network


:: ==========================================
::                 DNS LOOKUP
:: ==========================================

:netdns
cls
echo ========================================
echo                  DNS LOOKUP
echo ========================================
echo.

set "domain="
set /p "domain=Enter domain: "

if not defined domain goto network

echo.
nslookup "%domain%"

echo.
pause
goto network


:: ==========================================
::           NETWORK ADAPTER INFO
:: ==========================================

:netadapter
cls
echo ========================================
echo             NETWORK ADAPTER INFO
echo ========================================
echo.

ipconfig /all

echo.
pause
goto network
