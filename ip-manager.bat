@echo off
setlocal EnableDelayedExpansion
title IP MANAGER ~ hak

:: ==== CONFIG ====
set ADAPTER=Ethernet
set BASE_IP=192.168.1.
set MASK=255.255.255.0
set GATEWAY=192.168.1.1
set LOGFILE=%~dp0ip-manager.log

:: ==== MENU ====
:MENU
cls
echo ----------------------------
echo   IP MANAGER ~ hak
echo ----------------------------
echo 1 - Ev (Random IP + Quad9)
echo 2 - Ofis (Random IP + AdGuard)
echo 3 - DHCP (Auto IP/DNS)
echo 4 - Exit
echo ----------------------------
set /p CHOICE=Select:

if "%CHOICE%"=="1" goto HOME
if "%CHOICE%"=="2" goto OFFICE
if "%CHOICE%"=="3" goto DHCP
if "%CHOICE%"=="4" exit
goto MENU

:: ==== IP FINDER ====
:FIND_IP
set TRY=0
:LOOP
set /a TRY+=1
if %TRY% GTR 25 exit /b 1

set /a LAST=(%RANDOM% %% 191) + 10
set IP=%BASE_IP%!LAST!

ping -n 1 -w 300 %IP% >nul
if %ERRORLEVEL%==0 goto LOOP
exit /b 0

:: ==== PROFILES ====
:HOME
set PROFILE=HOME
set DNS1=9.9.9.9
set DNS2=149.112.112.112
set DNSNAME=Quad9
call :FIND_IP || goto FAIL
goto APPLY

:OFFICE
set PROFILE=OFFICE
set DNS1=94.140.14.14
set DNS2=94.140.15.15
set DNSNAME=AdGuard
call :FIND_IP || goto FAIL
goto APPLY

:: ==== APPLY SETTINGS ====
:APPLY
netsh interface ip set address name="%ADAPTER%" static %IP% %MASK% %GATEWAY%
netsh interface ip set dns name="%ADAPTER%" static %DNS1%
netsh interface ip add dns name="%ADAPTER%" %DNS2% index=2

call :RESET
call :LOG

echo %PROFILE% applied: %IP% (%DNSNAME%)
pause
goto MENU

:: ==== DHCP ====
:DHCP
netsh interface ip set address name="%ADAPTER%" dhcp
netsh interface ip set dns name="%ADAPTER%" dhcp

set PROFILE=DHCP
set IP=AUTO
set DNSNAME=AUTO

call :RESET
call :LOG

echo DHCP enabled
pause
goto MENU

:: ==== ADAPTER RESET ====
:RESET
netsh interface set interface "%ADAPTER%" admin=disable >nul
timeout /t 2 >nul
netsh interface set interface "%ADAPTER%" admin=enable >nul
exit /b

:: ==== LOG ====
:LOG
echo %DATE% %TIME% | %PROFILE% | IP:%IP% | DNS:%DNSNAME%>>"%LOGFILE%"
exit /b

:: ==== FAIL ====
:FAIL
echo No free IP found
pause
goto MENU
