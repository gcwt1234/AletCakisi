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
echo --^>Oyun Launcher Ekleme
echo.
echo Desteklenen dosya tipleri:
echo   - .exe
echo   - .lnk
echo   - .jar
echo   - .url
echo.
echo Eklemek istediğiniz oyun launcherinin kısayolunu buraya sürükleyiniz.
echo Daha sonra onaylamak için ENTER'e basınız.
echo.
echo       C İptal,Geri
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
    echo Dosya Bulunamadı!
	echo.
    echo.
    echo   1 Devam
    choice /c 1 /n /m "Seciminiz: "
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
echo Desteklenmeyen Dosya Uzantısı!--^> %ext%
echo.
echo.
echo   1 Devam
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & goto :addapp



:Copy
copy "%input%" "C:\AC\oyunlauncher" >nul
goto :addapp