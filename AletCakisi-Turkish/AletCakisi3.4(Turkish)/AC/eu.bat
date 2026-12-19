@echo off
chcp 65001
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
cd "C\AC"
 
 
setlocal EnableDelayedExpansion

set "dosya=uygulamalar"
set "keys=123456789ZXVBNM"

:: Load apps
set total=0

for %%F in ("%dosya%\*.lnk") do (
    set /a total+=1
    set "app!total!=%%~fF"
    set "name!total!=%%~nF"
)

cls
echo Uygulamalar
echo.

for /L %%A in (1,1,%total%) do (
    set /a index=%%A-1
    call set "key=%%keys:~!index!,1%%"

    echo !key!. !name%%A!
    set "keynum_!key!=%%A"
)

echo.
echo C. Geri
echo.

choice /c 123456789ZXVBNMC /n /m "Seciminiz: "

set "pressed=%ERRORLEVEL%"

:: Convert pressed position into character
set /a charindex=pressed-1
call set "selectedkey=%%keys:~!charindex!,1%%"

:: C button
if /I "!selectedkey!"=="C" call GERI

:: Open selected app
call set "appnumber=%%keynum_!selectedkey!%%"

if defined appnumber (
    start "" "!app%appnumber%!"
	call :GERI
)



:GERI
rem Write your back code here
call "C:\AC\anakod.bat"
pause