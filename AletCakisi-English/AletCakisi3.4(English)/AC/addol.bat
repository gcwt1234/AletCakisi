@echo off
chcp 65001
cls
set /p vers=<vers.txt
set /p renkler=<renk.txt
set /p baslika=<tarih.txt
set /p bsa=<bsa.txt
color %renkler%
if /I %baslika% EQU 1 (
title %date%
)
if /I %baslika% EQU 2 (
title Alet Cakisi v%vers%
)
goto :addapp

:addapp
cls
echo --^>Add Launchers
echo.
echo Supported file extensions:
echo   - .exe
echo   - .lnk
echo   - .jar
echo   - .url
echo.
echo Drag the shortcut of the Launcher you want to add to here.
echo Then press enter to coniform.
echo.
echo       C Cancel,Back
echo.
set /p "input=.%BS%"
if not defined input (
    goto addapp
)
set "input=%input:"=%"
REM if not defined input goto :addapp

if /I "%input%"=="C" (
    cls
    call "C:\AC\anakod.bat"
)

if exist "%input%" (
    call :ext
) else (
    echo.
    echo File not found!
	echo.
    echo.
    echo   1 Continue
    choice /c 1 /n /m ": "
 if errorlevel 1 cls & goto :addapp
)
 
 :ext
 for %%F in ("%input%") do set "ext=%%~xF"
if "%ext%"==".exe" cls & call :copy
if "%ext%"==".url" cls & call :copy
if "%ext%"==".jar" cls & call :copy
if "%ext%"==".lnk" cls & call :copy

cls
echo.
echo Unsupported file extension!--^> %ext%
echo.
echo.
echo   1 Continue
choice /c 1 /n /m ": "
 if errorlevel 1 cls & goto :addapp



:Copy
copy "%input%" "C:\AC\oyunlauncher" >nul
goto :addapp